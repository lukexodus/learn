## Reading and creating P&IDs and electrical schematics


### Purpose and Scope

Process and instrumentation diagrams (P&IDs) and electrical schematics are the two drawing families that connect a physical process to a PLC program. A PLC engineer reads them to learn what must be controlled, what signals exist, and how field devices are powered and wired. The engineer also helps create and revise them as the project moves from design through commissioning and as-built.

- **P&ID**: a schematic of the process. It shows equipment, piping, valves, instruments, control loops and interlocks, but not electrical wiring detail.
- **Electrical schematic**: a schematic of power distribution, control circuits, PLC I/O wiring, and field-device connections. It shows terminals, wire numbers, protective devices and cross-references.
- **Bridge documents**: the I/O list, loop diagrams, cause-and-effect matrix and control narrative. They trace every P&ID instrument to an electrical terminal and to a PLC address.

**Key Points**

- Neither drawing type is a layout drawing. Both are symbolic and topological, so they show connectivity, not physical position or scale.
- The project legend and the applicable company or client standard take precedence over any general convention described here. Symbol and line conventions vary by company and by edition of the standard.
- Tag names must be identical across the P&ID, I/O list, electrical schematic and PLC program. A tag mismatch is one of the most common causes of commissioning errors.

### Documentation Flow in a PLC Project

```mermaid
flowchart TD
    A["Process Flow Diagram (PFD)"] --> B["P&ID"]
    B --> C["Control narrative and cause-and-effect matrix"]
    B --> D["Instrument index and I/O list"]
    D --> E["Electrical schematics: power, control, PLC I/O"]
    D --> F["Loop diagrams"]
    E --> G["Panel layout, BOM, wire list, terminal plan"]
    C --> H["PLC program and HMI design"]
    D --> H
    G --> I["Factory acceptance test (FAT)"]
    H --> I
    I --> J["Commissioning and site acceptance test (SAT)"]
    J --> K["As-built drawings and handover"]
```

### Part 1: Reading P&IDs

#### Standards and Vocabulary

| Standard | Scope (typical use) |
| --- | --- |
| ANSI/ISA-5.1 | Instrumentation symbols and identification (tag letters, bubbles, signal lines) |
| ISA-5.2 | Binary logic diagrams for process operations |
| ISA-5.4 | Instrument loop diagrams |
| ISO 14617 | Graphical symbols for diagrams (including process equipment) |
| ISA-20 / company templates | Instrument data sheets |

Editions of these standards differ in details such as symbols for PLC functions and safety systems. [Unverified] Some companies still follow older editions, so confirm the edition named in the project's design basis.

#### Anatomy of a P&ID

A P&ID normally contains the following elements:

1. **Equipment**: tanks, vessels, pumps, heat exchangers, compressors, filters, each with a tag such as `T-101` or `P-101` and often a name and key rating.
2. **Piping**: process lines with a line designation, for example `2"-PW-1023-CS150` (size, fluid code, line number, piping class). This format is company-specific.
3. **Valves**: manual (gate, globe, ball, butterfly, check) and automated (control valves, on/off valves), with the actuator type and fail position.
4. **Instruments**: transmitters, switches, indicators, analyzers, controllers, shown as bubbles with tags.
5. **Signal lines**: the links between instruments, controllers and final elements.
6. **Notes, off-page connectors and hold flags**: references to other sheets and items not yet confirmed.

#### Line Types (Typical)

| Line | Typical meaning |
| --- | --- |
| Heavy solid | Primary process piping |
| Thin solid | Instrument process connection or supply |
| Dashed | Electrical signal |
| Solid with double slashes | Pneumatic signal |
| Solid with X marks | Capillary tubing |
| Line with small circles | Software or data link |

The project legend sheet is authoritative. Always read it first.

#### Instrument Bubbles

| Symbol | Meaning (ISA-5.1 style) |
| --- | --- |
| Circle, no line | Discrete instrument, field mounted |
| Circle with solid horizontal line | Primary location, normally operator-accessible (for example a control room display) |
| Circle with dashed horizontal line | Auxiliary location, normally operator-accessible |
| Circle inside a square | Shared display or shared control |
| Diamond inside a square | PLC function |
| Hexagon | Computer function |

#### Tag Identification

A tag has a functional identification and a loop number, for example `LIC-201`.

- **First letter**: the measured or initiating variable.
- **Succeeding letters**: the function, such as indicate, control, transmit, switch.
- **Loop number**: identifies the control loop, usually unique per area or unit.

| First letter | Variable | Succeeding letter | Function |
| --- | --- | --- | --- |
| A | Analysis | A | Alarm |
| F | Flow rate | C | Controller |
| H | Hand (manual) | E | Primary element (sensor) |
| L | Level | H | High |
| P | Pressure | I | Indicate |
| S | Speed, frequency | L | Low |
| T | Temperature | S | Switch |
| W | Weight, force | T | Transmit |
| Y | Event, state, presence | V | Valve, damper |
| Z | Position | Z | Driver, actuator, final element |

Examples of decoding:

- `FT-101`: flow transmitter, loop 101.
- `LIC-201`: level indicating controller, loop 201.
- `PSHH-301`: pressure switch, high-high.
- `XV-401`: unclassified on/off valve (X is commonly used for on/off valves).
- `ZSO-401`, `ZSC-401`: position switches showing open and closed limits.
- `LAHH-203`: level alarm, high-high.

#### Valve Fail Positions

Control and on/off valves show a fail position for loss of signal or air: **FC** (fail closed), **FO** (fail open), **FL** (fail last position). This determines what the process does after a power or air loss and is required for commissioning and safety review.

#### Step-by-Step Method for Reading a P&ID

1. Read the legend, general notes and abbreviation sheets.
2. Identify the main equipment and trace the process flow from feed to product.
3. Follow each instrument bubble to its process connection, then trace the dashed signal to the controller and then to the final element.
4. For each control loop, identify the measurement, controller, final element and its fail position.
5. Locate interlocks, trips and permissives. These are usually shown as switches with logic symbols or referenced to a cause-and-effect matrix.
6. Note manual valves, bypasses, vents and drains, because they affect procedures.
7. Follow off-page connectors to adjacent sheets.
8. Cross-check with the instrument index and I/O list.

#### Worked Reading Example

**Example**

The following diagram shows a tank discharge level loop. The tank `T-101` is filled from a feed line. A pump `P-101` discharges through a control valve `LV-201` and a flow meter `FT-101` to the process. `LT-201` measures tank level and sends the signal to controller `LIC-201`, which modulates `LV-201`.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" font-family="sans-serif" font-size="12" stroke="currentColor" fill="none" stroke-width="1.5">
<title>Tank Discharge Level Loop (svg_diagram)</title>
<g fill="currentColor" stroke="none">
<text x="20" y="24" font-size="14" font-weight="bold">Tank Discharge Level Loop (svg_diagram)</text>
<text x="15" y="110" font-size="11">Feed</text>
<text x="600" y="262" font-size="11">To process</text>
<text x="20" y="318" font-size="11">Solid: process or piping | Dashed: electrical signal | Circle: field mounted | Circle with line: operator accessible</text>
</g>
<rect x="60" y="90" width="110" height="170" rx="18" />
<line x1="15" y1="120" x2="60" y2="120" marker-end="url(#arr)" />
<line x1="170" y1="240" x2="238" y2="240" />
<circle cx="260" cy="240" r="22" />
<line x1="282" y1="240" x2="380" y2="240" />
<polygon points="380,225 400,240 380,255" />
<polygon points="420,225 400,240 420,255" />
<line x1="400" y1="240" x2="400" y2="212" />
<path d="M385,212 A15,15 0 0 1 415,212 Z" />
<line x1="420" y1="240" x2="650" y2="240" marker-end="url(#arr)" />
<line x1="170" y1="115" x2="232" y2="115" />
<circle cx="250" cy="115" r="18" />
<circle cx="400" cy="105" r="22" />
<line x1="378" y1="105" x2="422" y2="105" />
<line x1="268" y1="112" x2="378" y2="105" stroke-dasharray="6 4" />
<line x1="400" y1="127" x2="400" y2="197" stroke-dasharray="6 4" marker-end="url(#arr)" />
<line x1="520" y1="198" x2="520" y2="240" />
<circle cx="520" cy="180" r="18" />
<circle cx="600" cy="120" r="22" />
<line x1="578" y1="120" x2="622" y2="120" />
<line x1="536" y1="171" x2="584" y2="132" stroke-dasharray="6 4" />
<g fill="currentColor" stroke="none" text-anchor="middle" font-size="11">
<text x="115" y="180" font-size="12">T-101</text>
<text x="260" y="285" font-size="12">P-101</text>
<text x="400" y="282" font-size="12">LV-201 (FC)</text>
<text x="250" y="112">LT</text>
<text x="250" y="126">201</text>
<text x="400" y="99">LIC</text>
<text x="400" y="119">201</text>
<text x="520" y="177">FT</text>
<text x="520" y="191">101</text>
<text x="600" y="114">FI</text>
<text x="600" y="134">101</text>
</g>
</svg>

**Output**

Reading the diagram gives these facts:

- Level in `T-101` is measured by `LT-201`, a field-mounted transmitter.
- `LIC-201` sits at an operator-accessible location. It is implemented in the PLC or control system, and its output goes to `LV-201`.
- `LV-201` fails closed (FC), so the tank stops discharging on loss of signal or air.
- `FT-101` reports discharge flow to `FI-101` for operator indication only. There is no flow control loop on this line.
- The `LIC-201` bubble is drawn as a plain circle with a line here. Where a project uses the PLC-function symbol (diamond in a square), the same function would use that symbol instead.

#### Deriving PLC Requirements from a P&ID

Each instrument and final element maps to a PLC I/O type:

| P&ID item | PLC I/O type | Typical signal |
| --- | --- | --- |
| Transmitter (level, flow, pressure) | Analog input (AI) | 4-20 mA, optionally with HART |
| Control valve positioner | Analog output (AO) | 4-20 mA |
| RTD or thermocouple | Analog input, RTD/TC module | Resistance or millivolt |
| Limit or level switch | Discrete input (DI) | 24 V DC contact |
| Motor start command | Discrete output (DO) | Relay or transistor, usually through an interposing relay |
| Motor running feedback | Discrete input (DI) | Auxiliary contact |
| On/off valve solenoid | Discrete output (DO) | 24 V DC or 120/230 V AC |

**Example**

An illustrative I/O list derived from the diagram above. Addresses are examples only and depend on the PLC platform and rack layout.

| Tag | Description | Type | Example address | Range or state |
| --- | --- | --- | --- | --- |
| LT-201 | T-101 level | AI, 4-20 mA, 2-wire | %IW64 | 0-3.0 m |
| FT-101 | Discharge flow | AI, 4-20 mA | %IW66 | 0-50 m³/h |
| LV-201 | Discharge valve position | AO, 4-20 mA | %QW64 | 0-100 % |
| P-101 RUN | Pump start command | DO via interposing relay | %Q0.0 | 1 = run |
| P-101 FB | Pump running feedback | DI | %I0.0 | 1 = running |
| LSLL-202 | Low-low level (independent switch) | DI, normally closed | %I0.1 | 0 = alarm |

### Part 2: Reading Electrical Schematics

#### Drawing Types

| Drawing | Content |
| --- | --- |
| One-line (single-line) diagram | Power distribution from source to loads: transformers, breakers, buses, MCCs |
| Power circuit schematic | Motor feeders: breaker, contactor, overload or drive, motor |
| Control schematic (ladder) | Control power, relays, contactors, pushbuttons, safety circuits |
| PLC I/O wiring diagram | Each PLC channel to terminal blocks and field devices |
| Loop diagram | Every wire, terminal, junction box and device for one instrument loop |
| Panel layout and BOM | Physical arrangement and parts list |
| Terminal plan, wire list, cable schedule | Termination details and cable routing |

#### Symbols and Designations

Two symbol families are common. IEC 60617 dominates in Europe and many international projects, while ANSI/NEMA symbols (often called JIC style) are common in North America. Reference designations follow IEC 81346 (also known in older form as IEC 61346) or the ANSI-style abbreviations.

| Device | IEC 81346 letter | ANSI-style abbreviation |
| --- | --- | --- |
| Contactor or relay | K | M (starter), CR (control relay) |
| Circuit breaker or power switch | Q | CB |
| Fuse or protective device | F | FU |
| Overload relay | F | OL |
| Pushbutton or selector switch | S | PB, SS |
| Motor | M | M |
| Sensor | B | (varies) |
| Actuator or solenoid valve | Y | SOL |
| Terminal block | X | TB |
| Transformer | T | T, TR |
| Power supply | G | PS |
| Indicator lamp | H | PL |

#### Wire Color Conventions

Wire color rules depend on the governing standard: IEC 60204-1 for machinery in much of the world, NFPA 79 in the United States. Check the edition in force and the client specification.

| Circuit | IEC 60204-1 | NFPA 79 (typical) |
| --- | --- | --- |
| AC or DC power | Black | Black |
| AC control | Red | Red |
| DC control | Blue | Blue |
| Neutral | Light blue | White or gray |
| Protective earth | Green-yellow | Green or green-yellow |
| Circuits live when the disconnect is off | Orange | Yellow |

#### Ladder Diagram Conventions

- Vertical rails carry the supply (for example +24 V DC and 0 V, or L1 and L2).
- Each rung is a current path from one rail to the other and is numbered or referenced by sheet and column.
- Contacts are drawn in their de-energized state: normally open (NO) or normally closed (NC).
- Cross-references beneath each coil list every contact of that coil by location. This is how a reader finds where a relay is used.
- Wires carry unique numbers, and terminal blocks carry strip and terminal labels.
- Control power is usually fused, and a safety circuit is drawn separately.

#### Reading Method

1. Read the title block, drawing index and legend.
2. Start with the one-line diagram to find the source and the protective devices upstream of each load.
3. Follow the power circuit for each motor or heater.
4. Read the control circuit from the supply rail through each contact to the coil.
5. Use the cross-references to find where each coil's contacts appear.
6. On PLC I/O sheets, match each channel to its terminal and field device, and confirm the wiring style (sinking or sourcing, 2-wire or 4-wire).
7. Confirm shield and ground terminations.

#### Example: Pump Starter for P-101

**Example**

A text representation of a direct-on-line motor starter controlled by the PLC. Values are illustrative. Real designs follow motor nameplate data and local codes.

```text
POWER CIRCUIT (400 V, 3-phase)
L1 L2 L3 --- Q1 (MPCB, 6.3-10 A, set 8.5 A)
         --- K1 (contactor, main contacts 1/2, 3/4, 5/6)
         --- M1 (P-101, 4 kW, FLA about 8.5 A [nameplate governs])
         PE --------------------------------- M1 frame

CONTROL CIRCUIT (24 V DC)
+24V --- F2 (2 A) --- KS1 (safety relay output, E-stop chain) ---
         PLC DO %Q0.0 --- KA1 coil (interposing relay) --- 0V

CONTACTOR CIRCUIT
+24V --- KA1 contact 13-14 --- K1 coil A1/A2 --- 0V

FEEDBACK
+24V --- K1 aux contact 13-14 --- PLC DI %I0.0 (P-101 FB)
```

**Output**

- The PLC output only energizes a small interposing relay `KA1`, which protects the PLC output from the contactor coil's inrush and inductive kick.
- The E-stop acts through a safety relay `KS1` in the control power path, so stopping the motor does not depend on standard PLC logic. Safety functions should be designed against the applicable standards (for example ISO 13849-1 or IEC 62061), and this sketch is not a safety design.
- The feedback contact on `K1` gives the PLC true run status, which allows a fail-to-start alarm.

#### PLC I/O Wiring Essentials

- **Sinking and sourcing**: a sourcing output supplies positive current to the load. A sinking input provides the return path to 0 V. Input and output types must be matched to the field device, for example PNP sensors with sourcing-compatible inputs. Vendor documentation defines the exact convention.
- **Common (COM) groups**: I/O channels share commons in groups, so wiring diagrams show group commons and per-group fusing.
- **Relay versus transistor outputs**: relay outputs handle mixed voltages and larger loads but wear out. Transistor outputs switch fast and last longer but have current and voltage limits.
- **Inductive loads**: relay coils and solenoids need suppression such as a flyback diode (DC), an RC snubber or a MOV (AC) to protect contacts and outputs.
- **4-20 mA loops**: a 2-wire transmitter takes its power from the loop. A 3-wire has a separate supply and common. A 4-wire has separate supply and signal. Confirm which one the input card supports.
- **Shielding**: analog cable shields are commonly grounded at one end only, typically at the panel, to avoid ground loops. Follow the project grounding specification.

#### Calculations Used When Reading and Creating Schematics

**Voltage drop** in a two-conductor DC run of one-way length $L$, cross-section $A$, current $I$, and resistivity $\rho$:

$$V_{drop} = I \cdot \rho \cdot \frac{2L}{A}$$

For copper at 20 °C, $\rho \approx 1.72 \times 10^{-8}\ \Omega\cdot m$. Actual resistance rises with temperature.

**Example**

A 24 V DC device draws $I = 0.5\ A$ over a 50 m one-way run of $0.75\ mm^2$ copper:

$$R = 1.72\times10^{-8} \cdot \frac{2\times 50}{0.75\times10^{-6}} \approx 2.29\ \Omega$$



$$V_{drop} = 0.5 \cdot 2.29 \approx 1.15\ V \quad (\approx 4.8\%\ \text{of}\ 24\ V)$$

**Output**

The device sees about 22.85 V. Whether that is acceptable depends on the device's supply tolerance, which is why the design checks it on long runs.

**4-20 mA loop compliance.** The maximum total loop resistance for a supply voltage $V_{supply}$ and a transmitter minimum operating voltage $V_{min}$ is:

$$R_{max} = \frac{V_{supply} - V_{min}}{0.020}$$

With a 24 V supply and a 12 V minimum, $R_{max} = 600\ \Omega$. If the input card presents a 250 Ω shunt, about 350 Ω remains for cable and other devices.

**Scaling.** A current $I$ in mA converts to engineering units (EU) by:

$$EU = EU_{min} + \frac{I - 4}{16}\left(EU_{max} - EU_{min}\right)$$

For `LT-201` with range 0-3.0 m and $I = 12\ mA$, $EU = 1.5\ m$. The raw count used by the PLC for a given current varies by vendor and module configuration, so the scaling block must use the module's documented raw range.

**Motor circuit sizing (North American practice).** Under NFPA 70 (NEC) Article 430, branch-circuit conductors are commonly sized at 125 % of the motor full-load current from the code tables, with separate rules for overload and short-circuit protection. Table values, not nameplate, are used for conductor and short-circuit protection sizing in many cases. Verify against the adopted code edition and local amendments.

### Part 3: Creating P&IDs

#### Prerequisites

- Process flow diagram, heat and material balance, and equipment list.
- Design basis: pressures, temperatures, materials, fluids.
- Control philosophy: which variables are controlled, alarm philosophy, operating modes.
- Safety inputs: hazard study results, safety instrumented functions if applicable.
- Company or client drawing standards and legend.

#### Drafting Rules of Thumb

1. Flow runs generally left to right, with higher elevations toward the top of the sheet.
2. Avoid crossing lines. Where lines cross, follow the convention in the legend, such as a line break.
3. Show all equipment with tags, names, and key capacities.
4. Show every valve that affects operation or maintenance, including block, bypass, drain, vent and check valves.
5. Show relief valves with set pressure, and note their discharge destination.
6. Give each line a designation, and show line class changes.
7. Draw each control loop completely: sensor, transmitter, controller, final element and signal type.
8. Indicate fail positions on all control and on/off valves.
9. Show interlocks and trip initiators, with references to the cause-and-effect matrix.
10. Use off-page connectors with sheet references, and keep tag numbering consistent.

#### Tools

Common drafting platforms include AutoCAD P&ID, Aveva and Hexagon (Intergraph) engineering suites, and EPLAN P&ID, plus general diagram tools for small projects. Intelligent P&ID tools store each symbol as a database object, which supports automatic generation of instrument indexes and line lists. [Inference] Smaller student or hobby projects can use any diagram editor, as long as tag naming and revision discipline are kept.

#### Revision Stages

| Stage | Typical status | Purpose |
| --- | --- | --- |
| Issued for review | Draft | Internal and client comments |
| Issued for design | Approved basis | Detailed engineering can start |
| Hazard review | HAZOP or LOPA outcome incorporated | Safety changes recorded |
| Issued for construction | Frozen scope | Procurement and build |
| As-built | Marked up after commissioning | Final record |

Each revision must be traceable, with a revision block and cloud or marker around changes.

**Key Points**

- The P&ID is the source of the tag list. Create it early and keep it under change control.
- A missing bypass, a wrong fail position, or an unlabeled interlock causes real commissioning cost, so peer review and a hazard review are standard practice.
- Every change to a P&ID that adds or removes an instrument or final element must trigger updates to the I/O list, electrical schematics and PLC program.

### Part 4: Creating Electrical Schematics

#### Workflow

1. **Gather inputs**: P&ID, I/O list, motor and load list, available supply voltage and frequency, area classification, and environmental conditions.
2. **Define power architecture**: incoming supply, main disconnect, transformers, distribution, control voltage. Calculate loads and fault levels.
3. **Select devices**: breakers, contactors, drives, overloads, power supplies, safety relays, PLC and I/O modules, terminal blocks.
4. **Draw circuits**: power circuits, control circuits, PLC I/O sheets, safety circuits, communications.
5. **Apply numbering and cross-references**: sheet and column references, wire numbers, terminal labels, device designations.
6. **Generate documents**: BOM, wire list, terminal plan, cable schedule, drawing index.
7. **Design review**: check against code, standards and the client specification.
8. **Factory testing and as-built**: test against the drawings, mark redlines, and issue as-built drawings.

#### Tools

ECAD tools such as EPLAN Electric P8, AutoCAD Electrical, WSCAD and SEE Electrical maintain a device database, so cross-references, terminal plans and BOMs are generated from the drawing itself. QElectroTech is an open-source option for learning. Tool capabilities vary by version.

#### Design Checks

- **Short-circuit current rating (SCCR)**: for industrial control panels in North America, UL 508A defines how the panel's SCCR is determined. Component ratings and the supply's available fault current must be compatible.
- **Overcurrent and overload protection**: sized per motor data and the adopted code.
- **Grounding and bonding**: protective earth continuity, shield terminations, equipment bonding.
- **Control power**: fusing, power supply sizing with margin, and separation of AC and DC.
- **Segregation**: power and signal wiring separated or shielded to limit interference.
- **Safety functions**: E-stop and guard circuits with a documented safety function and verification. This work follows the applicable functional safety standards and is a specialist task.
- **Labelling**: devices, wires, terminals and cables match the drawings.

#### Drawing Set Contents

A typical set contains: a cover and drawing index, legend and abbreviations, one-line diagram, power circuits, control circuits, PLC rack and I/O sheets, network diagram, terminal plans, panel layout, BOM, and cable schedule.

### Part 5: Connecting P&IDs, Schematics and PLC Code

#### Traceability Chain

| Level | Artifact | Key identifier |
| --- | --- | --- |
| Process | P&ID | Tag (for example `LT-201`) |
| Index | Instrument index and I/O list | Tag, signal type, address |
| Electrical | Schematic and loop diagram | Tag, terminal, wire number |
| Control | PLC program and HMI | Tag, address, symbolic name |

A single missing link breaks traceability. Many teams maintain a spreadsheet or database as the master and generate the I/O list and PLC tag table from it.

#### Loop Diagram Contents

For each loop, the loop diagram shows: the field device with terminal numbers, junction box terminals, marshalling cabinet terminals, the PLC channel and its address, power supply and fuse, and shield handling. It is the primary document used by technicians for loop checks.

#### Cause-and-Effect Matrix

A cause-and-effect matrix lists initiating conditions (causes, for example `LSLL-202` low-low level) against actions (effects, for example trip `P-101`) and marks the intersections. It ties P&ID interlocks directly to PLC logic and is a primary test document at FAT and SAT.

### Common Errors and Quality Checklist

**Key Points**

- Tag mismatch between P&ID, I/O list, schematic and PLC code.
- Wrong fail position on a control or on/off valve.
- Missing manual bypass, drain or vent on the P&ID.
- Sinking and sourcing mismatch between sensor and input card.
- Undersized control power supply or missing per-group fusing.
- No suppression on inductive loads.
- Missing or incorrect cross-references so relay contacts cannot be traced.
- Shield grounded at both ends, or not at all, against project practice.
- Revision drift: schematic revised without updating the I/O list or program.

A quick checklist before issue:

1. Legend and symbols consistent across all sheets.
2. Every instrument on the P&ID is in the instrument index and I/O list.
3. Every I/O list entry appears on a schematic sheet with terminal and cable.
4. Every P&ID interlock appears in the cause-and-effect matrix and the PLC logic.
5. Power, voltage drop, loop compliance and protection calculations recorded.
6. Revision block, approvals and change log complete.

### Career and Certification Relevance

Reading and producing these drawings is a core competency for controls engineers, PLC programmers, commissioning engineers and instrumentation technicians. Hiring reviews and practical exams often ask a candidate to trace a signal from a P&ID instrument to a PLC address, or to find a fault using a schematic. Certification programs such as ISA's Certified Control Systems Technician (CCST) and Certified Automation Professional (CAP), and TÜV or other functional safety certificates, involve drawings and documentation. [Unverified] Exact exam content and eligibility rules change, so check the current program outline from the certifying body.

For a portfolio, a small but complete drawing set is persuasive evidence of skill. It would include a P&ID, an I/O list, a schematic set with a starter and analog loop, a cause-and-effect matrix and the matching PLC code.

**Conclusion**

P&IDs describe what the process needs, and electrical schematics describe how the control system connects to it. A PLC engineer reads a P&ID to derive I/O, control loops, fail-safe states and interlocks, and reads electrical schematics to confirm power, wiring and protection. Creating them well means following the applicable standards and legend, keeping tags consistent, and maintaining traceability through the I/O list, loop diagrams, cause-and-effect matrix and PLC code. Behavior and requirements can vary by standard edition, region, client specification and vendor, so always confirm against the governing documents for the project.

**Related Topics**

- Instrument loop diagrams and loop checks
- I/O list and tag database management
- Control narratives and cause-and-effect matrices
- Hazard studies (HAZOP, LOPA) and their effect on P&ID revisions
- Functional safety design (ISO 13849-1, IEC 62061, IEC 61511)
- UL 508A panel design and SCCR
- ECAD tools and automated documentation
- FAT and SAT documentation and as-built procedures
- Grounding, shielding and EMC practice in control panels
- Motor starters, soft starters and variable frequency drive circuits
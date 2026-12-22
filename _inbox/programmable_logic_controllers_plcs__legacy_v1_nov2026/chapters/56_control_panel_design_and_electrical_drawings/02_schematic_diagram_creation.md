## Schematic Diagram Creation


### Overview

An electrical schematic diagram is the detailed circuit drawing of a control panel. It shows every electrical connection between components using standardized symbols, in a layout optimized for understanding how the circuit works rather than where parts physically sit. Where an architecture drawing answers "what is in the system and how does it communicate?", the schematic answers "exactly how is each circuit wired, protected, and controlled?"

Schematics are the central design document of a control panel package. They are used to:

- **Build the panel**: panel shop technicians wire the enclosure from them.
- **Commission and test**: technicians verify each circuit against the drawing.
- **Troubleshoot and maintain**: maintenance staff trace faults by following signal and power paths.
- **Verify compliance**: reviewers and inspectors check protection, grounding, emergency stop, and safety circuit design against applicable standards.
- **Generate downstream documents**: bill of materials, terminal schedules, cable lists, and wire lists derive from the schematic data.

**Terminology refresher**

- **Schematic (circuit) diagram**: a drawing that represents circuits using symbols and connection lines, emphasizing function over physical layout.
- **Wiring diagram**: a drawing that emphasizes physical connections between devices, terminals, and cables. Often derived from the schematic.
- **Ladder diagram**: a schematic format in which power rails run vertically and control circuits are drawn as horizontal "rungs" between them.
- **Single-line (one-line) diagram**: a simplified power distribution drawing in which one line represents all conductors of a circuit.
- **Device tag (reference designation)**: a unique identifier for each component, such as `-K1` or `Q1`.
- **Cross-reference**: a notation linking a coil to its contacts, or a signal leaving one sheet to where it continues on another.
- **Terminal**: a connection point (usually on a DIN-rail terminal block) where field wiring meets panel wiring.
- **Wire number (wire tag)**: an identifier assigned to each electrical node so that every wire end can be matched to the drawing.
- **I/O list**: the table of all inputs and outputs with their addresses, tags, descriptions, and signal types.
- **BOM (bill of materials)**: the list of all parts with quantities and part numbers.
- **ECAD**: electrical computer-aided design software specialized for schematics, with a symbol library, a device database, and automatic reports.

> Symbols, tagging conventions, sheet layouts, and required content depend on the client specification, the industry, and the governing standards for the region (for example IEC-based or NFPA/UL-based practice). Always confirm which standards apply before starting.

### Inputs Required Before Drawing

A schematic can only be as good as the information it starts from.

| Input | Purpose |
| --- | --- |
| Functional specification and control philosophy | Defines what the circuit must do |
| P&IDs and process description | Identifies instruments, motors, valves, and interlocks |
| Architecture drawing | Defines controllers, network, panels, and power sources |
| I/O list | Signal count, types, and addresses |
| Motor and load list | Ratings for power circuits and protection |
| Single-line diagram and short-circuit data | Available fault current, feeder protection |
| Client specification and standards list | Symbols, tagging, wire colors, preferred manufacturers |
| Safety requirement specification and risk assessment | Required performance level or safety integrity level for each safety function |
| Environmental conditions | Temperature, ingress protection, hazardous area classification |
| Preferred components list | Approved manufacturers and part families |

**Key Points**

- Freeze the architecture and the I/O list as far as possible before detailed drawing. Late I/O changes force rework across several sheets.
- Collect the exact datasheets for the components to be used. Terminal designations, coil voltages, and contact configurations vary between models.

### Applicable Standards

> This list is a starting point. Edition numbers and applicability change over time, so verify against the contract documents.

| Subject | Commonly referenced standard |
| --- | --- |
| Electrical equipment of machines | IEC 60204-1 (international), NFPA 79 (United States) |
| Industrial control panels | UL 508A (North America), IEC 61439 (low-voltage switchgear assemblies) |
| Graphical symbols | IEC 60617, IEEE/ANSI Y32.2 and IEEE 315 |
| Reference designations | IEC 81346, IEC 61346 |
| Documentation | IEC 61082 (preparation of documents), IEC 62023 |
| Terminal marking | IEC 60445 (identification of equipment terminals and conductors), IEC 60947 series |
| Safety of machinery control systems | ISO 13849-1, IEC 62061 |
| Functional safety | IEC 61508, IEC 61511 (process industry) |
| National electrical code | NFPA 70 (NEC) in the United States, local wiring rules elsewhere |
| Hazardous areas | IEC 60079 series, NEC Article 500 and related |

### Drawing Sheet Structure

A complete schematic set is divided into sheets, each with a defined purpose. A typical ordering follows power from source to load, then control, then I/O, then communication.

| Section | Typical content |
| --- | --- |
| Cover and index | Project data, drawing index, revision table, standards list |
| Legend and symbol sheet | Symbols, abbreviations, wire color conventions, tag format |
| Power distribution | Incoming supply, main disconnect, transformers, branch protection |
| Motor power circuits | Motor starters, VFD power connections, overload protection |
| Control power | Control transformer, 24 V DC supplies, fusing, power monitoring |
| Safety circuits | E-stop chain, safety relays or safety controller wiring, guard interlocks |
| Control circuits | Contactor coils, relays, pilot devices, interlock logic (hardwired) |
| PLC power and CPU | Controller supply, communication modules |
| PLC digital inputs | Per-channel wiring to field devices, with terminals |
| PLC digital outputs | Per-channel wiring to loads, relays, and solenoids |
| PLC analog I/O | Shielded loops, transmitter power, grounding of shields |
| Network and communication | Ethernet and fieldbus connections, switches, shield handling |
| Remote panels and field devices | Junction boxes, field instruments, remote I/O |
| Terminal strip layouts | Terminal numbers and wire destinations |
| Panel and cable lists | Cross-reference lists, BOM, cable schedule |

### Drawing Conventions

#### Layout Orientation and Flow

| Convention | Practice |
| --- | --- |
| Reading direction | Left to right, top to bottom |
| Power circuits | Power flows from top (source) to bottom (load) |
| Ladder control circuits | Left rail and right rail (or positive and negative), rungs numbered in order |
| PLC I/O sheets | One I/O module per sheet or per group of channels, inputs and outputs shown separately |
| Sheet breaks | Continuation references that identify the target sheet and column or line |

#### Ladder Diagram Layout

In a ladder schematic, power rails are vertical lines and each control circuit is a horizontal rung. Control devices (switches, contacts) are on the left side of the rung and loads (coils, lamps) on the right, so that a short to ground on the load side cannot energize the load unintentionally in a grounded control system.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" role="img">
<title>Motor Start-Stop Ladder Schematic (svg_diagram)</title>
<rect x="0" y="0" width="720" height="420" fill="#ffffff" stroke="#999999" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Motor Start-Stop Ladder Schematic (svg_diagram)</text>
<line x1="80" y1="55" x2="80" y2="370" stroke="#333333" stroke-width="3" />
<line x1="640" y1="55" x2="640" y2="370" stroke="#333333" stroke-width="3" />
<text x="80" y="48" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111111">L1 (24 V DC +)</text>
<text x="640" y="48" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111111">L2 (0 V)</text>
<text x="50" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">1</text>
<line x1="80" y1="100" x2="130" y2="100" stroke="#333333" stroke-width="2" />
<line x1="130" y1="86" x2="130" y2="114" stroke="#333333" stroke-width="2" />
<line x1="146" y1="86" x2="146" y2="114" stroke="#333333" stroke-width="2" />
<line x1="146" y1="100" x2="200" y2="100" stroke="#333333" stroke-width="2" />
<text x="138" y="76" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">-S1</text>
<text x="138" y="132" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#555555">E-stop OK</text>
<line x1="200" y1="100" x2="250" y2="100" stroke="#333333" stroke-width="2" />
<line x1="250" y1="86" x2="250" y2="114" stroke="#333333" stroke-width="2" />
<line x1="266" y1="86" x2="266" y2="114" stroke="#333333" stroke-width="2" />
<line x1="250" y1="114" x2="266" y2="86" stroke="#333333" stroke-width="1.5" />
<line x1="266" y1="100" x2="330" y2="100" stroke="#333333" stroke-width="2" />
<text x="258" y="76" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">-S2</text>
<text x="258" y="132" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#555555">Stop (NC)</text>
<line x1="330" y1="100" x2="380" y2="100" stroke="#333333" stroke-width="2" />
<line x1="380" y1="86" x2="380" y2="114" stroke="#333333" stroke-width="2" />
<line x1="396" y1="86" x2="396" y2="114" stroke="#333333" stroke-width="2" />
<line x1="396" y1="100" x2="460" y2="100" stroke="#333333" stroke-width="2" />
<text x="388" y="76" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">-S3</text>
<text x="388" y="132" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#555555">Start (NO)</text>
<line x1="460" y1="100" x2="560" y2="100" stroke="#333333" stroke-width="2" />
<circle cx="580" cy="100" r="20" fill="#ffffff" stroke="#333333" stroke-width="2" />
<text x="580" y="104" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">-K1</text>
<line x1="600" y1="100" x2="640" y2="100" stroke="#333333" stroke-width="2" />
<text x="580" y="138" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#555555">Contactor coil</text>
<line x1="330" y1="100" x2="330" y2="170" stroke="#333333" stroke-width="2" />
<line x1="330" y1="170" x2="360" y2="170" stroke="#333333" stroke-width="2" />
<line x1="360" y1="156" x2="360" y2="184" stroke="#333333" stroke-width="2" />
<line x1="376" y1="156" x2="376" y2="184" stroke="#333333" stroke-width="2" />
<line x1="376" y1="170" x2="470" y2="170" stroke="#333333" stroke-width="2" />
<line x1="470" y1="170" x2="470" y2="100" stroke="#333333" stroke-width="2" />
<text x="368" y="146" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">-K1 (13-14)</text>
<text x="368" y="204" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#555555">Seal-in contact</text>
<text x="50" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">2</text>
<line x1="80" y1="280" x2="130" y2="280" stroke="#333333" stroke-width="2" />
<line x1="130" y1="266" x2="130" y2="294" stroke="#333333" stroke-width="2" />
<line x1="146" y1="266" x2="146" y2="294" stroke="#333333" stroke-width="2" />
<line x1="146" y1="280" x2="200" y2="280" stroke="#333333" stroke-width="2" />
<text x="138" y="256" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">-K1 (23-24)</text>
<line x1="200" y1="280" x2="560" y2="280" stroke="#333333" stroke-width="2" />
<circle cx="580" cy="280" r="18" fill="#ffffff" stroke="#333333" stroke-width="2" />
<text x="580" y="284" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">-H1</text>
<line x1="598" y1="280" x2="640" y2="280" stroke="#333333" stroke-width="2" />
<text x="580" y="316" text-anchor="middle" font-family="sans-serif" font-size="9" fill="#555555">Run indicator</text>
<text x="360" y="395" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#555555">Illustrative schematic. Device tags, overload and fusing omitted for clarity.</text>
</svg>

In the example, rung 1 forms the classic start-stop (seal-in) circuit. The stop button is normally closed (NC) so that a broken wire stops the motor (fail-safe wiring practice). The start button is normally open (NO). The auxiliary contact `-K1 (13-14)` in parallel with the start button holds the coil energized after the start button is released. Rung 2 uses a second auxiliary contact to power a run indicator.

#### Contact and Coil States

Schematics show devices in their **de-energized, unactuated, shelf state**: relays and contactors with no coil voltage, pushbuttons not pressed, limit switches in the position they have when the machine is at rest (state this in a note if it is not obvious), and valves in their spring-return position. Any exceptions are labeled.

### Device Tagging and Reference Designation

A consistent tagging system lets one device carry the same identity across the schematic, panel layout, BOM, PLC program, and field labels.

| Tag prefix (common examples) | Device type |
| --- | --- |
| Q | Circuit breakers, disconnects, motor-protective circuit breakers |
| F | Fuses and fuse holders |
| K | Contactors and relays |
| S | Pushbuttons, selector switches, limit switches |
| H | Indicator lamps, horns, beacons |
| M | Motors |
| T | Transformers |
| G | Power supplies |
| A | Assemblies and modules (PLC, drive, HMI) |
| X | Terminal blocks and connectors |
| B | Sensors and transducers |
| Y | Solenoid valves and actuators |
| W | Cables |

Prefix letters follow IEC 81346 and its predecessors in many European projects, while North American practice often uses different letters (for example `CR` for control relay, `M` for motor starter, `PB` for pushbutton, `FU` for fuse). Use the scheme required by the project.

A tag may combine hierarchical levels, such as function, location, and product:

```text
=A1+CP100-K12
|   |     |
|   |     +-- Product: relay K12
|   +-------- Location: control panel CP100
 +------------ Function / system: area A1
```

Use the simplest form that the project standard allows. Very long tags make drawings hard to read.

**Key Points**

- Each device tag must be unique within the project.
- The same tag appears on the schematic, the panel layout, the nameplate, and the BOM.
- Terminals, cables, and wires follow their own consistent numbering rules.

### Power Circuit Design in the Schematic

#### Branch Circuit Protection

Every branch circuit must be protected against overload and short circuit. The schematic shows each protective device with its tag, rating, and type.

| Load | Typical protection and control chain |
| --- | --- |
| Motor, across-the-line | Disconnect, short-circuit protection (fuse or motor-protective circuit breaker), contactor, overload relay |
| Motor with VFD | Disconnect, branch protection, line reactor or filter (if specified), VFD, motor (with PE and shield termination) |
| Control transformer | Primary fuses, transformer, secondary fuse or breaker |
| 24 V DC supply | Input protection, supply, output monitoring, distribution through branch protection |
| Heater, solenoid, other loads | Fuse or breaker sized for the load and cable |

Ratings, interrupting capacity, and coordination come from the applicable code and a short-circuit analysis. For panels in North America, the short-circuit current rating (SCCR) of the assembly is marked and must not be lower than the available fault current at the installation point.

#### Conductor and Protection Sizing

A first-pass conductor current check starts from the load current.

For a three-phase motor, the full-load current can be estimated from power and voltage:

$$I = \frac{P}{\sqrt{3}\, V\, \eta\, \cos\varphi}$$

where $P$ is the rated shaft power, $V$ is the line-to-line voltage, $\eta$ is the efficiency, and $\cos\varphi$ is the power factor. Always use the nameplate full-load current and the code tables where required, because the formula gives only an estimate.

**Example**

A 7.5 kW motor at 400 V with $\eta = 0.90$ and $\cos\varphi = 0.85$:

$$I = \frac{7500}{1.732 \times 400 \times 0.90 \times 0.85} = \frac{7500}{530} \approx 14.2\ \text{A}$$

The nameplate value, derating for ambient temperature and grouping, and the applicable code then determine the actual conductor size and protection settings.

#### Voltage Drop

For long control or power cables, check the voltage drop:

$$\Delta V = I \cdot R_{cable} = I \cdot \frac{\rho\, L}{A}$$

For a two-wire DC circuit the conductor length is counted twice (out and back):

$$\Delta V = \frac{2 \rho L I}{A}$$

where $\rho$ is the conductor resistivity (about $0.0175\ \Omega\,\text{mm}^2/\text{m}$ for copper at room temperature, higher at operating temperature), $L$ is the one-way length, $I$ is the current, and $A$ is the cross-sectional area.

**Example**

A 24 V DC solenoid draws 0.5 A and is 60 m from the panel using $1.0\ \text{mm}^2$ copper wire:

$$\Delta V = \frac{2 \times 0.0175 \times 60 \times 0.5}{1.0} = 1.05\ \text{V}$$

That is about 4.4% of 24 V. Many designs limit the drop to a few percent, and the solenoid must still pull in reliably at the reduced voltage. If the limit is exceeded, use a larger conductor, shorten the run, or raise the supply voltage within the device tolerance.

### Control Power Design

| Item | Schematic practice |
| --- | --- |
| Control voltage | Choose and state it clearly (24 V DC is common for PLC-based control, 120 V AC and 230 V AC for some relay circuits) |
| Separation | Keep AC and DC circuits on separate sheets or sections |
| Control transformer | Show primary and secondary protection, and bonding of the secondary where the standard requires it |
| 24 V DC supplies | Show input protection, supply tag and rating, output fusing or electronic protection, and distribution |
| Redundant supplies | Show both supplies and the decoupling module |
| Power monitoring | Show supply OK contacts or signals wired to PLC inputs |
| Distribution | Fuse or protect each branch (field I/O, PLC, HMI, safety) separately so a short in one branch does not take down the rest |

**Fusing and branch selectivity**

A common approach is to give each functional group its own protected branch so that a fault trips the smallest possible part of the system. Electronic circuit protection modules or small DC breakers are frequently used for 24 V distribution, and their trip characteristics must match the supply's short-circuit current capability.

### PLC Input and Output Wiring

#### Digital Inputs

| Practice | Reason |
| --- | --- |
| One sheet section per module, one line per channel | Traceability from field device to PLC address |
| Show channel address, I/O tag, and description at each channel | Cross-reference with I/O list and program |
| Use common (return) connections clearly | Avoids sinking/sourcing errors |
| Indicate sinking (NPN) or sourcing (PNP) device type | Wrong type prevents the input from working |
| Show terminal block numbers for field connections | Links to terminal layout |
| Use normally closed devices for safety-related and stop functions | Wire break results in a safe state |

A channel block commonly lists:

```text
%I0.0   | Address
-B101   | Device tag
PE-101  | Description: Level high switch
X1:12   | Terminal
24V     | Supply
```

#### Digital Outputs

| Practice | Reason |
| --- | --- |
| Show load type and current | Verify against the output module rating |
| Use interposing relays for large or inductive loads | Protects PLC output stages and gives isolation |
| Add suppression across inductive loads (diode for DC coils, RC snubber or varistor for AC coils) | Limits switching transients |
| Group outputs by common and fuse | Respects module group limits |
| Identify relay contact outputs versus transistor outputs | Different ratings and polarity rules |

The current in a group of outputs must stay within the module's group rating:

$$\sum_{j \in group} I_j \le I_{group,max}$$

**Example**

An 8-channel transistor output group is rated for a maximum of 4 A per group with 0.5 A per channel. Eight solenoids at 0.6 A each exceed the per-channel rating (0.6 A > 0.5 A) and the group total of 4.8 A exceeds 4 A, so the design must use interposing relays or a higher-rated module. This check is easy to do at schematic stage and expensive to find during commissioning.

#### Analog Inputs and Outputs

| Item | Practice |
| --- | --- |
| Signal type | 4-20 mA, 0-10 V, thermocouple, RTD. State on each channel. |
| Loop power | Show whether the loop is powered by the module (active) or externally (passive, 2-wire), and show wiring accordingly |
| Shielding | Use shielded twisted pair, and show where the shield is terminated, typically at one end (panel side) to avoid ground loops, unless the standard or device guidance specifies otherwise |
| Loop resistance | Check against transmitter and module limits |
| Isolation | Note isolated versus non-isolated channels and the need for signal isolators |
| Hazardous areas | Show barriers or isolators with their certification references |

For a 4-20 mA loop with a 24 V supply, a minimum transmitter voltage $V_{tx,min}$, and a total loop resistance $R_{loop}$ (module input resistor plus cable plus any other series elements), the loop works if:

$$V_{supply} - V_{tx,min} \ge I_{max} \cdot R_{loop}$$

**Example**

Supply 24 V, transmitter minimum operating voltage 10 V, maximum current 22 mA (to allow for alarm values), input resistance 250 Ω, cable resistance 40 Ω:

$$I_{max} R_{loop} = 0.022 \times (250 + 40) = 6.38\ \text{V} \le 24 - 10 = 14\ \text{V}$$

The loop has a comfortable margin of about 7.6 V.

#### Communication Wiring

Show each communication connection with the connector or terminal designation, cable type, shield termination, and any termination resistors or bus terminators the protocol requires. For Ethernet, show port labels and patch cable or field cable references. For serial links (RS-485, for example), show polarity, termination, and bias.

### Safety Circuit Schematics

Safety circuits must be clearly identified and designed for the required performance level or safety integrity level, based on the risk assessment.

| Element | Schematic content |
| --- | --- |
| Emergency stop devices | NC contacts, usually dual-channel, with tag and location |
| Safety relay or safety controller | Terminal designations from the manufacturer, supply, reset input, and feedback loop |
| Guard door interlocks | Dual-channel contacts or coded sensors, with actuator type |
| Light curtains and scanners | Output signal switching devices (OSSD), supply, and muting inputs |
| Safe outputs | Forcibly guided (mechanically linked) contacts for contactors, with feedback contacts in the reset loop |
| Safe torque off | Wiring of the dual STO inputs on drives |
| Reset | Manual reset device location and feedback monitoring |
| Cable and wiring practice | Separate routing and tagging of safety wiring, and short-circuit protection of dual-channel wiring |

A safety function is characterized by its category or architecture, diagnostic coverage, mean time to dangerous failure of components, and common cause measures. These properties are calculated and documented outside the schematic, and the schematic must match the verified design. Any change to a safety circuit should trigger a re-verification of the safety function.

> Safety circuit design must follow the safety requirement specification and the applicable machinery or process safety standards. Do not modify certified safety wiring without re-validation.

### Cross-References and Sheet Navigation

Cross-references let a reader find every use of a device and follow a circuit across sheets.

| Reference type | Purpose |
| --- | --- |
| Coil-to-contact reference | Under each coil, list the sheet and column or line of each of its contacts. Beside each contact, show the coil location. |
| Signal continuation | At the end of a wire leaving the sheet, show the sheet and location where it continues |
| Terminal reference | Next to each terminal, show the sheet where the field cable is shown |
| Device parent-child | Show multi-contact devices with each contact set on its related circuit sheet and a reference back to the parent |
| Power source reference | Label supply buses with a source sheet |

Format example for a coil reference under `-K1`:

```text
-K1
 13-14 -> 05.3
 23-24 -> 06.1
 31-32 -> 08.4
```

where `05.3` means sheet 5, column 3. ECAD systems generate these automatically from the schematic database, which is a main advantage of using ECAD instead of general-purpose drawing tools.

### Wire and Terminal Numbering

#### Wire Numbering

| Rule | Practice |
| --- | --- |
| Electrical node rule | All points electrically connected share the same wire number |
| Uniqueness | Different nodes have different wire numbers |
| Scheme | Use a documented structure, such as sheet-based numbering, or numbering by circuit type (for example, 24 V positive as `L+`, 0 V as `M`) |
| Visibility | Number placed near each wire end and at each break across a device |
| Color coding | Wire color requirements per standard or client (for example, protective earth green/yellow, neutral blue in IEC practice, and standard colors for AC and DC control) |
| Labeling | Wire labels at both ends in the physical panel |

A wire number must change when the wire passes through a device (a contact, a fuse, or a terminal that changes the electrical node), as the conductor on each side carries a different potential or signal.

#### Terminal Numbering

| Rule | Practice |
| --- | --- |
| Terminal strips | Unique strip tag (for example `X1`, `X2`) with consecutive terminal numbers |
| Segregation | Separate strips or sections for power, control, 24 V DC, analog, communication, and safety |
| Spare | Include spare terminals (commonly 10% to 20%) |
| Jumpers | Show jumper bridges between adjacent terminals |
| Ground terminals | PE terminals are green/yellow and identified separately |
| Field versus internal | Clearly mark which side is field wiring and which is internal panel wiring |

### Grounding, Shielding, and EMC on the Schematic

| Item | Practice |
| --- | --- |
| Protective earth (PE) | Show PE conductor to every metal enclosure part, door, mounting plate, and PE terminal |
| Functional earth | Show functional earth connections for filters, shields, and signal grounds |
| DC 0 V reference | State clearly whether the 0 V is earthed, floating, or monitored |
| Shield termination | Show where each cable shield terminates and how (clamp, terminal, or 360° connection) |
| Filters and surge protection | Show line filters, surge arresters, and RFI filters with their ratings |
| Separation of power and signal | Note requirements for segregated routing in cable lists and panel layout |
| VFD wiring | Show motor cable shield bonding and PE at both the drive and the motor |

Some regulatory frameworks and industry rules require a specific grounding scheme (such as TN, TT, or IT) for the installation. The schematic should state the assumed system earthing.

### ECAD Workflow

```mermaid
flowchart TD
    A[Set up project: standards, templates, tag scheme, symbol library] --> B[Import or define device data: part numbers, terminals, macros]
    B --> C[Draw power distribution and control power sheets]
    C --> D[Draw motor and load power circuits]
    D --> E[Draw safety and control circuits]
    E --> F[Draw PLC power, I/O, and communication sheets]
    F --> G[Place terminals, cables, and shields]
    G --> H[Run design rule checks and cross-reference updates]
    H --> I{Errors or warnings?}
    I -- Yes --> J[Correct drawing and data]
    J --> H
    I -- No --> K[Generate reports: BOM, wire list, terminal plan, cable list]
    K --> L[Internal review and approval]
    L --> M[Issue for panel build]
    M --> N[Update to as-built after commissioning]
```

#### Benefits of ECAD Over General Drawing Tools

| Capability | Benefit |
| --- | --- |
| Symbol library linked to a device database | Consistent symbols with part numbers, terminal designations, and datasheets |
| Automatic cross-references | Reduces cross-reference errors |
| Automatic wire and terminal numbering | Faster and less error-prone |
| Design rule checks | Detect duplicate tags, unconnected terminals, open circuits, and conflicting nets |
| Report generation | BOM, wire lists, terminal and cable schedules directly from the schematic database |
| Macros and templates | Reuse standard circuits (motor starter, E-stop, PLC I/O card) |
| Panel layout integration | Link the schematic to the physical layout and 3D panel models |
| Revision tracking | Compare revisions and manage changes |

Reuse of well-tested macros reduces errors, but each reused circuit must be checked against the specific project ratings and standards.

### Worked Example: Motor Starter Circuit With PLC Control

The following shows how a single motor circuit appears across sheets. Values are illustrative.

| Sheet | Content |
| --- | --- |
| Power | `-Q10` motor protective circuit breaker (14 A setting range 11-16 A), `-K10` contactor, `-M10` motor 7.5 kW 400 V |
| Control | `-K10` coil on 24 V DC through PLC output interposing relay `-K10R`, with safety enable contact in series |
| PLC output | `%Q0.4` drives `-K10R` coil, with a flyback diode across the coil |
| PLC input | `%I0.7` reads `-K10` auxiliary contact (run feedback), `%I0.8` reads `-Q10` auxiliary contact (breaker status) |
| Safety | Safety relay output enables the `-K10` coil circuit only when the E-stop and guard circuits are healthy |
| Terminal | `X2:41-44` field wiring for the motor thermistor and local stop (if provided) |

**Signal chain**

```text
PLC %Q0.4 -> -K10R coil -> -K10R contact -> Safety enable contact (-K90) -> -K10 coil
-K10 main contacts -> overload/protection -Q10 -> motor -M10
-K10 aux contact (13-14) -> PLC %I0.7 (run feedback)
-Q10 aux contact -> PLC %I0.8 (breaker OK)
```

Using feedback contacts lets the PLC program detect that a commanded contactor did not close or opened unexpectedly, and raise a fault.

**Control-circuit current check**

The 24 V DC contactor coil draws 0.12 A and the interposing relay coil draws 0.02 A. A PLC transistor output rated 0.5 A per channel drives only the interposing relay coil (0.02 A), which satisfies the rating with margin. Driving the contactor coil directly (0.12 A) would also be within the rating in this example, but inrush current and the value of the group total should be verified against the datasheet before omitting the interposing relay.

### Documentation Content Checklist for a Complete Schematic Set

- [ ] Cover sheet with project data, drawing index, and revision table.
- [ ] Legend with symbols, tag format, wire colors, and abbreviations.
- [ ] Power supply and distribution sheets with all protective devices, ratings, and SCCR where applicable.
- [ ] Motor and load power circuits, each with disconnect, short-circuit protection, overload protection, and control.
- [ ] Control power sheets with transformer, supply, and fuse details.
- [ ] Safety circuits clearly identified, with performance requirement noted.
- [ ] PLC power, CPU, and communication sheets.
- [ ] All I/O channels shown with address, tag, description, and terminal.
- [ ] Analog loops with shielding, power, and grounding indicated.
- [ ] Cross-references complete and verified.
- [ ] Terminal layouts and cable lists consistent with the schematics.
- [ ] Grounding, bonding, and shield termination shown.
- [ ] Notes listing standards, device states, and assumptions.
- [ ] BOM generated and consistent with part numbers on the drawing.

### Quality Control and Review

| Review step | What to check |
| --- | --- |
| Self-check | Tags, wire numbers, terminal uniqueness, and cross-references |
| Design rule check (ECAD) | Unconnected pins, duplicate tags, potential conflicts, short circuits |
| Peer review | Circuit logic against the functional specification, safety function integrity |
| Specification compliance | Client standard, symbol set, labeling, wire colors |
| Rating verification | Conductor sizes, protection settings, power supply capacity, I/O group limits |
| Interface check | I/O list against PLC wiring, networks against the architecture drawing |
| Dry run (walk-through) | Trace each function from field input through PLC to output on the drawing |
| Pre-build verification | BOM completeness, availability of parts, panel layout consistency |
| As-built review | Redlines from commissioning incorporated into the final issue |

A useful technique is the **signal trace walk-through**: pick a function (for example "start conveyor"), and follow it from the operator command through the PLC, interposing relay, safety enable, contactor, protection, and motor, confirming on the drawing that each link exists and is correctly tagged.

### Common Pitfalls

- **Inconsistent tags**: the same device has different names on the schematic, the layout, and the PLC program.
- **Missing or wrong cross-references**: a contact is used on a sheet with no reference to its coil.
- **Wire number errors**: two different nodes share a number, or one node carries two numbers.
- **Exceeding I/O module ratings**: per-channel or group current limits ignored.
- **Wrong sinking/sourcing assumption**: PLC inputs and field devices incompatible.
- **No suppression across inductive loads**: relay and solenoid coils damage outputs or cause noise.
- **Single-ended shields shown incorrectly or not at all**: grounding noise problems.
- **Safety wiring not segregated or not identified**: reduces integrity and complicates verification.
- **Ignoring terminal capacity**: too many conductors per terminal or conductor size not suited to the terminal.
- **No spare capacity**: no spare terminals, channels, or protection devices for future change.
- **Unreadable sheets**: too many circuits on one sheet, text too small.
- **Drawings not updated after changes**: panel built to an older revision, or as-built never produced.
- **Devices shown in the wrong state**: an unusual normal state not noted.
- **Unverified reused macros**: standard circuits copied without checking ratings and voltages.

### Practical Tips

- Draw **one function per rung or block** and keep circuits short enough to read at a glance.
- Use **standardized sheet layouts** for repeating circuits so that technicians recognize them.
- Add **descriptive text** (device function, load description, I/O comment) on every device so the drawing can be read without a separate list.
- Keep **power and control on separate sheets**, and keep different voltage systems visually distinct.
- Place **protective devices near the source end** of each circuit on the drawing.
- Build and maintain a **library of approved macros** (motor starter, VFD, E-stop circuit, I/O module) that already conform to the project standard.
- Number sheets in the **order a technician will use them**, and keep the index current.
- Run **ECAD design rule checks** frequently during drawing and not only at the end.
- Request **datasheets or ECAD part data** from manufacturers for every component, so that terminal designations are exact.
- Keep **an issue log of design decisions and open points** to avoid losing track of assumptions.

**Conclusion**

Schematic diagram creation converts the control philosophy, I/O list, and architecture into a precise, buildable, and testable description of every circuit in the panel. Good schematics use standardized symbols and a consistent tagging scheme, show devices in a defined state, protect every circuit appropriately, wire PLC inputs, outputs, and analog loops with attention to device compatibility and ratings, and treat safety circuits and grounding with explicit care. Cross-references, wire and terminal numbering, and ECAD-generated reports keep the drawing set internally consistent and ready for panel build, commissioning, and maintenance. Which symbols, tags, and design rules apply depends on the project specification, the client, and the regional standards, so those must be confirmed at the start and the finished drawing set verified against them before issue.

**Related Topics**

- Control system architecture drawings and network diagrams
- Power distribution single-line diagrams and short-circuit analysis
- I/O lists, address allocation, and spare capacity planning
- Control panel layout and back-panel design
- Terminal block selection, terminal strip layouts, and cable schedules
- Wire sizing, conductor protection, and voltage drop calculations
- Motor control circuits, starters, soft starters, and VFD wiring
- Safety circuit design: e-stop, interlocks, and safety relay wiring (ISO 13849, IEC 62061)
- Grounding, bonding, shielding, and EMC practices in control panels
- ECAD software, symbol libraries, macros, and automated report generation
## Cable Schedules and Wiring Diagrams


### Overview

A **wiring diagram** shows the physical connections between devices, terminals, and cables of a control system, so that a technician can build, test, and troubleshoot it without ambiguity. A **cable schedule** is the tabular register of every cable in the installation, listing its identity, construction, endpoints, length, and routing. Together with the schematic and the panel layout, these documents turn a PLC design into something that can be purchased, installed, commissioned, and maintained.

A **schematic** (elementary or circuit diagram) shows *how a circuit functions*. A **wiring diagram** shows *how the circuit is physically connected*. The cable schedule shows *which cable carries which connection, where it runs, and how long it is*. A complete document set keeps all three consistent through shared **device tags**, **wire numbers**, **terminal numbers**, and **cable tags**.

A good set of cable and wiring documents is:

- **Complete.** Every conductor and every cable in the project appears on at least one document.
- **Traceable.** Any signal can be followed from the field device through the cable, terminals, and wires to the PLC channel, and back.
- **Consistent.** Tags and numbers match between schematics, wiring diagrams, schedules, labels, and the I/O list.
- **Buildable.** The documents state conductor size, color, insulation, length, termination, and shield treatment.
- **Revision-controlled.** The as-built documents match what is installed.

### Document Family and Roles

| Document | Question It Answers | Typical Content |
| --- | --- | --- |
| **Schematic (elementary) diagram** | How does the circuit work? | Symbols, power and control circuits, contact cross-references |
| **Wiring (connection) diagram** | How is each device physically wired? | Device terminals, wire numbers, wire colors and sizes, terminal strips |
| **Interconnection diagram** | How are separate enclosures and field devices linked? | Cables between panels, junction boxes, and field devices, with cable tags and core numbers |
| **Terminal diagram / terminal schedule** | What lands on which terminal point? | Terminal strip layout, incoming cable core, outgoing wire, destination |
| **Wire list (from-to list)** | Which two points does each wire connect? | Wire number, from point, to point, size, color, length |
| **Cable schedule** | What cables exist and where do they run? | Cable tag, type, size, endpoints, length, route, notes |
| **Instrument loop diagram** | What is the complete path of one measurement or control loop? | Field device, junction box, marshalling, PLC channel, power source, shield |
| **I/O list** | Which field signal is on which PLC channel? | Signal tag, description, module, channel, type, range |
| **Panel layout** | Where is each device physically mounted? | Dimensioned back panel and door views |
| **Raceway (cable tray/conduit) schedule** | Through which route does each cable travel? | Tray and conduit identifiers, fill, segregation class |

IEC 61082-1 defines kinds of documents used in electrotechnology (including circuit diagrams, unit wiring diagrams, terminal diagrams, and interconnection diagrams), IEC 61346 / IEC 81346 define structuring principles and reference designations, and IEC 60617 defines graphical symbols. In North America, ANSI/IEEE symbol and designation conventions (for example IEEE 315 class letters) and ISA instrumentation practice are common. [Inference] Which standards apply is usually set by the customer specification or company drawing standard, and the edition in force differs by project.

### Wiring Diagram Styles

Different representations suit different jobs. Many ECAD systems can generate several from one database.

| Style | Description | Best For | Limitation |
| --- | --- | --- | --- |
| **Point-to-point** | A line is drawn directly between each pair of terminals | Small panels, simple devices | Becomes unreadable on dense panels |
| **Baseline (highway)** | Wires leave each device and run to a common line or bus with destination labels | Medium panels | Needs consistent destination labeling |
| **Wireless (tabular, from-to)** | No lines are drawn; each terminal has a label that names its destination | Large panels, prefab assemblies | Hard to visualize without the list |
| **Terminal-strip (cable-core)** | Terminal strips are drawn with incoming cables and core numbers above and outgoing wires below | Field marshalling, junction boxes | Needs good terminal numbering |
| **Interconnection (cable-centric)** | Boxes represent enclosures; cables are drawn as bundles with cable tags and core detail | Multi-panel systems | Does not show internal wiring |
| **Loop diagram** | One drawing per instrument loop, left to right from field to controller | Process instrumentation, commissioning | One drawing per loop increases document count |

**Key Points**

- Pick one style per drawing type and apply it consistently across the project.
- Cable-centric diagrams (interconnection) and device-centric diagrams (wiring) answer different questions. Both are normally required.
- A tabular wire list is the most compact way to deliver connection data to fabrication, and also the easiest to check automatically.

### Identification Conventions

#### Device Tags

A **device tag** (reference designation) uniquely identifies each device, for example `PS1` (power supply), `K3` (relay), `PT-101` (pressure transmitter), or `TB2` (terminal strip). The tag appears on schematics, wiring diagrams, the bill of materials, and the physical nameplate. One tag identifies one device within the project.

#### Terminal and Connection Designation

A connection point is written as `TAG:TERMINAL`, for example `TB1:21`, `AI1:CH0+`, or `K3:A1`. Terminal markings printed by the manufacturer (for example `A1`, `A2`, `13`, `14`, `L1`, `T1`) are kept exactly as they appear on the device.

#### Wire Numbering

A **wire number** identifies a conductor or a set of conductors at the same electrical potential. Common schemes:

| Scheme | Rule | Example |
| --- | --- | --- |
| **Sequential by net** | Each electrical node (all points joined without passing through a device) gets one number | Net 103 includes every terminal joined to 103 |
| **Sheet-and-line based** | Number encodes the drawing sheet and line where the wire originates | Sheet 5, line 12 gives `512` |
| **Function prefixed** | Letter prefix marks voltage or function | `L1-101`, `DC24-205`, `COM-301` |
| **Device-terminal based** | The wire is named by one of its endpoints | `K3-A1` |

Rules that prevent confusion:

- The same number is used for every conductor on the same net, and a **different** number is used whenever the wire passes through a device (a contact, fuse, or relay) that changes its potential.
- The wire number is printed on **both ends** of the conductor, commonly on the ferrule sleeve or heat-shrink marker.
- Cable cores keep their cable core number or color, and the wire number is assigned on the panel side of the terminal.
- A field cable has a **cable tag** (for example `W103`). Its cores are identified as `W103/1`, `W103/2`, and so on, or by core color.

#### Cable Tag Format

A cable tag should be short, unique, and informative. A typical structure is:

$$\text{Cable tag} = \langle \text{prefix} \rangle - \langle \text{area or panel} \rangle - \langle \text{sequence} \rangle$$

Examples: `W-101`, `CP101-W007`, `P-2-031` (P for power, area 2, number 31). Prefix letters often separate classes such as power, control, instrument, communication, and safety, which also supports routing segregation.

#### Conductor Color Codes

Color codes help identify function at a glance. Common conventions:

| Function | NFPA 79 (typical) | IEC 60204-1 (typical) |
| --- | --- | --- |
| Ungrounded AC or DC power conductors | Black | Black |
| AC control, ungrounded | Red | Red |
| DC control, ungrounded | Blue | Blue |
| Control circuit that stays energized when the main disconnect is off (foreign or interlock power) | Yellow | Orange |
| Grounded AC conductor (neutral) | White or gray | Light blue |
| Grounded DC conductor (common) | White with blue stripe | Blue or light blue per the circuit [Inference] |
| Equipment grounding / protective earth | Green or green with yellow stripe | Green-yellow (bi-color) |

[Inference] Color requirements differ by standard, edition, and customer specification, and field cables supplied by manufacturers may use their own core colors. The wiring documents should always state which scheme applies, and any cable core colors that differ from panel wire colors should be recorded in the cable schedule or terminal schedule.

### Cable Schedules

#### Purpose

A cable schedule is used to:

1. **Specify** each cable for purchasing: type, number of cores, conductor size, voltage rating, shield, jacket, and approvals.
2. **Define** endpoints, so installers know where each end lands.
3. **Estimate** quantities, cable lengths, and cost.
4. **Plan** routing, segregation, tray fill, and pulling.
5. **Support** testing, since every cable has a record to tick off during checkout.
6. **Serve** maintenance, by providing the source of truth for replacement cable data.

#### Typical Fields

| Field | Description |
| --- | --- |
| **Cable tag** | Unique identifier |
| **Service / signal** | Function, for example "PT-101 pressure signal" |
| **From** | Source location and terminal, for example `JB-12:TB3` |
| **To** | Destination location and terminal, for example `CP-101:TB1:21-23` |
| **Cable type / spec** | Construction and catalog or specification reference |
| **Cores × size** | For example 2 × 0.75 mm² or 3 × 14 AWG |
| **Shield** | None, overall, individual pair, or overall plus pair |
| **Voltage / class** | For example 300 V, 600 V, 1 kV |
| **Length** | Routed length including service loops |
| **Route** | Tray, conduit, or duct identifier |
| **Segregation class** | Power, control, signal, communication, safety |
| **Termination detail** | Gland or connector type, shield treatment, ferrule type |
| **Drum / lot reference** | For purchasing and traceability |
| **Status / revision** | Planned, installed, tested, as-built |
| **Notes** | Special requirements such as flexing, oil resistance, or hazardous-area marking |

#### Example Cable Schedule

| Tag | Service | From | To | Cable Type | Cores × Size | Shield | Length (m) | Route |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| W100 | 400 V supply to panel | MCC-1:Q5 | CP-101:DS1 | Power, 0.6/1 kV | 3 × 6 mm² + PE | None | 35 | T-01 |
| W101 | Fan motor M-101 | CP-101:VFD1 U-V-W | M-101 terminal box | VFD (symmetrical), 0.6/1 kV | 3 × 4 mm² + 3 × 1.5 mm² PE | Overall braid | 40 | T-02 |
| W102 | Valve coil YV-101 | CP-101:TB1:11-12 | YV-101 | Control, 300/500 V | 2 × 1.5 mm² | None | 80 | T-03 |
| W103 | Pressure transmitter PT-101 | CP-101:TB1:21-23 | PT-101 | Instrument, twisted pair | 1 pair × 0.75 mm² | Overall foil + drain | 120 | T-04 |
| W104 | RTD TT-102 (3-wire) | CP-101:TB1:31-34 | TT-102 | Instrument, 3 cores | 3 × 0.75 mm² | Overall foil + drain | 85 | T-04 |
| W105 | Ethernet to remote I/O | CP-101:SW1:P3 | RIO-1:X1 | Industrial Ethernet, Cat 6 | 4 pairs | S/FTP | 60 | T-05 |
| W106 | E-stop ES-201 (dual channel) | CP-101:SR1 | ES-201 | Control, 300/500 V | 4 × 0.75 mm² | None | 45 | T-03 |

[Inference] Cable constructions such as the symmetrical VFD cable are manufacturer-specific, so the exact core and protective-earth conductor sizes should be taken from the selected cable's datasheet.

#### Cable Types Commonly Scheduled

| Cable Class | Typical Use | Key Properties to Specify |
| --- | --- | --- |
| **Power cable** | Supply feeders, motor leads | Voltage rating, conductor material and size, insulation, armor if needed |
| **VFD (motor) cable** | Drive-to-motor connection | Symmetrical layout, low-capacitance insulation, overall shield for EMC, rated for repetitive voltage peaks |
| **Multicore control cable** | Discrete signals, solenoid valves, relays | Numbered or colored cores, voltage rating, jacket |
| **Instrument cable** | 4-20 mA, RTD, strain gauge | Twisted pairs, shield (overall or per pair), drain wire, low capacitance |
| **Thermocouple extension cable** | Thermocouple to PLC | Same thermocouple type and alloy, correct polarity color code |
| **Industrial Ethernet cable** | Controller and device networking | Category (Cat 5e / 6 / 6A), shielding, solid or stranded conductors, flex rating, jacket compatibility |
| **Fieldbus cable** | PROFIBUS, DeviceNet, CAN, Modbus RTU/RS-485, and others | Impedance and capacitance per protocol, shield, color-coded jacket by system |
| **Safety circuit cable** | E-stops, interlocks, light curtains | Core arrangement for redundant channels, shielding if required, identification |
| **Armored or tray-rated cable** | Direct burial, exposed tray, mechanical protection | Armor type, tray rating (for example TC-ER in the US), outer jacket |
| **Flexible / drag-chain cable** | Moving machine parts | Flex class, minimum bend radius, torsion resistance, PUR or TPE jacket |

Environmental ratings affect the choice of jacket: oil resistance, UV resistance, halogen-free low-smoke properties, chemical resistance, and operating temperature range. Approvals such as UL types (for example PLTC, ITC, TC, TC-ER) or IEC/EN harmonized designations depend on jurisdiction. [Inference] Approval categories and permitted uses vary between code editions, so confirm them against the code in force for the site.

### Cable Sizing and Length Calculations

#### Conductor Ampacity and Derating

The allowable current of a conductor depends on its insulation temperature rating, ambient temperature, installation method, and the number of loaded conductors grouped together. A common form is:

$$I_{allowed} = I_{base} \cdot k_T \cdot k_N$$

where $I_{base}$ is the base ampacity from the applicable code table, $k_T$ is the ambient temperature correction factor, and $k_N$ is the grouping (adjustment) factor for the number of current-carrying conductors.

**Example**

An illustrative base ampacity is 20 A, with $k_T = 0.91$ and $k_N = 0.70$ (a typical order of magnitude for a bundle of 7 to 9 loaded conductors):

$$I_{allowed} = 20 \cdot 0.91 \cdot 0.70 = 12.74\ \text{A}$$

**Output**

The conductor may carry about 12.7 A in this installation, not 20 A. [Inference] The correction factors above are illustrative. Use the tables of the governing code and edition (for example NFPA 70 or IEC 60364-5-52 and IEC 60204-1), which differ in values and in how they treat control conductors.

#### Voltage Drop

Copper resistivity at 20 °C is approximately $\rho_{20} = 0.0172\ \Omega\cdot\text{mm}^2/\text{m}$. It rises with temperature:

$$\rho_T = \rho_{20}\left[1 + 0.00393\,(T - 20)\right]$$

For a **DC or single-phase two-wire circuit**, current flows out and back, so the loop length is $2L$:

$$V_d = I \cdot R_{loop} = I \cdot \frac{2\,\rho\,L}{A}$$

For a **balanced three-phase circuit**, using the resistive approximation (reactance and power factor neglected):

$$V_d = \sqrt{3} \cdot I \cdot \frac{\rho\,L}{A}$$

The percentage drop is:

$$V_{d\%} = \frac{V_d}{V_{nom}} \cdot 100$$

where $L$ is the one-way cable length in meters, $A$ is the conductor cross-section in mm², and $I$ is the load current.

**Example 1: 24 VDC solenoid valve**

A valve coil draws $I = 0.5\ \text{A}$ at 24 V over $L = 80\ \text{m}$ of 1.5 mm² copper at 20 °C:

$$R_{loop} = \frac{2 \cdot 0.0172 \cdot 80}{1.5} = 1.835\ \Omega$$



$$V_d = 0.5 \cdot 1.835 = 0.917\ \text{V} \quad\Rightarrow\quad V_{d\%} = \frac{0.917}{24} \cdot 100 = 3.82\%$$

**Output**

The drop is 0.92 V, or 3.82% of the supply. Whether that is acceptable depends on the valve's minimum pull-in voltage and the supply tolerance. Many designers set a stricter limit for 24 V circuits than for mains circuits, because the same absolute drop is a larger fraction of the supply.

**Example 2: three-phase motor feeder**

A 400 V motor draws $I = 14\ \text{A}$ over $L = 40\ \text{m}$ of 4 mm² copper:

$$V_d = \sqrt{3} \cdot 14 \cdot \frac{0.0172 \cdot 40}{4} = 1.732 \cdot 14 \cdot 0.172 \approx 4.17\ \text{V}$$



$$V_{d\%} = \frac{4.17}{400} \cdot 100 \approx 1.04\%$$

**Output**

The drop is about 4.2 V, or roughly 1.0%. Starting current, which is much larger, produces a larger transient drop that can affect contactor drop-out and drive behavior.

#### 4-20 mA Loop Compliance

For a loop-powered transmitter, the total loop resistance must stay below the value at which the transmitter still receives its minimum operating voltage at the highest loop current:

$$R_{loop,max} = \frac{V_{supply} - V_{min,device}}{I_{max}}$$

**Example**

Take a 24 V supply, a transmitter requiring at least $V_{min,device} = 10.5\ \text{V}$, and a maximum loop current $I_{max} = 22\ \text{mA}$ (to allow for a 21 to 22 mA alarm current):

$$R_{loop,max} = \frac{24 - 10.5}{0.022} \approx 614\ \Omega$$

The loop contains a 250 Ω input resistor and 120 m of 0.75 mm² cable (round trip 240 m):

$$R_{cable} = \frac{0.0172 \cdot 240}{0.75} = 5.50\ \Omega, \qquad R_{total} = 250 + 5.50 \approx 255.5\ \Omega$$

**Output**

The loop uses about 256 Ω of the 614 Ω available, so cable resistance is not a limitation. [Inference] The minimum transmitter voltage and the input resistance differ by product, so take them from the datasheets of the specific devices.

#### Cable Length and Ordering

Routed length is not the same as drawn length. The order length should add termination allowance and waste:

$$L_{order} = \left(L_{route} + n_{ends} \cdot L_{loop}\right)\cdot(1 + w)$$

where $L_{loop}$ is the service loop at each end and $w$ is the waste allowance.

**Example**

With $L_{route} = 120\ \text{m}$, $n_{ends} = 2$, $L_{loop} = 1.5\ \text{m}$, and $w = 0.05$:

$$L_{order} = (120 + 3)\cdot 1.05 = 129.15\ \text{m}$$

**Output**

Order a 130 m cut length (or the next standard drum size). Cable that is cut to length cannot be reused for a longer run, so the schedule should record both the routed length and the ordered length.

### Signal-Specific Wiring Guidance

The wiring diagram for each signal type must show the connection topology that the device and PLC module require. Module wiring varies by manufacturer, so the datasheet is the authority.

| Signal | Connection Practice | Cable and Shield Notes |
| --- | --- | --- |
| **Discrete input, 3-wire sensor** | A PNP (sourcing output) sensor suits a sinking input module, and an NPN (sinking output) sensor suits a sourcing input module. Show the 24 V, 0 V, and signal terminals. | Unshielded multicore cable is common for short runs; naming of "sinking" and "sourcing" varies, so state the electrical behavior on the drawing |
| **Discrete input, dry contact** | Wetting voltage from the module or an external supply, shown explicitly | Use paired cores where noise is a concern |
| **Discrete output to coil or valve** | Show the output type (relay, transistor, triac), supply source, and suppression (diode, RC network, or varistor) | Show the fuse or protection for each group |
| **Analog 4-20 mA, 2-wire** | Loop power from the input module or a separate supply, as the module type requires | Twisted pair with shield; one shield ground point |
| **Analog 4-20 mA, 4-wire** | Separate power and signal conductors | Power and signal may share a multicore cable but twisted pairs separate them |
| **Analog 0-10 V** | Signal and reference conductors shown, with common treatment | Shield grounded at one end; more noise-sensitive than current loops |
| **RTD (2, 3, or 4-wire)** | Three-wire cancels lead resistance in typical configurations; four-wire is for the highest accuracy | All lead conductors identical in size and length; shielded |
| **Thermocouple** | Extension cable of matching type, with polarity respected | Color codes differ between ANSI and IEC systems (for example, in the ANSI code the red lead is negative), so state the code on the drawing |
| **Industrial Ethernet** | Point-to-point patch topology, with port numbers and connector types shown | Channel length is generally limited to 100 m for twisted-pair copper (up to 90 m of permanent link plus patch cords) |
| **Serial / fieldbus** | Show termination resistors, shield treatment, and node addresses | Use cable with the impedance and capacitance the protocol specifies |
| **VFD motor output** | Show phase conductors, PE conductors, and the 360-degree shield termination at both ends | Symmetrical shielded cable; keep separate from signal cables |
| **Safety circuits** | Show redundant channels with distinct conductors and the safety relay terminals | Avoid sharing cores between channels in a way that allows a single fault to defeat both [Inference]. The exact requirement follows the risk assessment and the applicable safety standard |

### Wiring Path Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img" aria-label="Wiring path of a two-wire pressure transmitter through cable W103 to terminal strip TB1 and PLC analog input AI1, with the cable shield terminated only at the panel end">
<rect x="0" y="0" width="780" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Field Instrument Wiring Path: Device to PLC Input (svg_diagram)</text>
<rect x="20" y="110" width="140" height="130" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="90" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">PT-101</text>
<text x="90" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Pressure transmitter</text>
<text x="90" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">4-20 mA, 2-wire</text>
<text x="90" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Shield cut back, insulated</text>
<circle cx="160" cy="140" r="5" fill="#222222" />
<text x="148" y="136" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">+</text>
<circle cx="160" cy="190" r="5" fill="#222222" />
<text x="148" y="186" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#222222">-</text>
<rect x="190" y="112" width="120" height="146" rx="10" ry="10" fill="none" stroke="#b36b00" stroke-width="2" stroke-dasharray="6,4" />
<text x="250" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#b36b00">Cable W103</text>
<text x="250" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b36b00">1 pair x 0.75 mm2, overall shield</text>
<text x="250" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#b36b00">120 m, route T-04</text>
<line x1="165" y1="140" x2="340" y2="140" stroke="#1a4fa0" stroke-width="3" />
<line x1="165" y1="190" x2="340" y2="190" stroke="#222222" stroke-width="3" />
<line x1="165" y1="240" x2="340" y2="240" stroke="#777777" stroke-width="2" stroke-dasharray="5,3" />
<text x="215" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a4fa0">core 1</text>
<text x="215" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">core 2</text>
<text x="215" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">shield drain</text>
<rect x="320" y="50" width="445" height="250" fill="#f4f8fd" stroke="#1a4fa0" stroke-width="3" />
<text x="542" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a4fa0">Control panel CP-101</text>
<rect x="340" y="122" width="60" height="36" fill="#fff8e1" stroke="#b36b00" stroke-width="2" />
<text x="370" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">TB1:21</text>
<rect x="340" y="172" width="60" height="36" fill="#fff8e1" stroke="#b36b00" stroke-width="2" />
<text x="370" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">TB1:22</text>
<rect x="340" y="222" width="60" height="36" fill="#fff8e1" stroke="#b36b00" stroke-width="2" />
<text x="370" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">TB1:23</text>
<line x1="400" y1="140" x2="540" y2="140" stroke="#1a4fa0" stroke-width="3" />
<line x1="400" y1="190" x2="540" y2="190" stroke="#222222" stroke-width="3" />
<line x1="400" y1="240" x2="540" y2="240" stroke="#777777" stroke-width="2" stroke-dasharray="5,3" />
<text x="470" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a4fa0">wire 103A</text>
<text x="470" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">wire 103B</text>
<text x="470" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">wire 103S</text>
<rect x="540" y="115" width="200" height="105" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="2" />
<text x="640" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">AI1 analog input</text>
<text x="640" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">4-20 mA, loop powered</text>
<text x="548" y="145" font-family="Arial, sans-serif" font-size="11" fill="#222222">CH0+</text>
<text x="548" y="195" font-family="Arial, sans-serif" font-size="11" fill="#222222">CH0-</text>
<rect x="540" y="222" width="200" height="36" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<text x="640" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">PE shield bar (grounded)</text>
<text x="390" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Wire numbers 103A / 103B appear on both ends of each conductor; cable tag W103 appears on the cable tag.</text>
<text x="390" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Shield is grounded at the panel end only. Module terminal names vary by manufacturer; confirm with the datasheet.</text>
</svg>

### Shielding, Grounding, and Segregation

#### Shield Termination

- **Low-frequency analog signals** (4-20 mA, RTD, thermocouple, 0-10 V) are normally shielded with the shield grounded at **one end only**, usually the panel end. Grounding both ends of a long run can create a ground loop that injects current through the shield. [Inference] Some installations ground both ends or use a capacitive connection at the remote end when high-frequency interference dominates, so follow the instrument and PLC manufacturer's recommendations.
- **VFD motor cables, high-frequency interference paths, and Ethernet or fieldbus cables** normally call for a **360-degree shield termination** (a clamp or EMC gland around the full circumference) at both ends, because the purpose is to return high-frequency common-mode currents to the source.
- Avoid terminating a shield through a long "pigtail" drain wire for high-frequency applications, since the pigtail inductance reduces effectiveness.
- Document the shield treatment for every shielded cable in the cable schedule, and show it on the wiring diagram as a distinct conductor with its own terminal or clamp.

#### Segregation

Cables are grouped into classes, and the classes are routed apart to limit coupling.

| Class | Examples | Routing Guidance |
| --- | --- | --- |
| **Power** | Mains feeders, motor leads, VFD output | Separate tray or compartment, or a separating barrier |
| **Control, AC** | Contactor coils, relay outputs at line voltage | May share a tray with other control wiring when permitted |
| **Control, DC / discrete** | 24 VDC discrete I/O | Keep away from power cables |
| **Analog and instrument** | 4-20 mA, RTD, thermocouple | Keep farthest from power; cross power cables at right angles |
| **Communication** | Ethernet, fieldbus | Separate from power; observe protocol-specific rules |
| **Safety** | E-stop and interlock circuits | Identify clearly; route according to the risk assessment |

[Inference] Typical guidance specifies parallel-run separation distances between power and signal cables on the order of 150 to 300 mm in open trays, or a metal divider, but the distances depend on voltage, current, shielding, and the cable and PLC manufacturers' installation guides.

Additional routing considerations:

- Cross unlike classes at 90 degrees where they must cross.
- Maintain the minimum bend radius of each cable (a multiple of its outer diameter, specified by the manufacturer, and larger for flexing applications).
- Respect tray fill limits and cable support spacing.
- Use bottom entry and drip loops where moisture is possible, and sealed glands that maintain the enclosure's ingress rating.

### Wire Lists and Terminal Schedules

#### Wire List (From-To)

A wire list is a table of every wire inside a panel. It is the primary document used by wiring technicians and by automated wire-cutting and marking machines.

| Wire No. | From | To | Size | Color | Length (mm) |
| --- | --- | --- | --- | --- | --- |
| 101 | PS1:+24V | F4:1 | 1.5 mm² | Blue | 350 |
| 102 | F4:2 | TB2:1 | 1.5 mm² | Blue | 420 |
| 103A | TB1:21 | AI1:CH0+ | 0.75 mm² | Blue | 520 |
| 103B | TB1:22 | AI1:CH0- | 0.75 mm² | Blue | 520 |
| 103S | TB1:23 | PE shield bar | 0.75 mm² | Green-yellow | 480 |
| 211 | TB1:11 | DO1:CH2 | 1.0 mm² | Blue | 610 |

**Key Points**

- Wire length from ECAD is a calculation based on layout; add allowance for routing and termination before cutting.
- A wire list can be sorted by wire number (for checkout), by from-device (for building), or by size and color (for cutting).
- Each row should be unambiguous when read alone, using `TAG:TERMINAL` notation.

#### Terminal Schedule

A terminal schedule maps incoming cables to outgoing wires at each terminal strip.

| Terminal | Field Cable / Core | Panel Wire | Internal Destination | Signal |
| --- | --- | --- | --- | --- |
| TB1:11 | W102 / 1 | 211 | DO1:CH2 | YV-101 coil + |
| TB1:12 | W102 / 2 | 212 | 0 V bus | YV-101 coil - |
| TB1:21 | W103 / 1 | 103A | AI1:CH0+ | PT-101 + |
| TB1:22 | W103 / 2 | 103B | AI1:CH0- | PT-101 - |
| TB1:23 | W103 / shield | 103S | PE shield bar | Shield drain |

Practices for terminal strips: group terminals by cable and signal class, leave spare terminals (a common planning allowance is 10 to 20%, often set by customer specification), mark end stops and jumpers, and place ground and shield terminals so they are identifiable. Do not land more conductors on a terminal point than the manufacturer permits.

### Loop Diagrams

An **instrument loop diagram** presents one complete loop on a single sheet, usually arranged left to right: field device, field junction box, marshalling cabinet, I/O module, and any controller or display elements. It carries:

- The loop number and the tags of all devices in the loop.
- Cable tags, core or pair identifiers, and terminal numbers at each junction.
- The power source and its protection.
- Shield and ground connections.
- The area classification and any associated hazardous-area devices such as barriers or isolators, where applicable.
- Calibration range and PLC channel address.

Loop diagrams are widely used for commissioning, because the technician can verify the entire loop on one document and record test results. Content conventions often follow ISA instrumentation practice. [Inference] The exact format follows the customer's or company's loop-sheet template.

### Generation Workflow

```mermaid
flowchart TD
    A["Inputs: I/O list, equipment list, layout, schematics"] --> B["Assign device tags, terminal numbers, wire numbers"]
    B --> C["Select cable types per signal class and environment"]
    C --> D["Create cable schedule entries: endpoints, spec, route"]
    D --> E["Calculate lengths, voltage drop, ampacity, loop compliance"]
    E --> F{"All cables within limits?"}
    F -- "No" --> G["Upsize conductor, shorten route, or change cable type"]
    G --> D
    F -- "Yes" --> H["Generate wiring diagrams, terminal schedules, wire lists"]
    H --> I["Cross-check tags and numbers across all documents"]
    I --> J{"Consistency check passed?"}
    J -- "No" --> K["Correct ECAD data and regenerate"]
    K --> H
    J -- "Yes" --> L["Issue for construction with revision stamp"]
    L --> M["Fabricate panel and install cables"]
    M --> N["Checkout: continuity, polarity, insulation, shield tests"]
    N --> O["Mark up deviations and update to as-built"]
    O --> P["Issue as-built cable schedule and wiring diagrams"]
```

### Automating Cable Schedule Checks

Most ECAD packages generate cable schedules and wire lists from the project database. Whatever the source, an independent script can validate calculations before release. The following example reads a simple cable data file, computes the DC voltage drop and ordering length, and flags cables that exceed a limit. [Inference] Column names, the resistivity value, and the limit are illustrative. A production check should apply temperature correction and the limits of the governing specification.

**Example**

```python
import csv
import sys

RHO = 0.0172        # ohm*mm2/m, copper at 20 degC (no temperature correction)
LIMIT_PCT = 5.0     # maximum allowed voltage drop, percent
LOOP_M = 1.0        # service loop at each cable end, meters
WASTE = 0.05        # cut and waste allowance


def analyse(row):
    v = float(row["supply_v"])
    i = float(row["current_a"])
    length = float(row["length_m"])
    area = float(row["csa_mm2"])
    r_loop = 2 * RHO * length / area      # out-and-back resistance
    vd = i * r_loop
    pct = 100 * vd / v
    order = (length + 2 * LOOP_M) * (1 + WASTE)
    return vd, pct, order


def main(path):
    total = 0.0
    print(f"{'Tag':<6}{'Service':<14}{'Vd (V)':>8}{'Vd (%)':>8}{'Order (m)':>11}  Status")
    with open(path, newline="") as f:
        for row in csv.DictReader(f):
            vd, pct, order = analyse(row)
            total += order
            status = "PASS" if pct <= LIMIT_PCT else "FAIL"
            print(f"{row['tag']:<6}{row['service']:<14}{vd:>8.2f}{pct:>8.2f}{order:>11.1f}  {status}")
    print(f"Total order length: {total:.1f} m")


if __name__ == "__main__":
    main(sys.argv[1])
```

Sample input `cables.csv`:

```plaintext
tag,service,supply_v,current_a,length_m,csa_mm2
W101,Valve coil,24,0.5,80,1.5
W102,Beacon,24,0.25,120,0.75
W103,Pressure Tx,24,0.02,200,0.75
W104,Fan motor,24,4.0,30,2.5
```

**Output**

```plaintext
Tag   Service         Vd (V)  Vd (%)  Order (m)  Status
W101  Valve coil        0.92    3.82       86.1  PASS
W102  Beacon            1.38    5.73      128.1  FAIL
W103  Pressure Tx       0.18    0.76      212.1  PASS
W104  Fan motor         1.65    6.88       33.6  FAIL
Total order length: 459.9 m
```

W102 and W104 exceed the 5% limit. Typical corrections are a larger conductor, a shorter route, a higher supply voltage for the load, or moving the load's supply closer to it. The script is a screening aid, and design decisions still rest on the load's minimum operating voltage and the applicable code.

### Testing and Verification

Cable and wiring documents are the reference for checkout. Typical checks before energizing:

| Test | Purpose | Notes |
| --- | --- | --- |
| **Visual and labeling check** | Confirm cable tags, wire numbers, ferrules, and terminal markings match the documents | Perform against the issued revision |
| **Point-to-point continuity** | Confirm every wire connects the two points on the wire list and no others | Often done with a ring-out or an automated tester |
| **Polarity and phase check** | Confirm DC polarity and phase sequence | Prevents reversed signals and motor rotation faults |
| **Insulation resistance test** | Detect damaged insulation or moisture | A common test voltage for 400 V class circuits is 500 V DC, with a minimum resistance of about 1 MΩ; disconnect or protect electronics first. [Inference] Confirm the procedure and limits against the standard and device manuals |
| **Shield continuity and isolation** | Confirm the shield is continuous and grounded at the intended point only | Verify no accidental second ground |
| **Protective earth continuity** | Confirm the bonding path | Required by machine and panel standards |
| **Loop and signal checks** | Inject or simulate a signal at the field end and verify the PLC value | Record in the loop sheet |
| **Network cable certification** | Verify Ethernet cable performance (wire map, length, attenuation) | Use a certified tester for copper and fiber |

Deviations are recorded on a red-lined copy and incorporated into the **as-built** revision. Each cable on the schedule should be signed off as tested.

### Revision Control and As-Built Documentation

- Place a revision letter, date, author, and description on every sheet and schedule.
- Keep a change log that links each revision to its cause, such as an engineering change, a field substitution, or a correction.
- Issue the cable schedule and wiring diagrams as a matched set, so their revisions agree.
- After installation and testing, update all documents to the as-built state, including any changed cable lengths, re-numbered wires, substituted cable types, and added spare conductors.
- Retain native ECAD files and exported PDFs together, and keep an electronic copy accessible to maintenance staff.

### Review Checklist

- Every device, terminal strip, and cable on the drawings appears in the cable schedule or wire list, and the reverse holds.
- Every tag, wire number, terminal number, and cable tag is unique and consistent across documents.
- Each cable has a defined type, core count, size, shield, voltage rating, and approvals suitable for the environment.
- Voltage drop, ampacity with derating, and loop compliance have been checked for the longest and most heavily loaded circuits.
- Shield termination method and location are stated for each shielded cable.
- Segregation classes are assigned, and routes keep power, signal, communication, and safety cables apart.
- Spare cores, spare terminals, and spare I/O are intentional and documented.
- Color codes and wire sizes comply with the governing standard and project specification.
- Cable lengths include service loops and waste, and ordered lengths are recorded.
- Hazardous-area cables, glands, and barriers are marked and documented where applicable.
- Revision, date, and approvals are present, and the issued set is consistent.

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Reusing one wire number for different nets | Miswiring and confusing checkout | Assign a new number whenever the potential changes |
| Cable tag and core numbering not shown on the wiring diagram | Installers cannot match field cables to terminals | Show cable tag and core identifiers at every termination |
| Using drawn length as cable length | Short cables, expensive rework | Use routed length with loops and waste |
| Ignoring voltage drop on 24 V circuits | Valves fail to pull in, sensors misbehave | Calculate drop for the longest runs and upsize |
| Grounding analog shields at both ends without analysis | Ground loops and noisy signals | Specify and document one-point grounding for low-frequency signals |
| Running power and analog cables in the same tray without separation | Induced noise in measurements | Apply segregation classes and barriers |
| Not stating thermocouple color code or polarity standard | Reversed readings | Specify the code (ANSI or IEC) on the drawing |
| Omitting spare conductors and terminals | No capacity for changes, costly rework | Include spares as a deliberate design decision |
| Letting the wire list, schematic, and cable schedule diverge | Errors during build and maintenance | Generate from one database and run consistency checks |
| Leaving the documents at design state after field changes | Troubleshooting with wrong information | Update to as-built after commissioning |
| Choosing cable jacket without checking the environment | Premature failure from oil, UV, or chemicals | Record environmental requirements in the schedule |
| Sharing cores between safety channels without review | A single fault can defeat both channels | Separate redundant channels per the risk assessment |

**Key Points**

- A wiring diagram shows physical connections, and a cable schedule registers every cable with its type, endpoints, length, and route. Both depend on a unified tagging scheme.
- Device tags, wire numbers, terminal numbers, and cable tags together make a signal traceable end to end.
- Different diagram styles (point-to-point, baseline, tabular, terminal-strip, interconnection, loop) serve different audiences, and many ECAD systems generate them from one database.
- Cable selection depends on the signal class, voltage, environment, flexibility, and shielding requirements.
- Voltage drop, ampacity derating, loop compliance, and ordering length should be calculated and recorded for the cables that need them.
- Shield termination and segregation are design decisions that must appear in the documents, not left to installers.
- Wire lists and terminal schedules support fabrication and checkout, and as-built revisions keep the documentation true to the installation.
- Standards, codes, and customer specifications determine color codes, minimum sizes, and test limits, and they vary by region and edition.

**Conclusion**

Cable schedules and wiring diagrams are the documents that make a PLC design physically buildable and maintainable. When tags, wire numbers, terminal designations, and cable identities are assigned systematically and generated from a single database, the schedules, diagrams, wire lists, and labels stay consistent with one another. Calculated checks for voltage drop, ampacity, and loop compliance prevent field surprises, explicit shield and segregation rules protect signal quality, and a disciplined checkout against the issued revision, followed by as-built updates, keeps the records trustworthy for the life of the system. Requirements differ by standard, jurisdiction, and manufacturer, so always confirm details against the governing code, the customer specification, and the product datasheets.

**Related Topics**

- Electrical schematic conventions and symbol standards (IEC 60617, IEEE 315)
- Device tagging, reference designations, and wire numbering schemes (IEC 81346)
- Panel layout and back panel design
- Terminal block selection, ferrules, and termination practices
- Grounding, bonding, and EMC practices for PLC panels
- Cable tray, conduit, and raceway design and fill calculations
- Instrument loop diagram standards and commissioning records
- Industrial Ethernet and fieldbus cabling and certification
- VFD installation, motor cable selection, and EMC filtering
- Hazardous-area wiring, barriers, and intrinsically safe loops
- Factory acceptance testing and panel checkout procedures
- ECAD library management and automated documentation generation
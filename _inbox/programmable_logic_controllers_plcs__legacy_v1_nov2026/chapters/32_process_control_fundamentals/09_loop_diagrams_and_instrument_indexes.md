## Loop Diagrams and Instrument Indexes


### Overview

An **instrument index** (also called an instrument list or instrument schedule) is a structured register of every instrument, control valve, and field device in a facility. A **loop diagram** (ISA-5.4 refers to it as an *instrument loop diagram*) is a drawing for a single measurement or control loop. It shows every device, terminal, wire, cable, junction box, power source, and I/O channel between the field sensor or final element and the PLC. The instrument index states what exists. The loop diagram states how each item is connected.

Together they link process design (the P&ID) to the control system (PLC I/O and program). Technicians use them to commission, troubleshoot, and maintain loops. Engineers use them to build PLC tag databases, size I/O hardware, and manage changes.

**Key Points**

- The instrument index is a *register*: one row per tag, many attributes per row.
- A loop diagram is a *connectivity drawing*: one drawing per loop, showing physical wiring from field to PLC.
- Both rely on a consistent tag-numbering scheme, usually based on ISA-5.1.
- Both must stay synchronized with the P&ID, instrument datasheets, I/O list, and PLC program.
- They are living documents: issued for construction, redlined during commissioning, and reissued as-built.

---

### Position in the Documentation Set

Control-system documents form a chain. Each feeds the next, so an upstream error propagates downstream.

```mermaid
flowchart TD
    PFD["Process Flow Diagram"] --> PID["P&ID"]
    PID --> IDX["Instrument Index"]
    IDX --> DS["Instrument Datasheets"]
    IDX --> IO["I/O List"]
    DS --> LOOP["Loop Diagrams"]
    IO --> LOOP
    LOOP --> SCHED["Cable, Junction Box, and Termination Schedules"]
    LOOP --> PLC["PLC Tag Database and Program"]
    LOOP --> CHECK["Loop Check Records"]
    PLC --> CHECK
    CHECK --> ASBUILT["As-Built Documentation"]
```

| Document | Question it answers | Granularity |
| --- | --- | --- |
| P&ID | Which instruments are on which line or vessel, and how are they functionally related? | Per process area or sheet |
| Instrument index | Which instruments exist, and what are their key attributes? | One row per tag |
| Instrument datasheet | What are this device's detailed specifications? | One sheet per device or type |
| I/O list | Which signal goes to which PLC channel? | One row per signal |
| Loop diagram | How is this loop wired end to end? | One drawing per loop |
| Termination schedule | Which wire lands on which terminal? | Per cabinet or junction box |
| Cable schedule | What are each cable's type, length, and route? | One row per cable |
| Hook-up drawing | How is the device physically installed on the process? | Per device type |
| Cause and effect matrix | Which inputs trigger which outputs? | Per system |

---

### Tag Identification Refresher (ISA-5.1)

ISA-5.1 (*Instrumentation Symbols and Identification*) defines how instruments are identified. A tag consists of:

1. **Identification letters:** the first letter gives the *measured or initiating variable*. Succeeding letters give the *readout or passive function, output function,* or *modifier*.
2. **Loop number:** a number shared by all instruments in the same loop, often prefixed with an area or unit code.
3. **Optional suffix:** a letter distinguishing multiple devices in the same loop (for example, `PT-101A` and `PT-101B`).

Example: `FIC-102` is Flow (F), Indicating (I), Controller (C), loop 102.

| First letter | Measured variable | Succeeding letter | Function |
| --- | --- | --- | --- |
| A | Analysis | A | Alarm |
| F | Flow | C | Controller |
| H | Hand (manual) | E | Primary element |
| L | Level | I | Indicate |
| P | Pressure | S | Switch |
| S | Speed or frequency | T | Transmitter |
| T | Temperature | V | Valve, damper, louver |
| W | Weight or force | Y | Relay, compute, convert |
| Z | Position or dimension | Z | Driver, actuator, unclassified final element |

| Tag | Meaning |
| --- | --- |
| `PT-101` | Pressure transmitter, loop 101 |
| `FV-102` | Flow control valve, loop 102 |
| `LSH-103` | Level switch, high |
| `ZSC-104` | Position switch, closed (valve limit switch) |
| `XV-104` | Unclassified (X) valve, commonly used for on/off valves |
| `TE-105` | Temperature element (RTD or thermocouple sensor) |

> Usage of "user's choice" letters and modifiers varies between companies and ISA-5.1 editions. Project documentation should state its tagging convention explicitly.

---

### Instrument Index

#### Purpose

The instrument index is the *single source of truth* for the existence and identity of every instrument. It supports:

- Procurement: what must be purchased, in what quantity, to what specification
- Engineering: I/O counting, cabinet sizing, loop drawing generation
- Construction: what must be installed and where
- Commissioning: a checklist of what must be tested
- Operations and maintenance: asset registers, calibration schedules, spare-parts planning

#### Typical Columns

| Column | Content |
| --- | --- |
| Tag number | Unique ISA-5.1 tag |
| Service description | Plain-language function, e.g., "Feed pump discharge pressure" |
| P&ID reference | Drawing number and revision |
| Instrument type | Transmitter, switch, control valve, analyzer, etc. |
| Manufacturer and model | Selected vendor and model |
| Calibrated range | e.g., 0–10 bar g |
| Signal type | 4–20 mA, 4–20 mA with HART, 24 VDC discrete, RTD, fieldbus |
| Location | Field, local panel, control room |
| PLC I/O address | Rack, slot, and channel, or symbolic address |
| Loop drawing number | Cross-reference to the loop diagram |
| Datasheet number | Cross-reference to the specification sheet |
| Junction box and cable | JB tag and cable number |
| Hazardous area classification | e.g., Class I Div 1, or Zone 1 Group IIB T4 |
| Power supply | 24 VDC loop-powered, 120 VAC, etc. |
| Status and revision | Planned, ordered, installed, commissioned, deleted |

**Example**

| Tag | Service | P&ID | Type / Signal | Location | PLC Address | Loop Drawing | Datasheet |
| --- | --- | --- | --- | --- | --- | --- | --- |
| PT-101 | Feed pump discharge pressure | PID-001 | Pressure transmitter, 4–20 mA HART | Field | R0-S3-C0 | LD-PT-101 | DS-PT-101 |
| FT-102 | Feed flow | PID-001 | DP flow transmitter, 4–20 mA HART | Field | R0-S3-C1 | LD-FT-102 | DS-FT-102 |
| FV-102 | Feed flow control valve | PID-001 | Control valve with positioner, 4–20 mA | Field | R0-S4-C0 | LD-FV-102 | DS-FV-102 |
| LSH-103 | Tank T-103 high level switch | PID-002 | Level switch, 24 VDC discrete (NC) | Field | R0-S5-C2 | LD-LSH-103 | DS-LSH-103 |
| XV-104 | Tank T-103 outlet isolation valve solenoid | PID-002 | Solenoid valve, 24 VDC discrete output | Field | R0-S6-C1 | LD-XV-104 | DS-XV-104 |
| ZSC-104 | XV-104 closed limit switch | PID-002 | Proximity switch, 24 VDC discrete (NO) | Field | R0-S5-C3 | LD-XV-104 | DS-ZS-104 |

`XV-104` and `ZSC-104` share one loop drawing because they form one valve-control loop (one output, one feedback).

#### Rules for a Good Instrument Index

- **One row per tag.** Never reuse a tag. Mark deleted instruments as "deleted."
- **Tags must match the P&ID.** Any mismatch is a design error to resolve before issue.
- **Every PLC-connected field instrument must have an I/O address,** and the index and I/O list must agree.
- **Use controlled vocabularies** (drop-down lists) for signal type, location, and area classification.
- **Track revision and status.** An index without status becomes unusable during construction.
- **Keep it under revision control,** in a database or spreadsheet. Large projects often use dedicated instrumentation engineering software.

---

### Loop Diagrams

#### Definition and Purpose

A loop diagram documents a single measurement or control loop from the process-connected device to the control system. It shows every electrical or pneumatic element and connection. ISA-5.4 describes the content and format of instrument loop diagrams. *Verify the edition currently in force with ISA.*

Loop diagrams are used to:

- Troubleshoot a loop without physically tracing wires
- Perform loop checks and calibrations during commissioning
- Verify that wiring, power, and grounding are correct
- Provide a basis for management of change
- Record hazardous-area and intrinsic-safety details for each loop

#### Typical Content

- Loop number and title (e.g., "Loop PT-101, Feed Pump Discharge Pressure")
- P&ID reference
- All instruments in the loop, with tag, type, range, and key specifications
- Terminal numbers at each device, junction box, marshalling cabinet, and I/O card
- Wire numbers, cable numbers, and pair or conductor identifiers
- Shield connections and grounding points
- Power source, fuse or breaker identification, and voltage
- PLC I/O module, slot, channel, and address
- Hazardous area boundary and associated barriers or isolators
- Alarm and trip setpoints (or a reference to where they are documented)
- Calibrated ranges and spans
- Fail-safe action (valve failure position, input-failure behavior)
- Notes: special wiring, software scaling, square-root extraction location
- Title block, revision history, and approval signatures

#### Layout Convention

Loop diagrams are arranged in zones, usually left to right: **Field**, **Junction Box or Marshalling**, **Control Panel**, **Control System**. Dashed lines show zone boundaries. Each zone contains only the devices and terminals physically located there.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="100%" font-family="sans-serif" font-size="12">
<text x="450" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Loop PT-101 Analog Input, 2-Wire HART Transmitter (svg_diagram)</text>
<rect x="15" y="38" width="240" height="290" fill="none" stroke="currentColor" stroke-dasharray="6 4" />
<text x="135" y="56" text-anchor="middle" font-weight="bold" fill="currentColor">FIELD</text>
<rect x="275" y="38" width="190" height="290" fill="none" stroke="currentColor" stroke-dasharray="6 4" />
<text x="370" y="56" text-anchor="middle" font-weight="bold" fill="currentColor">JUNCTION BOX JB-101</text>
<rect x="485" y="38" width="400" height="290" fill="none" stroke="currentColor" stroke-dasharray="6 4" />
<text x="685" y="56" text-anchor="middle" font-weight="bold" fill="currentColor">CONTROL PANEL CP-01</text>
<rect x="30" y="100" width="190" height="140" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="125" y="122" text-anchor="middle" font-weight="bold" fill="currentColor">PT-101</text>
<text x="115" y="142" text-anchor="middle" font-size="11" fill="currentColor">Pressure transmitter</text>
<text x="115" y="160" text-anchor="middle" font-size="11" fill="currentColor">2-wire, HART</text>
<text x="115" y="178" text-anchor="middle" font-size="11" fill="currentColor">Range 0-10 bar g</text>
<text x="115" y="196" text-anchor="middle" font-size="11" fill="currentColor">Output 4-20 mA</text>
<circle cx="220" cy="150" r="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="220" cy="200" r="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="204" y="154" text-anchor="end" font-size="11" fill="currentColor">+</text>
<text x="204" y="204" text-anchor="end" font-size="11" fill="currentColor">-</text>
<line x1="225" y1="150" x2="305" y2="150" stroke="currentColor" stroke-width="1.5" />
<line x1="225" y1="200" x2="305" y2="200" stroke="currentColor" stroke-width="1.5" />
<text x="265" y="142" text-anchor="middle" font-size="11" fill="currentColor">101-1</text>
<text x="265" y="192" text-anchor="middle" font-size="11" fill="currentColor">101-2</text>
<text x="135" y="266" text-anchor="middle" font-size="11" fill="currentColor">Cable C-101 (1P shielded, 1.0 mm²)</text>
<text x="135" y="286" text-anchor="middle" font-size="11" fill="currentColor">Shield insulated at field end</text>
<text x="135" y="302" text-anchor="middle" font-size="11" fill="currentColor">(not grounded)</text>
<rect x="295" y="110" width="150" height="160" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="370" y="127" text-anchor="middle" font-size="11" font-weight="bold" fill="currentColor">TB1</text>
<circle cx="310" cy="150" r="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="310" cy="200" r="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="310" cy="245" r="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="430" cy="150" r="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="430" cy="200" r="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="430" cy="245" r="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<line x1="315" y1="150" x2="425" y2="150" stroke="currentColor" />
<line x1="315" y1="200" x2="425" y2="200" stroke="currentColor" />
<line x1="315" y1="245" x2="425" y2="245" stroke="currentColor" />
<text x="370" y="144" text-anchor="middle" font-size="11" fill="currentColor">1</text>
<text x="370" y="194" text-anchor="middle" font-size="11" fill="currentColor">2</text>
<text x="370" y="239" text-anchor="middle" font-size="11" fill="currentColor">SH</text>
<text x="370" y="298" text-anchor="middle" font-size="11" fill="currentColor">Home-run: MC-01, pair 5</text>
<text x="370" y="314" text-anchor="middle" font-size="11" fill="currentColor">(individually shielded)</text>
<line x1="435" y1="150" x2="555" y2="150" stroke="currentColor" stroke-width="1.5" />
<line x1="435" y1="200" x2="555" y2="200" stroke="currentColor" stroke-width="1.5" />
<line x1="435" y1="245" x2="555" y2="245" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" />
<text x="495" y="142" text-anchor="middle" font-size="11" fill="currentColor">101-1</text>
<text x="495" y="192" text-anchor="middle" font-size="11" fill="currentColor">101-2</text>
<text x="495" y="238" text-anchor="middle" font-size="11" fill="currentColor">SH</text>
<rect x="540" y="110" width="70" height="160" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="575" y="127" text-anchor="middle" font-size="11" font-weight="bold" fill="currentColor">TB-A</text>
<circle cx="555" cy="150" r="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="555" cy="200" r="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="555" cy="245" r="5" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="585" y="144" text-anchor="middle" font-size="11" fill="currentColor">11</text>
<text x="585" y="194" text-anchor="middle" font-size="11" fill="currentColor">12</text>
<text x="585" y="239" text-anchor="middle" font-size="11" fill="currentColor">SH</text>
<line x1="560" y1="150" x2="700" y2="150" stroke="currentColor" stroke-width="1.5" />
<line x1="560" y1="200" x2="700" y2="200" stroke="currentColor" stroke-width="1.5" />
<line x1="560" y1="245" x2="700" y2="245" stroke="currentColor" stroke-width="1.5" stroke-dasharray="4 3" />
<text x="655" y="142" text-anchor="middle" font-size="11" fill="currentColor">101-1</text>
<text x="655" y="192" text-anchor="middle" font-size="11" fill="currentColor">101-2</text>
<rect x="700" y="100" width="180" height="120" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="715" y="118" font-size="12" font-weight="bold" fill="currentColor">PLC AI Module</text>
<text x="715" y="134" font-size="11" fill="currentColor">Rack 0, Slot 3, Ch 0</text>
<text x="715" y="154" font-size="11" fill="currentColor">CH0+ (24 V loop supply)</text>
<text x="715" y="180" font-size="11" fill="currentColor">Address: %IW256</text>
<text x="715" y="204" font-size="11" fill="currentColor">CH0- (return)</text>
<rect x="700" y="236" width="180" height="40" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="790" y="253" text-anchor="middle" font-size="11" fill="currentColor">Shield bar SB-1 to PE</text>
<text x="790" y="268" text-anchor="middle" font-size="11" fill="currentColor">(single-point shield ground)</text>
<text x="450" y="348" text-anchor="middle" font-size="11" fill="currentColor">Signal: 4-20 mA = 0-10 bar g | Failure signaling: below 3.6 mA or above 21 mA (NAMUR NE43)</text>
</svg>

**Terminal Schedule for Loop PT-101**

| From device | Terminal | Wire | Cable / pair | To device | Terminal |
| --- | --- | --- | --- | --- | --- |
| PT-101 | + | 101-1 | C-101, pair 1-A | JB-101 TB1 | 1 |
| PT-101 | − | 101-2 | C-101, pair 1-B | JB-101 TB1 | 2 |
| C-101 shield | — | SH | C-101 | (cut back and insulated) | — |
| JB-101 TB1 | 1 | 101-1 | MC-01, pair 5-A | CP-01 TB-A | 11 |
| JB-101 TB1 | 2 | 101-2 | MC-01, pair 5-B | CP-01 TB-A | 12 |
| JB-101 TB1 | SH | SH | MC-01, pair 5 shield | CP-01 TB-A | SH |
| CP-01 TB-A | 11 | 101-1 | Panel wiring | AI module Slot 3 | CH0+ |
| CP-01 TB-A | 12 | 101-2 | Panel wiring | AI module Slot 3 | CH0− |
| CP-01 TB-A | SH | SH | Panel wiring | Shield bar SB-1 | — |

---

### Standard Loop Types and What to Document

| Loop type | PLC module | Typical devices | Key items on the loop diagram |
| --- | --- | --- | --- |
| Analog input (2-wire) | AI | Loop-powered transmitters | Loop power source, polarity, HART resistor if used, range |
| Analog input (4-wire) | AI | Externally powered transmitters, analyzers | Separate power feed and fusing, signal isolation |
| Analog output | AO | Valve positioners, VFD speed references | Output range, load limit, fail position, direct or reverse action |
| Discrete input | DI | Limit switches, pressure switches, pushbuttons | Contact type (NO or NC), wetting voltage, contact state at normal process |
| Discrete output | DO | Solenoids, pilot lights, relay coils | Voltage, current, interposing relay, energized state, surge suppression |
| Temperature | RTD or TC module | Pt100, Type K thermocouple | Wire count (2, 3, 4), extension wire type, cold-junction method |
| Fieldbus segment | Communication module or coupler | FOUNDATION Fieldbus, PROFIBUS PA | Segment topology, device addresses, power conditioner, terminators |
| Safety instrumented function | Safety PLC I/O | Trip sensors, shutdown valves | Redundancy, voting, diagnostics, proof-test references |

#### Analog Output Example: Control Valve FV-102

- PLC AO Slot 4, Channel 0 → CP-01 TB-A terminals 21 and 22 → JB-102 → FV-102 positioner terminals + and −.
- The drawing notes must include: *"FV-102 air-to-open, fails closed. 4 mA = 0% open, 20 mA = 100% open (direct acting)."*
- Verify that the AO module's maximum load resistance exceeds the positioner input impedance plus cable resistance. Take the values from the datasheets.

#### Discrete Input Example: Level Switch LSH-103

- The switch is wired normally closed (NC), so it opens on high level and also on wire break or loss of power. The PLC cannot distinguish a true high level from a broken wire, which is the intended fail-safe behavior.
- The drawing records the contact state with the tank at normal level and the DI logic.

#### Discrete Output Example: Solenoid XV-104

- DO channel → interposing relay (if solenoid current exceeds the module rating) → solenoid coil.
- Notes: "De-energize to close" (spring-return, fail closed), and the location of the surge-suppression device (diode or MOV).

---

### Signal Scaling Documentation

The loop diagram records the calibrated range so that the PLC program can convert the raw signal to engineering units (EU).

For a linear 4–20 mA transmitter:

$$EU = EU_{min} + \frac{I_{mA} - 4}{16}\left(EU_{max} - EU_{min}\right)$$

For raw counts from an analog input module:

$$EU = EU_{min} + \frac{raw - raw_{min}}{raw_{max} - raw_{min}}\left(EU_{max} - EU_{min}\right)$$

The counts $raw_{min}$ and $raw_{max}$ (at 4 mA and 20 mA) depend on the module and its configuration. For example, many Siemens analog modules use 0 to 27648 as the nominal range, while Rockwell modules offer several selectable data formats. *Behavior varies by module model and configuration. Verify against the module manual.*

**Example (linear)**

PT-101 is ranged 0–10 bar g. At 12 mA:

$$EU = 0 + \frac{12 - 4}{16}(10 - 0) = 5\ \text{bar}$$

**Example (differential pressure flow)**

FT-102 is a DP transmitter ranged 0–500 m³/h at full DP. If its output is *proportional to differential pressure* (no square-root extraction in the transmitter), flow is:

$$Q = Q_{max}\sqrt{\frac{I_{mA} - 4}{16}}$$

At 8 mA: $Q = 500\sqrt{0.25} = 250\ \text{m}^3\text{/h}$. Linear scaling would give 125 m³/h, a 50% error in the reading. The loop diagram must state *where* square-root extraction is performed: in the transmitter or in the PLC.

**Key Points**

- Record the calibrated range on both the loop diagram and the instrument index.
- State whether the transmitter output is linear or DP-proportional.
- State failure-signal levels. NAMUR NE43 uses roughly 3.6 mA or below and 21 mA or above for failure indication, with a valid measuring range of about 3.8 to 20.5 mA.

---

### Loop Power Budget

A 2-wire loop-powered transmitter needs enough voltage at the maximum loop current after all series voltage drops:

$$V_{supply} \ge V_{tx,min} + I_{max} \cdot R_{loop}$$



$$R_{loop,max} = \frac{V_{supply} - V_{tx,min}}{I_{max}}$$

**Example**

- Supply voltage: 24 V
- Transmitter minimum operating voltage: 10.5 V
- Maximum loop current: about 20.8 mA

$$R_{loop,max} = \frac{24 - 10.5}{0.0208} \approx 649\ \Omega$$

Cable resistance for a 500 m run of 1.0 mm² copper (round-trip length 1000 m, resistivity about 0.0172 Ω·mm²/m):

$$R_{cable} = \frac{0.0172 \times 1000}{1.0} \approx 17.2\ \Omega$$

With a 250 Ω sensing resistance in the PLC input, total loop resistance is about 267 Ω, well below 649 Ω. HART communication generally needs a minimum loop resistance of roughly 230 Ω (device and vendor dependent), so this loop satisfies both limits. *Values are illustrative. Use actual datasheet and module specifications.*

---

### Intrinsically Safe Loops

When a loop extends into a hazardous area, the loop diagram shows the **hazardous area boundary** and the associated apparatus (Zener barrier or galvanic isolator) in the safe area.

The **entity concept** requires that the barrier's output parameters do not exceed the field device's input parameters, and that the device plus cable capacitance and inductance stay within the barrier's allowable values:

$$U_o \le U_i,\quad I_o \le I_i,\quad P_o \le P_i$$



$$C_o \ge C_i + C_{cable},\quad L_o \ge L_i + L_{cable}$$

```plaintext
HAZARDOUS AREA (Zone 1)            |  SAFE AREA
|
 PT-201 ---- C-201 ---- JB-201 --- | --- Barrier BR-201 --- CP-02 TB-B --- PLC AI Slot 2 Ch 1
 Ui = 30 V                         |     Uo = 28 V
 Ii = 100 mA                       |     Io = 93 mA
 Pi = 0.75 W                       |     Po = 0.65 W
 Ci = 5 nF, Li = 10 uH             |     Co = 83 nF, Lo = 4.2 mH
 Cable: 200 m, 100 pF/m, 1 uH/m    |
|
 Checks: 28 <= 30, 93 <= 100, 0.65 <= 0.75
         Ci + Ccable = 5 + 20 = 25 nF <= 83 nF
         Li + Lcable = 10 + 200 = 210 uH <= 4.2 mH
```

*All values are illustrative. Real projects must use certified parameters from device and barrier approvals and comply with the applicable code (such as IEC 60079 or NEC/CEC rules) and local authority requirements.*

---

### Grounding and Shielding Conventions

- **Shields are usually grounded at one end only,** typically at the control-system end, to avoid ground loops. Some EMC-driven designs use other schemes, so the project standard governs.
- The loop diagram shows exactly where each shield is terminated and where it is insulated.
- Shield continuity through junction boxes is shown with a dedicated terminal (the SH terminals in the example above).
- Intrinsically safe circuits often require a specific certified earth connection, which the loop diagram must reference.

---

### Numbering Conventions

| Item | Typical convention | Example |
| --- | --- | --- |
| Instrument tag | ISA-5.1, optional area prefix | `10-PT-101` or `PT-101` |
| Loop drawing number | Prefix + tag or loop number | `LD-PT-101` |
| Wire number | Loop number + conductor suffix | `101-1`, `101-2` |
| Cable number | Prefix + sequence | `C-101`, `MC-01` |
| Junction box | `JB` + number | `JB-101` |
| Terminal block | Strip name + terminal number | `TB-A:11` |
| I/O address | Rack-Slot-Channel or symbolic | `R0-S3-C0`, `%IW256` |

**Key Points**

- Choose one convention at the start of the project and document it.
- The same wire number must appear at both ends of a conductor.
- Wire colors vary by standard and region. Define them in the project specification instead of assuming a convention.

---

### Development Workflow

1. **Collect inputs:** approved P&IDs, process data, control narrative, and hazardous area drawings.
2. **Build the instrument index:** list every instrument from the P&IDs and assign tags consistently.
3. **Complete datasheets:** specify range, accuracy, materials, approvals, and output signal for each device.
4. **Create the I/O list:** assign each signal to a PLC module, slot, and channel, with spare capacity per project policy.
5. **Develop loop typicals:** prepare a template drawing for each loop type (AI, AO, DI, DO, RTD, and so on).
6. **Generate loop diagrams:** instantiate the typicals for every loop with tags, terminals, cables, and I/O.
7. **Cross-check:** verify consistency between the index, I/O list, datasheets, P&IDs, cable schedule, and loop drawings.
8. **Issue for construction (IFC):** release controlled copies.
9. **Redline during construction and commissioning:** record every field change.
10. **Issue as-built:** update documents to match the final installed condition.

---

### Automated Consistency Checking

Instrument indexes are often exported as CSV, which makes automated validation practical. The following Python script checks for duplicate tags, duplicate I/O channels, missing loop drawing references, and I/O type mismatches.

**Example**

Input file `instrument_index.csv`:



```
tag,service,signal,rack,slot,channel,loop_dwg
PT-101,Feed pump discharge pressure,AI,0,3,0,LD-PT-101
FT-102,Feed flow,AI,0,3,1,LD-FT-102
PT-105,Spare pressure,AI,0,3,1,LD-PT-105
FV-102,Feed flow control valve,AO,0,4,0,LD-FV-102
LSH-103,Tank high level switch,DI,0,5,2,
XV-104,Outlet isolation valve,DO,0,5,3,LD-XV-104
```

Script:

```python
import csv
import re

TAG_RE = re.compile(r"^(\d{2}-)?[A-Z]{2,5}-\d{3,4}[A-Z]?$")
MODULES = {("0", "3"): "AI", ("0", "4"): "AO", ("0", "5"): "DI", ("0", "6"): "DO"}

def validate(path):
    errors, warnings = [], []
    seen_tags, seen_io = set(), {}
    with open(path, newline="") as f:
        for row in csv.DictReader(f):
            tag = row["tag"].strip()
            if not TAG_RE.match(tag):
                warnings.append(f"WARN: tag '{tag}' does not match naming convention")
            if tag in seen_tags:
                errors.append(f"ERROR: duplicate tag {tag}")
            seen_tags.add(tag)

            if not row["loop_dwg"].strip():
                errors.append(f"ERROR: {tag} has no loop drawing reference")

            io_key = (row["rack"].strip(), row["slot"].strip(), row["channel"].strip())
            if all(io_key):
                label = f"R{io_key[0]}-S{io_key[1]}-C{io_key[2]}"
                if io_key in seen_io:
                    errors.append(
                        f"ERROR: duplicate I/O channel {label} used by {seen_io[io_key]} and {tag}"
                    )
                seen_io[io_key] = tag
                expected = MODULES.get(io_key[:2])
                if expected and expected != row["signal"].strip():
                    errors.append(
                        f"ERROR: {tag} is {row['signal']} but {label} is a {expected} module"
                    )
    return errors, warnings

if __name__ == "__main__":
    errs, warns = validate("instrument_index.csv")
    for line in errs + warns:
        print(line)
    print(f"{len(errs)} error(s), {len(warns)} warning(s)")
```

**Output**



```
ERROR: duplicate I/O channel R0-S3-C1 used by FT-102 and PT-105
ERROR: LSH-103 has no loop drawing reference
ERROR: XV-104 is DO but R0-S5-C3 is a DI module
3 error(s), 0 warning(s)
```

*Output depends entirely on the input data and the module map. The script is a starting point and does not replace engineering review.*

---

### Linking Documentation to the PLC Program

The loop diagram's engineering range and signal conversions must match the logic in the PLC. The following IEC 61131-3 Structured Text function block converts raw analog counts to engineering units and flags out-of-range failure conditions.

```st
FUNCTION_BLOCK FB_AnalogIn
VAR_INPUT
    RawValue  : INT;              // Counts from the AI channel
    RawAt4mA  : INT  := 0;        // Counts at 4 mA (module specific)
    RawAt20mA : INT  := 27648;    // Counts at 20 mA (module specific)
    EUMin     : REAL := 0.0;      // From loop diagram / instrument index
    EUMax     : REAL := 10.0;     // From loop diagram / instrument index
END_VAR
VAR_OUTPUT
    EUValue : REAL;
    mA      : REAL;
    Fault   : BOOL;
END_VAR
VAR
    span : REAL;
END_VAR

span := INT_TO_REAL(RawAt20mA) - INT_TO_REAL(RawAt4mA);
IF span <= 0.0 THEN
    Fault   := TRUE;
    mA      := 0.0;
    EUValue := EUMin;
    RETURN;
END_IF;

mA      := 4.0 + 16.0 * (INT_TO_REAL(RawValue) - INT_TO_REAL(RawAt4mA)) / span;
Fault   := (mA < 3.6) OR (mA > 21.0);   // Failure thresholds per loop diagram note
EUValue := EUMin + ((mA - 4.0) / 16.0) * (EUMax - EUMin);
END_FUNCTION_BLOCK
```

Typical instantiation for the PT-101 loop:

```st
PT101(RawValue := PT101_Raw, EUMin := 0.0, EUMax := 10.0);
PT101_Pressure_bar := PT101.EUValue;
PT101_Fault        := PT101.Fault;
```

PLC tag names should mirror the instrument index (for example, `PT101_Pressure_bar`) so a technician can map an online value directly to its loop drawing.

---

### Loop Checking and Commissioning

Loop diagrams are the primary reference during loop checks. A typical analog input loop check:

1. Verify wiring continuity and polarity against the loop diagram.
2. Verify the loop power supply voltage and fuse.
3. Inject or simulate 4, 8, 12, 16, and 20 mA (0%, 25%, 50%, 75%, 100%) at the field device or junction box.
4. Record the value displayed in the PLC or HMI at each point.
5. Compare the readings to expected engineering values and the acceptance tolerance.
6. Verify fault detection at under-range and over-range currents.
7. Test alarm and trip setpoints.
8. Sign and date the loop check record, and redline the loop diagram for any discrepancy.

For discrete and output loops, force the signal (operate the field contact or write the output from the PLC) and verify both device and PLC state, including fail-safe behavior on loss of signal.

---

### Revision Control and Management of Change

- Every drawing carries a revision block with date, description, author, checker, and approver.
- Field changes are marked on a controlled redline set and incorporated in the next formal revision.
- Update the index and loop drawings *together* whenever an instrument is added, removed, re-ranged, or re-addressed.
- In regulated or high-hazard facilities, these documents are commonly part of the process safety information, and changes pass through a formal management-of-change procedure. Requirements vary by jurisdiction and company.
- Archive superseded revisions and keep the as-built set available to maintenance.

---

### Review Checklist

| Check | Verified against |
| --- | --- |
| Tag appears in both the index and the P&ID | P&ID |
| Tag has exactly one I/O channel (or a documented reason for none) | I/O list |
| Instrument range on the loop equals the datasheet range | Datasheet |
| Wire numbers match at both ends | Cable schedule |
| Signal type matches the PLC module type | Hardware configuration |
| Loop power source and fuse are identified | Power distribution drawings |
| Shield termination is shown and single-ended | Grounding specification |
| Hazardous area boundary and barriers are shown, entity parameters verified | Certificates and control drawings |
| Fail-safe action is stated | Control narrative and cause and effect |
| Scaling and square-root extraction location are stated | PLC program |
| Revision and approval blocks are complete | Document control |

---

### Common Mistakes

- **Index and P&ID drift:** tags added to the P&ID but not to the index, or the reverse.
- **Duplicate I/O channels:** two instruments assigned to the same channel.
- **Wrong signal type:** a 4-wire device wired as 2-wire, or a discrete device assigned to an analog channel.
- **Missing fail-safe documentation:** valve failure position and switch contact state not recorded.
- **Ambiguous scaling:** unclear whether the transmitter or the PLC performs square-root extraction.
- **Shield grounded at both ends** without a deliberate design reason, causing noise or ground-loop currents.
- **Unverified IS parameters:** barrier and device entity parameters not checked against cable capacitance and inductance.
- **No as-built update:** field changes never captured, leaving the next technician with incorrect drawings.

---

**Conclusion**

The instrument index and loop diagrams turn a process design into a buildable, testable, and maintainable control system. The index provides a complete and consistent register of devices and attributes. The loop diagrams provide the connectivity, power, scaling, and safety detail for each loop. Keeping both synchronized with the P&ID, datasheets, I/O list, and PLC program prevents costly errors during construction and commissioning, and gives maintenance personnel a reliable basis for troubleshooting throughout the plant's life.

**Related Topics**

- ISA-5.1 symbols and identification in detail
- ISA-TR20.00.01 instrument specification forms
- P&ID development and review
- I/O list development and I/O allocation
- Control narratives and functional descriptions
- Cause and effect matrices
- Cable, junction box, and marshalling cabinet design
- Intrinsic safety and hazardous area classification
- Analog signal conditioning and HART
- FOUNDATION Fieldbus and PROFIBUS PA segment documentation
- Safety instrumented systems documentation (IEC 61511)
- Factory and site acceptance testing
- Management of change for control systems
- Instrumentation engineering database software
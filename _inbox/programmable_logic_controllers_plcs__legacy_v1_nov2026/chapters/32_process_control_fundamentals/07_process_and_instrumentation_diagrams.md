## Process and Instrumentation Diagrams


### Overview

A **Process and Instrumentation Diagram (P&ID)**, also written *Piping and Instrumentation Diagram*, is an engineering drawing that shows the piping, equipment, instruments, valves, and control functions of a process plant, along with how they are interconnected. It does not show physical dimensions or exact plant layout. It shows **what is connected to what**, **what each device is**, and **how the control system observes and manipulates the process**.

For PLC work, the P&ID is the primary document that links the physical process to the control program. Every analog input, digital output, control loop, interlock, and alarm in a PLC program should be traceable to an instrument or device on a P&ID.

A P&ID relates to other drawings as follows:

| Document | Purpose | Level of Detail |
| --- | --- | --- |
| Block Flow Diagram (BFD) | Overall process blocks and main streams | Lowest |
| Process Flow Diagram (PFD) | Major equipment, main flow paths, key operating conditions, heat and material balance | Low to medium |
| P&ID | All equipment, piping, valves, instruments, control loops, and interlocks | High |
| Loop diagram (loop sheet) | Wiring and terminations of one instrument loop | Very high |
| Electrical schematic | Power and control circuit wiring | Very high |
| Cause-and-effect matrix | Logic relationship between inputs and outputs | Logic level |
| Control narrative / functional description | Written description of control behavior | Text |

**Key Points**

- The P&ID defines the **instrumentation and control scope**. It is the starting point for I/O list creation, PLC program structure, HMI design, and commissioning checks.
- Symbols and tag naming follow the **ISA-5.1** standard (*Instrumentation Symbols and Identification*) in North America and many other regions, and **ISO 14617** and **IEC 62424** (and related national standards) in other contexts. Many companies add their own legend, so every project's legend takes precedence.
- A P&ID shows the **control intent** graphically. Control logic detail (setpoints, timers, sequences) is documented separately in a control narrative or cause-and-effect matrix.
- Drawings are revised throughout a project. The PLC engineer must work from the **latest approved revision** and track changes.
- A P&ID is a living document that must be updated when the plant is modified (management of change).

### Purpose and Users

| User | How They Use the P&ID |
| --- | --- |
| Process engineer | Defines process design, equipment, operating philosophy |
| Instrument and control engineer | Selects instruments, defines loops, builds the I/O list |
| PLC programmer | Derives I/O, loop structure, interlocks, and modes |
| HMI/SCADA designer | Builds graphics, faceplates, and alarm lists |
| Electrical engineer | Defines motor and power requirements |
| Piping and mechanical engineer | Lines, valves, specifications, isometrics |
| Safety engineer | Hazard studies (HAZOP), safety instrumented functions, relief systems |
| Operations and maintenance | Understands the plant, isolates equipment, troubleshoots |
| Commissioning engineer | Loop checks, function tests, punch lists |

### Elements of a P&ID

A P&ID typically contains the following:

1. **Equipment:** vessels, tanks, pumps, compressors, heat exchangers, filters, columns, reactors, with equipment tags and basic data.
2. **Piping:** process lines with line numbers, sizes, materials/specifications, flow directions, and insulation or tracing.
3. **Valves:** manual, control, and on/off valves, relief and safety valves, check valves, with tags and fail positions.
4. **Instruments:** field-mounted and panel-mounted devices, shown as bubbles with tags.
5. **Control functions:** controllers, indicators, switches, alarms, and interlocks.
6. **Signal lines:** connections between instruments, controllers, and final elements.
7. **Notes and legends:** drawing-specific notes, symbol legend, abbreviations, references to other drawings.
8. **Title block:** drawing number, revision, date, project, approvals.
9. **Off-page connectors:** references to continuing lines on other sheets.

### Equipment and Piping Representation

#### Equipment Tags

Equipment is identified with a unique tag formed from a type letter and a number, for example:

| Equipment | Typical Tag | Example |
| --- | --- | --- |
| Vessel or tank | V, T | `T-101` |
| Pump | P | `P-201A`, `P-201B` |
| Heat exchanger | E, HX | `E-301` |
| Compressor | C, K | `C-401` |
| Filter | F | `F-501` |
| Reactor | R | `R-601` |

Suffixes such as A and B indicate parallel or spare units. The numbering scheme is project specific, and it commonly encodes the plant area in the leading digits.

#### Line Numbers

A **line number** identifies each pipe segment and carries its specification. A common format is:

```plaintext
6"-PW-1204-A1A-IH
```

| Field | Meaning |
| --- | --- |
| `6"` | Nominal pipe size |
| `PW` | Fluid or service code (here process water) |
| `1204` | Sequential line number |
| `A1A` | Piping class (material and pressure rating specification) |
| `IH` | Insulation or heat-tracing code (here heat conservation) |

The exact field order and codes vary by company and project, so the project's piping line-numbering standard applies.

#### Line Types

| Line | Typical Representation |
| --- | --- |
| Major process line | Heavy solid line |
| Minor process line | Medium solid line |
| Instrument signal, pneumatic | Line with short cross-hash marks |
| Instrument signal, electrical | Dashed line |
| Instrument signal, digital or fieldbus/data link | Line with small circles or dash-dot style |
| Capillary tube | Line with Xs |
| Software or logical link | Dashed line with specific end symbols |
| Underground | Dashed heavy line |

Exact line styles differ between ISA-5.1 editions and company standards, so verify against the drawing's legend.

### Instrument Identification (ISA-5.1)

#### Instrument Bubbles

Each instrument or function is shown as a **bubble** (circle) containing a **tag**. The graphical form of the bubble tells where the instrument is located and how it is accessed.

| Symbol | Meaning |
| --- | --- |
| Plain circle | Field-mounted, discrete instrument |
| Circle with a horizontal line through the middle | Main control room or panel-mounted, normally accessible to the operator |
| Circle with two horizontal lines | Auxiliary or local panel |
| Circle with a dashed horizontal line | Normally inaccessible or behind the panel |
| Circle inside a square | Shared display or shared control (for example a DCS or PLC-based function) |
| Hexagon | Computer function or software function |
| Diamond | Logic or interlock function |
| Circle in a square with a diamond | Programmable logic controller or sequencer function |

These shapes are standardized, but companies often modify them. Always read the project legend.

#### Tag Structure

An ISA tag has two parts:

- **Functional identification:** a sequence of letters that describes the measured or initiating variable and the function.
- **Loop identification:** a number (and sometimes a prefix for the area or unit and a suffix letter for multiple instruments in the same loop).

```plaintext
TIC-101A
|||  |||
|||  ||+-- Suffix letter (optional, distinguishes multiple devices)
|||  |+--- Loop number
|||  +---- Loop identification
||+------- Succeeding letter C: Controller
|+-------- Succeeding letter I: Indicating
+--------- First letter T: Temperature (measured variable)
```

#### First-Letter Meanings

The first letter denotes the measured or initiating variable.

| Letter | Variable | Letter | Variable |
| --- | --- | --- | --- |
| A | Analysis | N | User's choice |
| B | Burner or combustion | O | User's choice |
| C | User's choice (often conductivity) | P | Pressure or vacuum |
| D | User's choice (often density) | Q | Quantity |
| E | Voltage | R | Radiation |
| F | Flow rate | S | Speed or frequency |
| G | User's choice (often gauging) | T | Temperature |
| H | Hand (manually initiated) | U | Multivariable |
| I | Current | V | Vibration or machinery analysis |
| J | Power | W | Weight or force |
| K | Time or schedule | X | Unclassified |
| L | Level | Y | Event, state, or presence |
| M | User's choice (often moisture) | Z | Position or dimension |

Several letters are defined by the user for project-specific purposes, and ISA-5.1 allows a single meaning per letter within a project. Check the legend for the project's convention.

#### Succeeding-Letter Meanings

Succeeding letters describe the function of the instrument.

| Letter | Typical Meaning | Letter | Typical Meaning |
| --- | --- | --- | --- |
| A | Alarm | R | Record |
| C | Control | S | Switch |
| E | Sensor or primary element | T | Transmit |
| G | Glass or viewing device | V | Valve, damper, louver |
| H | High | Y | Relay, compute, convert |
| I | Indicate | Z | Driver, actuator, unclassified final element |
| L | Low | W | Well or probe |
| M | Middle or intermediate | Q | Integrate or totalize |
| K | Control station | X | Unclassified |

Modifiers such as **D** (differential), **F** (ratio), and **Q** (totalize or integrate) can follow the first letter. For example, `PDT` is a differential pressure transmitter, `FQI` is a flow totalizer indicator, and `FFIC` is a flow ratio indicating controller.

#### Common Tag Examples

| Tag | Meaning | PLC I/O Implication |
| --- | --- | --- |
| `TT-101` | Temperature transmitter | Analog input (AI) |
| `TE-101` | Temperature element (sensor such as RTD) | Wired to a transmitter, or directly to an RTD input |
| `TIC-101` | Temperature indicating controller | PID loop block in the PLC |
| `TV-101` | Temperature control valve | Analog output (AO) |
| `TAH-101` | Temperature alarm high | Software alarm or discrete input |
| `TSHH-101` | Temperature switch, high-high | Discrete input (trip) |
| `LT-201` | Level transmitter | Analog input (AI) |
| `LSL-201` | Level switch low | Discrete input (DI) |
| `LSHH-201` | Level switch high-high | Discrete input to interlock |
| `FIC-301` | Flow indicating controller | PID loop block |
| `FV-301` | Flow control valve | Analog output (AO) |
| `PT-401` | Pressure transmitter | Analog input |
| `PSV-401` | Pressure safety valve | Mechanical device, no PLC signal |
| `ZSO-501` | Position switch, open | Discrete input (open limit) |
| `ZSC-501` | Position switch, closed | Discrete input (closed limit) |
| `XV-501` | On/off valve (unclassified variable) | Discrete output (DO) |
| `HS-601` | Hand switch | Discrete input |
| `YA-601` | Event or state alarm | Typically a discrete alarm point |
| `M-701` or `P-701` | Motor or pump | Discrete output (start), discrete inputs (run, fault) |

The tag number convention often includes a prefix for the plant unit or area, such as `10-TT-101` (unit 10).

### Reading a P&ID: Typical Loop Patterns

#### A Basic Feedback Control Loop

The classic temperature loop on a heat exchanger has four parts.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 480" width="860" height="480" role="img" aria-label="Simplified P&ID of a temperature control loop (svg_diagram)">
<defs>
<marker id="arrPI" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto">
<path d="M 0 0 L 10 5 L 0 10 z" fill="#333333"/>
</marker>
</defs>
<rect width="860" height="480" fill="#ffffff"/>
<text x="430" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Simplified P&amp;ID: Heat Exchanger Temperature Loop (svg_diagram)</text>
<line x1="40" y1="200" x2="250" y2="200" stroke="#111111" stroke-width="4" marker-end="url(#arrPI)"/>
<text x="40" y="188" font-family="Arial, sans-serif" font-size="12" fill="#111111">2"-PW-101-A1A (cold process fluid in)</text>
<rect x="250" y="150" width="240" height="100" rx="12" fill="#f3f6fb" stroke="#111111" stroke-width="3"/>
<text x="370" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">E-101</text>
<text x="370" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Shell-and-tube heat exchanger</text>
<line x1="490" y1="200" x2="800" y2="200" stroke="#111111" stroke-width="4" marker-end="url(#arrPI)"/>
<text x="560" y="188" font-family="Arial, sans-serif" font-size="12" fill="#111111">2"-PW-102-A1A (heated process fluid out)</text>
<line x1="370" y1="330" x2="370" y2="250" stroke="#111111" stroke-width="3" marker-end="url(#arrPI)"/>
<text x="380" y="345" font-family="Arial, sans-serif" font-size="12" fill="#111111">1"-ST-103-B2A (steam in)</text>
<polygon points="350,300 390,300 370,320" fill="#ffffff" stroke="#111111" stroke-width="2"/>
<polygon points="350,340 390,340 370,320" fill="#ffffff" stroke="#111111" stroke-width="2"/>
<line x1="370" y1="320" x2="370" y2="300" stroke="#111111" stroke-width="2"/>
<circle cx="370" cy="372" r="0" fill="none"/>
<path d="M 345 300 Q 370 270 395 300" fill="#ffffff" stroke="#111111" stroke-width="2"/>
<text x="404" y="318" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">TV-101 (FC)</text>
<circle cx="650" cy="130" r="22" fill="#ffffff" stroke="#111111" stroke-width="2"/>
<text x="650" y="127" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">TT</text>
<text x="650" y="141" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">101</text>
<line x1="650" y1="152" x2="650" y2="200" stroke="#111111" stroke-width="2"/>
<circle cx="650" cy="200" r="3" fill="#111111"/>
<rect x="560" y="50" width="52" height="52" fill="#ffffff" stroke="#111111" stroke-width="2"/>
<circle cx="586" cy="76" r="22" fill="#ffffff" stroke="#111111" stroke-width="2"/>
<text x="586" y="73" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">TIC</text>
<text x="586" y="87" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">101</text>
<text x="586" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">PLC function</text>
<line x1="628" y1="130" x2="612" y2="100" stroke="#111111" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrPI)"/>
<polyline points="560,76 470,76 470,290 400,290" fill="none" stroke="#111111" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrPI)"/>
<text x="474" y="170" font-family="Arial, sans-serif" font-size="11" fill="#111111">4-20 mA to TV-101</text>
<text x="654" y="170" font-family="Arial, sans-serif" font-size="11" fill="#111111">4-20 mA from TT-101</text>
<circle cx="200" cy="300" r="18" fill="#ffffff" stroke="#111111" stroke-width="2"/>
<text x="200" y="297" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">TI</text>
<text x="200" y="309" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">102</text>
<line x1="200" y1="282" x2="200" y2="200" stroke="#111111" stroke-width="2"/>
<text x="130" y="335" font-family="Arial, sans-serif" font-size="11" fill="#111111">Local indicator on inlet line</text>
<rect x="40" y="410" width="780" height="50" fill="#f9f9f9" stroke="#999999" stroke-width="1"/>
<text x="50" y="430" font-family="Arial, sans-serif" font-size="11" fill="#111111">Thick solid line: process piping | Dashed line: electrical signal | Plain circle: field instrument | Circle in square: PLC (shared control) function</text>
<text x="50" y="448" font-family="Arial, sans-serif" font-size="11" fill="#111111">TT: temperature transmitter | TIC: temperature indicating controller | TV: temperature control valve | FC: fail closed | TI: temperature indicator</text>
</svg>

Interpretation of the loop:

1. `TT-101` measures the outlet temperature and sends a 4–20 mA signal. This is the **process variable (PV)**.
2. `TIC-101`, the controller function in the PLC, compares the PV to the **setpoint (SP)** and calculates the **controller output (CO)**.
3. `TV-101`, a control valve on the steam line, receives the CO as a 4–20 mA signal and moves to a position that adjusts the steam flow, the **manipulated variable (MV)**.
4. The valve is labeled **FC** (fail closed), meaning that on loss of signal or air, the valve closes and steam stops. This is the safe state for a heating service.

#### Typical Loop Patterns

| Pattern | P&ID Features | PLC Implementation |
| --- | --- | --- |
| Single-loop feedback | `xT` → `xIC` → `xV` | One PID block |
| Cascade control | Master `TIC` output feeds the setpoint of a slave `FIC`, with two bubbles and a setpoint link | Two PID blocks, with the master output connected to the slave SP |
| Ratio control | `FFIC` or `FY` with a ratio setting between two flows | Ratio calculation and one controller |
| Feedforward | A transmitter (for example inlet flow) feeds a summing or compute function `y` | Feedforward term added to the PID output |
| Split-range | One controller output drives two valves, annotated with the range split | Output mapping to two analog outputs |
| Selective (override) control | Selector function (`<` or `>` in a bubble) between two controllers | Min/max selection logic with tracking |
| Level with on/off pump | `LT`, `LSH`, `LSL` and a motor start function | Hysteresis or setpoint logic with pump control |
| Motor start/stop | `HS`, `M`, run feedback `XI` or `YI`, fault `XA` | Motor control block with interlocks |

#### Reading Order for a New P&ID

1. Read the **title block and revision** to confirm that it is the current issue.
2. Read the **legend and notes** to learn the symbols, abbreviations, and project conventions.
3. Trace the **main process flow** from inlets to outlets.
4. Identify each **control loop**, noting the sensor, controller location, and final element.
5. Identify **safety and protective devices**: trips, interlocks, relief valves, emergency shutdown valves.
6. Note **fail positions** for valves and motor behavior after a power loss.
7. Extract the **instrument index and I/O** for the PLC.
8. Check **off-page connectors** and cross-sheet references for lines and signals that continue elsewhere.

### Valve and Actuator Symbols

Valve bodies and actuators are drawn as separate symbols that are combined on the diagram.

| Element | Typical Representation |
| --- | --- |
| Gate valve | Two triangles meeting tip to tip, with a vertical stem |
| Globe valve | Two triangles with a filled circle at the junction |
| Ball valve | Two triangles with a smaller circle or a dot |
| Butterfly valve | Two triangles with a horizontal bar |
| Check valve | Single triangle with a perpendicular line or arrow |
| Control valve body | Two triangles meeting at a point |
| Diaphragm actuator | Semicircular dome above the valve |
| Piston or cylinder actuator | Rectangle or square on top of the stem |
| Solenoid actuator | Letter S on a small box |
| Motor actuator | Letter M in a circle |
| Manual handwheel | T-shaped handle on the stem |
| Pressure relief or safety valve | Angle-style valve symbol with a spring |

Valve symbol forms vary between company standards, so always refer to the legend.

#### Fail Position

The **fail position** indicates the valve's resting state upon loss of signal or motive power. It is a critical safety design decision.

| Abbreviation | Meaning | Typical Use |
| --- | --- | --- |
| FC | Fail closed | Fuel, steam, reagent addition |
| FO | Fail open | Cooling water, relief paths |
| FL | Fail locked (last position) | Applications where movement on failure is hazardous |
| FI | Fail indeterminate | Rarely desirable, usually avoided |

The fail position determines the **controller action** (direct or reverse) when combined with the process gain, and it influences the **fail-safe output** programmed in the PLC. A valve that is air-to-open and fail closed requires a different action from an air-to-close and fail open valve for the same loop behavior.

**Example**

For a cooling-water valve (FO) that controls a reactor temperature:

- Increasing the valve opening lowers the temperature (negative process gain).
- A rising PV requires more cooling, meaning more valve opening, so the controller is **direct acting** if the valve is air-to-open.
- On a loss of air, the valve opens and cooling is maximized, which is the safe state for an exothermic reaction.

For a steam valve (FC) heating a tank:

- Increasing the valve opening raises the temperature (positive process gain).
- A rising PV requires less steam, so the controller is **reverse acting**.
- On loss of air, the valve closes and heating stops, which is the safe state.

### From P&ID to PLC Project Deliverables

#### I/O List Extraction

The P&ID instrument tags become rows in the **I/O list**, the project document that defines every signal.

| Tag | Description | Signal Type | Range / State | Source | PLC Address (example) |
| --- | --- | --- | --- | --- | --- |
| `TT-101` | Outlet temperature | AI, 4–20 mA | 0–150 °C | Field | `%IW256` |
| `TV-101` | Steam valve position | AO, 4–20 mA | 0–100 % | PLC | `%QW256` |
| `LSHH-201` | Tank level high-high | DI | Closed = normal | Field | `%I0.0` |
| `LSL-201` | Tank level low | DI | Closed = normal | Field | `%I0.1` |
| `P-201-RUN` | Pump 201 running feedback | DI | 1 = running | MCC | `%I0.2` |
| `P-201-FLT` | Pump 201 fault | DI | 0 = fault (healthy-high) | MCC | `%I0.3` |
| `P-201-CMD` | Pump 201 start command | DO | 1 = start | PLC | `%Q0.0` |

The addresses above are illustrative, since the real addressing scheme depends on the PLC platform and hardware configuration. The I/O list also records the signal's power source, wiring type (2-wire, 3-wire, 4-wire for transmitters), the safe state, alarm limits, engineering units, and scaling.

#### Tag-Based Programming

Keeping the P&ID tag names in the PLC program makes the code traceable and speeds up commissioning. A common approach is to define a **user-defined data type** for each device class.

```pascal
TYPE ST_AnalogIn :
STRUCT
    Tag        : STRING[16];       // e.g., 'TT-101' (P&ID tag)
    Raw        : INT;              // module counts
    PV         : REAL;             // engineering units
    EUMin      : REAL := 0.0;
    EUMax      : REAL := 100.0;
    AlarmHi    : REAL := 90.0;
    AlarmLo    : REAL := 10.0;
    AlarmHiHi  : REAL := 95.0;
    AlarmLoLo  : REAL := 5.0;
    FaultBad   : BOOL;             // wire break or out of range
    AHi        : BOOL;
    ALo        : BOOL;
    AHiHi      : BOOL;
    ALoLo      : BOOL;
END_STRUCT
END_TYPE

TYPE ST_Motor :
STRUCT
    Tag        : STRING[16];       // e.g., 'P-201'
    CmdStart   : BOOL;
    FbRun      : BOOL;
    FbFault    : BOOL;
    Auto       : BOOL;
    Interlock  : BOOL;             // TRUE = permitted to run
    RunCmd     : BOOL;
    Alarm      : BOOL;
END_STRUCT
END_TYPE
```

```pascal
VAR
    TT_101   : ST_AnalogIn;       // Temperature transmitter, P&ID tag TT-101
    LT_201   : ST_AnalogIn;       // Level transmitter, P&ID tag LT-201
    P_201    : ST_Motor;          // Pump P-201
END_VAR
```

Most PLC platforms disallow the hyphen in a symbol name, so the hyphen is replaced with an underscore (`TT_101`), or the full P&ID tag is stored in a string field and in the symbol comment. Naming rules vary by platform.

#### Mapping Loops to Program Structure

```mermaid
flowchart TD
    A["P&ID review"] --> B["Instrument index and I/O list"]
    A --> C["Loop list: TIC-101, FIC-301, LIC-201"]
    A --> D["Interlock list: LSHH, PSHH, TSHH"]
    A --> E["Equipment list: pumps, motors, valves"]
    B --> F["Hardware configuration and addressing"]
    C --> G["PID function blocks per loop"]
    D --> H["Interlock and trip logic"]
    E --> I["Equipment control modules: motor, valve"]
    F --> J["PLC program"]
    G --> J
    H --> J
    I --> J
    J --> K["HMI graphics, faceplates, alarms"]
    J --> L["Factory acceptance test and loop checks"]
```

| P&ID Item | PLC Software Element |
| --- | --- |
| Equipment (pump, valve) | Equipment module or device function block |
| Instrument loop | Control module or PID instance |
| Process unit (reactor, tank) | Unit program or phase |
| Interlock bubble | Interlock logic with named permissives and trips |
| Alarm tags (`xAH`, `xAL`) | Alarm configuration with limits, priorities, deadband |
| Sequential operation | Sequence or state machine |
| Notes on the drawing | Control narrative requirements |

### Interlocks and Safety Representation

#### Interlock and Logic Symbols

Interlocks appear as **diamonds**, lines connected to `I` (interlock) or `S` (switch) tags, or as numbered notes that refer to a **cause-and-effect matrix**. A typical annotation reads "Interlock 201-I1: LSLL-201 stops P-201".

| Term | Meaning |
| --- | --- |
| Permissive | Condition that must be true before a device may start |
| Interlock | Condition that forces a device to a safe state or prevents an action |
| Trip | Interlock action that stops equipment on an abnormal condition |
| Override | Manual or automatic action that bypasses an interlock (managed and logged) |

Example of tag notation for a high-high level trip: `LSHH-201` is the initiating switch, `XV-201` is the inlet shutoff valve, and a note reads "LSHH-201 closes XV-201 and stops P-100".

#### Cause-and-Effect Matrix

A cause-and-effect (C&E) matrix lists *causes* (initiating signals) in rows and *effects* (actions) in columns, with an X where a cause triggers an effect.

| Cause \ Effect | Close `XV-201` | Stop `P-100` | Open `XV-210` (dump) | Alarm |
| --- | --- | --- | --- | --- |
| `LSHH-201` | X | X |  | X |
| `LSLL-201` |  | X |  | X |
| `PSHH-401` | X | X | X | X |
| `HS-ESD` (emergency stop) | X | X | X | X |

The matrix is the logic specification that the PLC programmer implements, and it is the basis for functional testing.

#### Safety Instrumented Functions

Safety-related functions on a P&ID are normally marked distinctly (for example, with a triangle or a dedicated symbol, depending on the project). They are designed under functional safety standards such as **IEC 61511** (process industry) and **IEC 61508**, and are normally executed by a **safety-rated logic solver** (a safety PLC) independent of the basic process control system.

**Important distinction:** a standard PLC control loop and its alarms are not substitutes for an independently designed safety instrumented function. The safety integrity level (SIL) requirement for a function is determined by a risk assessment (for example, a HAZOP and LOPA), and not by the PLC programmer.

### Documentation Practice and Quality

#### Revision Control

- Every drawing carries a revision letter or number and a revision history in the title block.
- Revisions are tagged with clouds or delta symbols to mark the changed areas.
- Common issue statuses include *for review*, *for approval*, *for design*, *for construction*, and *as-built*. PLC programming should be based on the status the project requires (typically at least *approved for design* or *for construction*), and early releases are treated as provisional.
- Maintain a log that tracks which P&ID revision each PLC program version was built against.

#### Consistency Checks Between P&ID and PLC Project

| Check | Why It Matters |
| --- | --- |
| Every instrument tag on the P&ID appears in the I/O list or is marked as non-electrical | Prevents omitted signals |
| Every I/O list entry has a tag on the P&ID | Prevents orphan or incorrect signals |
| Valve fail positions on the P&ID match the output behavior and controller action | Safe failure and correct direction |
| Ranges and units in the I/O list match the instrument data sheet | Correct scaling |
| Interlock notes on the P&ID match the C&E matrix and program logic | Traceable safety logic |
| Alarm limits are documented and consistent with the operating envelope | Usable alarms |
| Line and equipment tags match the HMI graphics | Operator clarity |

#### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Working from an outdated revision | Missing or wrong I/O, rework at commissioning |
| Assuming a symbol means the same thing in every project | Wrong interpretation (for example, a shared display versus an on-device function) |
| Ignoring the fail position when choosing controller action | The loop drives the valve the wrong way |
| Treating a P&ID bubble as one physical device | A bubble may represent a software function across several devices, or several functions in one device |
| Missing instruments that serve only local indication | Unnecessary I/O or lost documentation |
| Not tracing off-page continuations | Lost lines, hidden interlocks |
| Mixing equipment tags with I/O addresses | Confusion during maintenance |
| Relying on the P&ID for logic details | P&IDs show intent, so the control narrative defines the exact behavior |

### Worked Example: Tank Level Control with Pump

#### Process Description

A feed tank `T-201` receives water from an upstream line through an on/off valve `XV-201`. A transfer pump `P-201` (single speed, with a standby `P-202`) discharges the tank. The level is measured with `LT-201`. The system has high and low level switches `LSHH-201` and `LSLL-201` for protection.

```mermaid
flowchart LR
    S["Upstream supply"] --> XV["XV-201 inlet shutoff valve"]
    XV --> T["T-201 feed tank"]
    T --> P1["P-201 pump (duty)"]
    T --> P2["P-202 pump (standby)"]
    P1 --> D["Downstream process"]
    P2 --> D
    LT["LT-201 level transmitter"] -.-> T
    LSHH["LSHH-201"] -.-> T
    LSLL["LSLL-201"] -.-> T
```

#### Extracted Instrument Index

| Tag | Service | Type | I/O |
| --- | --- | --- | --- |
| `LT-201` | Tank level | 4–20 mA, 0–3 m | AI |
| `LIC-201` | Level control function | PLC function | n/a (software) |
| `LAH-201` | Level alarm high | Software alarm at 85 % | n/a (software) |
| `LAL-201` | Level alarm low | Software alarm at 15 % | n/a (software) |
| `LSHH-201` | Level switch high-high | Float or vibrating fork, closes on normal | DI |
| `LSLL-201` | Level switch low-low | Float or vibrating fork, closes on normal | DI |
| `XV-201` | Inlet shutoff valve | On/off, fail closed, solenoid | DO, plus `ZSO`/`ZSC` DI |
| `P-201` / `P-202` | Transfer pumps | Motor, single speed | DO (start), DI (run, fault) |
| `HS-201` | Hand switch (local stop) | Pushbutton | DI |

#### Derived Control Requirements

1. `LIC-201` is not a PID loop in this simple design. The inlet valve `XV-201` opens when the level falls below 40 % and closes at 70 % (on/off with hysteresis).
2. The duty pump starts when the level exceeds 30 % and stops below 20 % (with a minimum run time per the manufacturer).
3. `LSLL-201` stops both pumps and sets an alarm (protection against dry running).
4. `LSHH-201` closes `XV-201` and sets an alarm (overflow protection).
5. A pump fault or failure to prove run feedback within a timeout starts the standby pump.

#### Structured Text Implementation

```pascal
PROGRAM PRG_T201
VAR
    LT_201       : ST_AnalogIn;           // level in %
    LSHH_201     : BOOL;                  // DI, TRUE = healthy (level below high-high)
    LSLL_201     : BOOL;                  // DI, TRUE = healthy (level above low-low)
    XV_201_Cmd   : BOOL;                  // DO
    P_201        : ST_Motor;
    P_202        : ST_Motor;
    InletOpen    : BOOL;                  // latched inlet logic state
    DutyIs201    : BOOL := TRUE;          // duty pump selection
    PumpDemand   : BOOL;                  // latched pump demand
    ProveTmr     : TON;
    PumpTrip     : BOOL;
END_VAR

// 1. Low-high hysteresis for inlet valve XV-201 (open below 40 %, close above 70 %)
IF LT_201.FaultBad THEN
    InletOpen := FALSE;
ELSIF LT_201.PV <= 40.0 THEN
    InletOpen := TRUE;
ELSIF LT_201.PV >= 70.0 THEN
    InletOpen := FALSE;
END_IF;

// Protective trip: high-high closes the inlet regardless of the hysteresis logic
XV_201_Cmd := InletOpen AND LSHH_201;

// 2. Pump demand with hysteresis (start above 30 %, stop below 20 %)
IF LT_201.FaultBad THEN
    PumpDemand := FALSE;
ELSIF LT_201.PV >= 30.0 THEN
    PumpDemand := TRUE;
ELSIF LT_201.PV <= 20.0 THEN
    PumpDemand := FALSE;
END_IF;

// 3. Interlocks (permissives): low-low and no fault
P_201.Interlock := LSLL_201 AND NOT LT_201.FaultBad;
P_202.Interlock := LSLL_201 AND NOT LT_201.FaultBad;

// 4. Prove run: if the commanded duty pump does not report run within 5 s, switch duty
ProveTmr(IN := PumpDemand AND ((DutyIs201 AND NOT P_201.FbRun) OR (NOT DutyIs201 AND NOT P_202.FbRun)),
         PT := T#5s);
PumpTrip := ProveTmr.Q OR (DutyIs201 AND P_201.FbFault) OR (NOT DutyIs201 AND P_202.FbFault);

IF PumpTrip THEN
    DutyIs201 := NOT DutyIs201;           // changeover to the standby pump
END_IF;

// 5. Final run commands
P_201.RunCmd := PumpDemand AND DutyIs201     AND P_201.Interlock;
P_202.RunCmd := PumpDemand AND NOT DutyIs201 AND P_202.Interlock;
END_PROGRAM
```

The sketch omits fault latching and operator reset, so a pump that faults can be selected again on the next changeover. A production implementation adds fault latching, a manual reset, alarm generation, and a lockout against repeated changeovers. The `TON` timer behavior and the exact data-type syntax vary by PLC platform.

**Output**

| Condition | `LT_201.PV` | `LSHH_201` | `LSLL_201` | `XV_201_Cmd` | `P_201.RunCmd` |
| --- | --- | --- | --- | --- | --- |
| Level low, filling | 35 % | TRUE | TRUE | TRUE (inlet open) | TRUE (demand held after exceeding 30 %) |
| Level at 25 %, pump running | 25 % | TRUE | TRUE | TRUE | TRUE (inside band, holds ON) |
| Level at 18 % | 18 % | TRUE | TRUE | TRUE | FALSE (demand reset below 20 %) |
| Level at 72 % | 72 % | TRUE | TRUE | FALSE | TRUE |
| High-high switch trips | 90 % | FALSE | TRUE | FALSE | TRUE |
| Low-low switch trips | 4 % | TRUE | FALSE | TRUE | FALSE (interlocked) |
| Level transmitter wire break | Fault | TRUE | TRUE | FALSE | FALSE |

The switch inputs are assumed to be **healthy-high** (TRUE while the condition is normal), which makes a broken wire behave like a tripped switch. This is a standard fail-safe wiring practice for protective inputs. The table assumes the 35 % row reflects a PV rising through 30 % while the demand was already latched.

### P&ID to HMI

The P&ID is also the basis for HMI graphics. Common practice:

- Reproduce **equipment and piping** in simplified form, keeping the **tag names** unchanged.
- Display **PV, SP, and CO** at each loop through a faceplate.
- Use **color and animation** consistently, with colors and symbols aligned to the project's HMI style guide. Avoid using color alone to convey state.
- Provide **alarm indicators** linked to the same tags that appear on the P&ID.
- Include **navigation** that mirrors the P&ID sheet structure.

### Digital P&IDs and Data-Centric Engineering

Modern engineering software generates P&IDs as **intelligent drawings** in which each symbol is linked to a database record. Examples of this class of tools include AVEVA Diagrams, Hexagon Smart P&ID (formerly Intergraph), Autodesk AutoCAD P&ID, and Bentley OpenPlant. The main benefits are:

| Capability | Benefit |
| --- | --- |
| Symbols tied to a database | Automatic generation of line lists, equipment lists, and instrument indexes |
| Tag uniqueness enforced | Fewer duplicate or inconsistent tags |
| Consistency checks | Detects missing connections or mismatched attributes |
| Export to other disciplines | Feeds I/O lists, loop diagrams, and cause-and-effect tools |
| Revision history in the database | Traceable changes |

Standards such as **ISO 15926** and **DEXPI** (Data Exchange in the Process Industry) define neutral formats for exchanging P&ID data between tools. Capability and format support vary by tool and version, so check the tool's documentation. Some projects import instrument lists directly into PLC engineering tools to generate tag databases, I/O assignments, and block instances, and this use of generated code demands careful verification.

### Standards Overview

| Standard | Scope |
| --- | --- |
| ISA-5.1 | Instrumentation symbols and identification |
| ISA-5.2 | Binary logic diagrams for process operations |
| ISA-5.3 | Graphic symbols for distributed control and shared display systems |
| ISA-5.4 | Instrument loop diagrams |
| ISA-5.5 | Graphic symbols for process displays (HMI) |
| ISO 14617 | Graphical symbols for diagrams |
| IEC 62424 | Representation of process control engineering in P&IDs and data transfer to CAE tools |
| IEC 61511 / IEC 61508 | Functional safety |
| ISA-88 (IEC 61512) | Batch control models and terminology |
| ISA-101 | HMI design |
| ISA-18.2 (IEC 62682) | Alarm management |

Edition numbers and detailed provisions differ over time, and the project's governing documents determine which edition applies.

### Practical Workflow for a PLC Engineer

1. **Collect** the latest P&IDs, legend sheets, instrument index, data sheets, and control narrative.
2. **Walk the drawings** and mark each instrument, valve, and motor, noting signal type and safe state.
3. **Build the I/O list** and the loop and interlock lists, and resolve questions with the process and instrument engineers.
4. **Define the PLC architecture**: number of I/O points, spare capacity (a common practice is 10–20 % spare), racks, networks, and redundancy needs.
5. **Create data types and templates** for analog inputs, valves, motors, and PID loops.
6. **Program the logic**, using P&ID tags as identifiers and implementing the C&E matrix.
7. **Build the HMI** from the same tag set and the P&ID layout.
8. **Test**: simulate I/O in a factory acceptance test, then perform loop checks and functional tests on site, marking up the P&ID with *as-built* changes.
9. **Close out** with as-built P&IDs, updated I/O lists, and program documentation under revision control.

**Key Points**

- Use the P&ID as the traceable source for the I/O list, loop list, interlock list, HMI graphics, and program structure.
- Always read the **legend**, because symbol conventions differ between projects.
- Decode ISA tags systematically: first letter for the measured variable, succeeding letters for the function, then the loop number.
- Check **valve fail positions** and relate them to controller action and fail-safe outputs.
- Keep P&ID tags in the PLC program, mapping hyphens to underscores where the platform requires.
- Treat the P&ID as the statement of **intent** and use the control narrative and C&E matrix for logic detail.
- Safety instrumented functions are designed under functional safety standards and run on a rated logic solver, separate from basic control.
- Maintain revision control, and record which P&ID revision each program version corresponds to.

**Conclusion**

The P&ID is the shared language between process, instrumentation, electrical, and control disciplines. It records equipment, piping, instruments, and control intent in a standardized graphical form, using ISA-5.1 style tags and symbols as its backbone. For the PLC engineer, it is the starting point for the I/O list, the loop and interlock lists, the program structure, and the HMI, and it remains the reference for commissioning and maintenance. Reading it carefully, including legends, fail positions, interlock notes, and off-page connections, together with disciplined revision control and traceable tag naming, produces PLC projects that match the plant they control.

**Related Topics**

- ISA-5.1 tag letters, loop numbering, and legend interpretation
- Instrument index, I/O list, and loop diagram preparation
- Cause-and-effect matrices and interlock design
- Control narratives and functional design specifications
- Valve fail positions, actuator types, and controller action selection
- Cascade, ratio, feedforward, and split-range loop representation
- HAZOP, LOPA, and safety instrumented function design (IEC 61511)
- Equipment and control module templates in PLC programming
- HMI graphics design (ISA-101) and alarm management (ISA-18.2)
- Smart P&ID tools and DEXPI data exchange
- Factory acceptance testing and loop checking
- Management of change and as-built documentation
## Instrument Tagging with ISA 5.1

### Overview

**ISA 5.1** is the instrumentation and control standard for **symbols and identification**. It defines a uniform way to label and draw instruments and control functions on engineering drawings such as **Process and Instrumentation Diagrams (P&IDs)**, which show equipment, piping, instruments, and control intent. This topic covers the **identification** half of the standard, the **instrument tag**.

An instrument tag is a short alphanumeric code, such as `TIC-101` or `LSHH-201`, that tells a reader three things:

- **What is measured or initiated** (temperature, flow, level, pressure).
- **What the device does** (sense, transmit, indicate, control, alarm, switch, act as a valve).
- **Which loop it belongs to** (the loop number).

For a PLC engineer, the tag is the key that connects the P&ID, the instrument index, the I/O list, the wiring documentation, the PLC program, the HMI, and the alarm database. A well-formed tag makes every signal traceable from field device to screen.

**Key Points**

- A tag has a **functional identification** (letters) and a **loop identification** (number, with optional prefix and suffix).
- The **first letter** gives the measured or initiating variable. **Succeeding letters** give the device function.
- All devices in one loop share the **same loop number**, so `TE-101`, `TT-101`, `TIC-101`, and `TV-101` form one loop.
- A tag identifies a **function**, not necessarily one physical box. One device can carry several functions and one function can span several devices.
- The standard allows options, and every company adds conventions. The **project legend and tagging specification** always take precedence over generic knowledge.
- ISA tags must be adapted to the naming rules of the PLC platform, for example by replacing hyphens with underscores.

### Standard Background and Editions

ISA 5.1 grew out of a 1949 recommended practice and is revised periodically. Recent editions are:

| Edition | Notes |
| --- | --- |
| ISA-RP5.1-1949 | Original recommended practice |
| ANSI/ISA-5.1-1984 (R1992) | Long-standing baseline used by many legacy projects |
| ANSI/ISA-5.1-2009 | Widely used modern baseline |
| ANSI/ISA-5.1-2022 | Provided clarifications and corrections to the 2009 version |
| ANSI/ISA-5.1-2024 | Latest edition at the time of writing [automation](https://www.automation.com/article/isa-symbols-standard-isa-5-1-updated) |

The 2024 revision made two organizational changes:

- The title changed from "Instrumentation Symbols and Identification" to "Instrumentation and Control Symbols and Identification" to emphasize control symbols. [hydrocarbonprocessing](https://hydrocarbonprocessing.com/news/2024/10-1/widely-used-engineering-symbols-and-drawings-standard-isa-51-updated-by-isa/)
- The former Annex A moved to TR-5.1.02, "Instrumentation and Control Identification System Guidelines", and Annex B moved to TR-5.1.03, "Instrumentation and Control Graphic Symbols Guidelines". [ansi](https://blog.ansi.org/ansi-isa-5-1-2024-instrumentation-symbols/)

Clause numbers, annex references, and some symbol details therefore differ between editions. Many plants still use drawings prepared under older editions, so the edition cited on the drawing legend or in the project specification governs. Individual symbol changes in the 2024 edition were not verified item by item for this reference [Unverified], so check the project legend for exact symbol shapes.

Related standards that interact with tagging include IEC 62424 and ISO 14617 for graphical representation of process control engineering, IEC 61511 for safety instrumented systems, and ISA-18.2 for alarm management. Some industries use different plant-wide identification schemes, for example KKS in power generation, which can coexist with or replace ISA-style tags.

### Anatomy of an Instrument Tag

An ISA tag combines letters and numbers in a hierarchy.

```plaintext
[Prefix] - [Functional letters] - [Loop number][Suffix]
   10    -        TIC           -     101           A
```

| Part | Required | Purpose |
| --- | --- | --- |
| Prefix | No | Plant, area, or unit code when loop numbers repeat across areas |
| First letter | Yes | Measured or initiating variable |
| Modifier (optional) | No | Refines the first letter (differential, ratio, totalizing) |
| Readout or passive function letters | Usually | What the device displays or senses |
| Output or active function letters | Usually | What the device does (control, switch, transmit, valve) |
| Function modifier letters | No | High, low, middle |
| Loop number | Yes | Unique identity of the loop |
| Suffix | No | Distinguishes multiple identical devices in one loop |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 410" width="860" height="410" role="img" aria-label="Anatomy of an ISA 5.1 instrument tag (svg_diagram)">
<rect width="860" height="410" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Anatomy of the Tag 10-TIC-101A (svg_diagram)</text>

<text x="224" y="100" text-anchor="middle" font-family="Courier New, monospace" font-size="40" fill="`#111111`">10</text>

<text x="260" y="100" text-anchor="middle" font-family="Courier New, monospace" font-size="40" fill="`#777777`">-</text>

<text x="284" y="100" text-anchor="middle" font-family="Courier New, monospace" font-size="40" fill="`#c0392b`">T</text>

<text x="308" y="100" text-anchor="middle" font-family="Courier New, monospace" font-size="40" fill="`#1a56b3`">I</text>

<text x="332" y="100" text-anchor="middle" font-family="Courier New, monospace" font-size="40" fill="`#2e7d32`">C</text>

<text x="356" y="100" text-anchor="middle" font-family="Courier New, monospace" font-size="40" fill="`#777777`">-</text>

<text x="404" y="100" text-anchor="middle" font-family="Courier New, monospace" font-size="40" fill="`#b36b00`">101</text>

<text x="452" y="100" text-anchor="middle" font-family="Courier New, monospace" font-size="40" fill="`#6a1b9a`">A</text>

<line x1="452" y1="112" x2="452" y2="165" stroke="#6a1b9a" stroke-width="1.5" />
<text x="462" y="170" font-family="Arial, sans-serif" font-size="13" fill="#111111">A: optional suffix, distinguishes parallel devices in the same loop</text>
<line x1="404" y1="112" x2="404" y2="205" stroke="#b36b00" stroke-width="1.5" />
<text x="414" y="210" font-family="Arial, sans-serif" font-size="13" fill="#111111">101: loop number, shared by every device in the loop</text>
<line x1="332" y1="112" x2="332" y2="245" stroke="#2e7d32" stroke-width="1.5" />
<text x="342" y="250" font-family="Arial, sans-serif" font-size="13" fill="#111111">C: output function (Control)</text>
<line x1="308" y1="112" x2="308" y2="285" stroke="#1a56b3" stroke-width="1.5" />
<text x="318" y="290" font-family="Arial, sans-serif" font-size="13" fill="#111111">I: readout function (Indicate)</text>
<line x1="284" y1="112" x2="284" y2="325" stroke="#c0392b" stroke-width="1.5" />
<text x="294" y="330" font-family="Arial, sans-serif" font-size="13" fill="#111111">T: first letter, measured variable (Temperature)</text>
<line x1="224" y1="112" x2="224" y2="365" stroke="#555555" stroke-width="1.5" />
<text x="234" y="370" font-family="Arial, sans-serif" font-size="13" fill="#111111">10: optional prefix (unit or area)</text>
<circle cx="90" cy="230" r="48" fill="#ffffff" stroke="#111111" stroke-width="3" />
<line x1="42" y1="230" x2="138" y2="230" stroke="#111111" stroke-width="2" />
<text x="90" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">TIC</text>
<text x="90" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">101</text>
<text x="90" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Bubble on a P&amp;ID</text>
<text x="90" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(line = main panel or</text>
<text x="90" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">operator-accessible)</text>
</svg>

On a drawing, the **letters** normally occupy the upper half of the bubble and the **loop number** the lower half. The bubble shape and any horizontal lines show location and accessibility. The full written tag (with prefix) is used in lists, databases, and field labels.

### Identification Letters

#### First Letters (Measured or Initiating Variable)

The first letter names the quantity being measured or the variable that initiates the function.

| Letter | Variable | Letter | Variable |
| --- | --- | --- | --- |
| A | Analysis | P | Pressure or vacuum |
| B | Burner or combustion | Q | Quantity |
| C | User's choice | R | Radiation |
| D | User's choice | S | Speed or frequency |
| E | Voltage | T | Temperature |
| F | Flow rate | U | Multivariable |
| G | User's choice | V | Vibration or machinery analysis |
| H | Hand (manually initiated) | W | Weight or force |
| I | Current (electrical) | X | Unclassified |
| J | Power | Y | Event, state, or presence |
| K | Time or schedule | Z | Position or dimension |
| L | Level | M, N, O | User's choice |

"User's choice" letters can be assigned by a project for a variable the standard does not cover (for example conductivity or moisture). A project that uses one must document the meaning in its legend and use it consistently. The letter **X** is for unclassified use and should be restricted to a single documented meaning per project.

#### Modifier Letters (Following the First Letter)

| Modifier | Meaning | Example |
| --- | --- | --- |
| D | Differential | `PDT-101` differential pressure transmitter |
| F | Ratio (fraction) | `FFIC-102` flow ratio indicating controller |
| K | Rate of change | `TKI-103` temperature rate-of-change indicator |
| Q | Integrate or totalize | `FQI-104` flow totalizer indicator |
| S | Safety | Used for emergency protection devices, as in `PSV-105` |
| J | Scan | Multipoint scanning, such as `TJR-106` |
| M | Momentary | Short-duration events |

#### Succeeding Letters (Function)

| Letter | Typical Meaning | Category |
| --- | --- | --- |
| A | Alarm | Readout or passive |
| E | Sensor or primary element | Readout or passive |
| G | Glass, gauge, or viewing device | Readout or passive |
| I | Indicate | Readout or passive |
| L | Light (pilot light) | Readout or passive |
| R | Record | Readout or passive |
| W | Well or probe | Readout or passive |
| C | Control | Output or active |
| K | Control station | Output or active |
| S | Switch | Output or active |
| T | Transmit | Output or active |
| V | Valve, damper, or louver | Output or active |
| Y | Relay, compute, or convert | Output or active |
| Z | Driver, actuator, or unclassified final element | Output or active |
| H | High | Function modifier |
| L | Low | Function modifier |
| M | Middle or intermediate | Function modifier |
| X | Unclassified | Any |

The letter **L** can mean *light* in a readout position and *low* in a modifier position. Its place in the sequence resolves the ambiguity, which is why the ordering rules below matter.

#### Letter Ordering Rule

Succeeding letters appear in this general sequence:

1. **Readout or passive** function (for example `I`, `R`, `A`, `G`)
2. **Output or active** function (for example `C`, `S`, `T`, `V`)
3. **Function modifiers** (for example `H`, `L`, `M`)

| Tag | Reading |
| --- | --- |
| `FIC` | F flow; I indicate (readout); C control (output) |
| `FIT` | F flow; I indicate (readout); T transmit (output) |
| `LSHH` | L level; S switch (output); H, H high-high (modifiers) |
| `TAHH` | T temperature; A alarm (readout); H, H high-high (modifiers) |
| `PDAL` | P pressure; D differential (modifier); A alarm; L low |
| `FQIT` | F flow; Q totalize (modifier); I indicate; T transmit |

A common practice is to keep tags to **three or four letters**. Wherever a device performs several functions, the tag shows the most significant ones, and the remaining functions can appear in separate bubbles.

#### Alarm and Switch Levels

| Suffix Letters | Level |
| --- | --- |
| `L` | Low |
| `LL` | Low-low |
| `H` | High |
| `HH` | High-high |
| `HHH` (some projects) | High-high-high |

**Alarm versus switch:** `TAH-101` identifies a high **alarm function**, often a PLC or DCS alarm configured on the transmitter signal. `TSH-101` identifies a **switch device**, a field instrument with a discrete contact that actuates at a high temperature. The two are different devices with different I/O implications and different failure modes.

### Loop Identification

#### Loop Numbers

The loop number identifies the control or measurement loop, and every device that belongs to the loop carries it.

| Tag | Function in Loop 101 |
| --- | --- |
| `TE-101` | Sensing element (for example an RTD) |
| `TT-101` | Transmitter |
| `TIC-101` | Indicating controller (PLC function) |
| `TY-101` | Signal converter (current-to-pneumatic conversion) |
| `TV-101` | Control valve |

#### Numbering Schemes

Two schemes dominate, and the project specification chooses one.

| Scheme | Description | Example |
| --- | --- | --- |
| **Parallel numbering** | One number series is shared across all measured variables | `TT-101`, `FT-102`, `LT-103`, `PT-104` |
| **Serial numbering** | A separate series for each first letter | `TT-1`, `TT-2`, `FT-1`, `FT-2` |

Many plants use **coded numbering**, where digits embed information such as the area and sequence:

$$LoopNumber=100\,a+s$$

where $a$ is the plant area number and $s$ is the sequence within the area. Loop `214` is then the 14th loop in area 2. Other schemes encode the drawing sheet, the unit, or the system.

#### Prefixes

When the same loop number could occur in more than one unit, a prefix distinguishes them:

| Tag | Meaning |
| --- | --- |
| `10-TT-101` | Unit 10, temperature transmitter, loop 101 |
| `U20-FT-101` | Unit 20, flow transmitter, loop 101 |
| `A-LT-205` | Area A, level transmitter, loop 205 |

Prefix formats and separators are project-defined.

#### Suffix Letters

A letter after the loop number separates devices that serve the same loop:

| Tag | Meaning |
| --- | --- |
| `TE-101A`, `TE-101B` | Two sensing elements in loop 101 (for example a dual RTD) |
| `PSV-401A`, `PSV-401B` | Duty and standby relief valves |
| `FV-301A`, `FV-301B` | Two control valves in split-range |

Suffixes commonly avoid the letters **I** and **O** because they resemble the digits 1 and 0. The same reasoning leads some projects to avoid them in the function letters of user-defined codes.

### Tag Construction Procedure

```mermaid
flowchart TD
    A["Identify the device or function on the P&ID"] --> B["Choose the first letter: variable measured or initiating"]
    B --> C{"Needs a modifier: differential, ratio, totalize, safety?"}
    C -->|"Yes"| D["Add modifier letter"]
    C -->|"No"| E["Select succeeding letters"]
    D --> E
    E --> F["Order: readout, then output, then high/low/middle modifiers"]
    F --> G["Assign loop number from the project numbering scheme"]
    G --> H{"Several identical devices in the loop?"}
    H -->|"Yes"| I["Add suffix A, B, C"]
    H -->|"No"| J["No suffix"]
    I --> K{"Loop numbers repeat across units?"}
    J --> K
    K -->|"Yes"| L["Add unit or area prefix"]
    K -->|"No"| M["Final tag"]
    L --> M
    M --> N["Check uniqueness against the instrument index"]
```

### The Control Valve Naming Rule

A control valve takes the **first letter of the loop's controlled variable**, not the variable at its physical location. A valve that regulates steam flow to hold a **temperature** is tagged with the temperature letter.

**Example**

A steam valve holds the outlet temperature of a heat exchanger:

- `TT-101` measures temperature.
- `TIC-101` computes the output.
- `TV-101` is the steam valve. It is **TV** because it is a *temperature loop* valve, even though it physically regulates steam flow.

In a **cascade** arrangement, the master temperature controller `TIC-110` sends its output to the setpoint of a slave flow controller `FIC-111`. The valve now belongs to the *flow* loop and is tagged `FV-111`, because the flow controller directly drives it.

| Tag | Role |
| --- | --- |
| `TT-110` | Master measurement |
| `TIC-110` | Master controller (output is the slave setpoint) |
| `FE-111` / `FT-111` | Slave flow element and transmitter |
| `FIC-111` | Slave controller |
| `FV-111` | Control valve driven by the slave controller |

### Common Tags and Their Meaning

| Tag | Meaning | Typical Signal |
| --- | --- | --- |
| `TE-101` | Temperature element (RTD, thermocouple) | Direct sensor input or transmitter input |
| `TT-101` | Temperature transmitter | Analog input (AI) |
| `TI-102` | Temperature indicator (local gauge) | No PLC signal |
| `TIC-101` | Temperature indicating controller | PID function block |
| `TV-101` | Temperature control valve | Analog output (AO) |
| `TSHH-101` | Temperature switch, high-high | Discrete input (DI) |
| `TAH-101` | Temperature alarm, high | Software alarm |
| `PT-201` | Pressure transmitter | AI |
| `PDT-202` | Differential pressure transmitter | AI |
| `PI-203` | Pressure indicator (gauge) | None |
| `PSV-204` | Pressure safety valve | None (mechanical) |
| `PCV-205` | Pressure control valve, self-actuated regulator | None |
| `LT-301` | Level transmitter | AI |
| `LG-302` | Level gauge (sight glass) | None |
| `LSLL-303` | Level switch, low-low | DI |
| `LAH-301` | Level alarm high | Software alarm |
| `FE-401` | Flow primary element (orifice plate, vortex meter) | Part of meter |
| `FT-401` | Flow transmitter | AI |
| `FQI-401` | Flow totalizer indicator | Calculated or counter value |
| `FIC-401` | Flow indicating controller | PID function block |
| `FV-401` | Flow control valve | AO |
| `FO-402` | Restriction orifice (not a measuring orifice) | None |
| `AT-501` | Analyzer transmitter (for example pH) | AI |
| `AIT-502` | Analyzer indicating transmitter | AI |
| `ZSO-601` | Position switch, open | DI |
| `ZSC-601` | Position switch, closed | DI |
| `XV-601` | On/off valve (unclassified variable) | DO |
| `XY-601` | Solenoid or relay serving `XV-601` | DO |
| `HV-602` | Hand-operated valve | None, or limit switch DI |
| `HS-701` | Hand switch (pushbutton, selector) | DI |
| `XL-702` | Pilot light | DO |
| `SI-703` | Speed indicator | AI or pulse input |
| `SIC-703` | Speed controller | PID block to a drive |
| `II-704` | Current indicator (motor current) | AI |
| `WT-801` | Weight transmitter (load cell) | AI |
| `YA-901` | State or event alarm | Software alarm |

**Notes on specific tags**

- **`PV-101`** by the ISA convention is a **pressure control valve**. In PLC programming "PV" also means **process variable**, so the combination is a source of confusion. Keep the full tag, with the loop number, in all names and comments. Use suffixes such as `.PV` only as attribute names inside structured tags, as in `TT_101.PV`.
- **`ZSO` and `ZSC`** are widely used for open and closed limit switches, but the letters O and C in those positions are a convention that projects document in their legend. The strictly lettered ISA form uses high and low position modifiers (`ZSH`, `ZSL`), so confirm which the project uses.
- **`FE` versus `FO`**: an orifice plate used for measurement is a flow element (`FE`), while a restriction orifice used only to reduce pressure is `FO`.
- **`CV` and similar** self-actuated valves (such as `PCV`) are regulators with no external signal, so they do not appear in the PLC I/O list.
- **`FCV` versus `FV`**: some company standards tag any control valve with `CV` (for example `FCV-401`). The ISA convention reserves `CV` for self-actuated types. Confirm which the project uses.

### Combined and Multi-Function Instruments

| Situation | Tagging Practice |
| --- | --- |
| One device performs several functions | Combine letters in one tag: `PIT-101` (indicating transmitter), `FQIT-401` (totalizing indicating transmitter) |
| One device serves two variables | Use two bubbles or a combined tag such as `TR/PR-102` [Inference: notation varies by project] |
| One function spans several devices | Use one loop number across them. Each device keeps its own function letters |
| A function exists only in software | Tag it as a controller function, for example `TIC-101`, drawn in the PLC or shared-control symbol |
| A transmitter feeding a safety system and a control system | Use separate tags and loop numbers, since the two are independent instruments |

### Location, Symbols, and Signal Lines

A tag appears inside a **bubble** (or a related shape) whose form tells where the function lives and how an operator reaches it.

| Symbol | Meaning |
| --- | --- |
| Plain circle | Field-mounted discrete instrument |
| Circle with one horizontal line | Main control room or main panel, accessible to the operator |
| Circle with two horizontal lines | Auxiliary or local panel, accessible to the operator |
| Circle with a dashed line | Located behind a panel and not accessible in normal operation |
| Circle inside a square | Shared display or shared control, as in a DCS function |
| Hexagon | Computer function |
| Diamond within a square | Programmable logic controller function |
| Diamond | Interlock or logic function |

Signal lines commonly distinguish pneumatic, electrical, data-link, and capillary connections through different line styles. Edition revisions and company standards modify these shapes, so the project legend settles any uncertain reading.

### Worked Example: Tagging a Heated Tank System

#### System Description

A tank `T-120` is heated by steam through a coil. The system includes:

- A temperature loop that cascades to a steam flow loop.
- An independent high-temperature trip switch.
- A level measurement with high and low alarms and a low-low protective switch.
- An on/off isolation valve on the steam line with position feedback.
- A transfer pump with start/stop control.

#### Instrument Index

| Tag | Description | Type | Signal |
| --- | --- | --- | --- |
| `TE-110` | Tank temperature sensor | RTD Pt100 | To transmitter |
| `TT-110` | Tank temperature transmitter | 4–20 mA, 0–150 °C | AI |
| `TIC-110` | Temperature controller (master) | PLC PID function | Software |
| `TAH-110` | Temperature high alarm | Software, 85 °C | Software |
| `TSHH-110` | Temperature switch high-high (independent) | Field switch, 95 °C | DI |
| `FE-111` | Steam flow element | Vortex meter | To transmitter |
| `FT-111` | Steam flow transmitter | 4–20 mA, 0–500 kg/h | AI |
| `FIC-111` | Steam flow controller (slave) | PLC PID function | Software |
| `FV-111` | Steam control valve (fail closed) | Pneumatic, positioner | AO |
| `XV-112` | Steam isolation valve (fail closed) | On/off, solenoid | DO |
| `ZSO-112` | Steam isolation valve open limit | Limit switch | DI |
| `ZSC-112` | Steam isolation valve closed limit | Limit switch | DI |
| `LT-120` | Tank level transmitter | 4–20 mA, 0–3 m | AI |
| `LAH-120` / `LAL-120` | Level alarms high and low | Software | Software |
| `LSLL-120` | Level switch low-low (protective) | Field switch | DI |
| `P-121` | Transfer pump | Motor | Equipment tag |
| `HS-121` | Pump hand switch (local stop) | Pushbutton | DI |
| `XS-121` | Pump start/stop command | Motor starter output | DO |
| `YI-121` | Pump run feedback | Auxiliary contact | DI |

Decoded, the cascade has the master loop `110` (temperature) and the slave loop `111` (flow). The valve belongs to the slave and is `FV-111`. The independent trip `TSHH-110` shares the *measurement* loop number with the temperature loop, because it measures the same variable, and the project's separate-sensor rules may call for a different loop number to show independence.

#### Mapping Tags to PLC Variables

Most PLC platforms do not allow a hyphen in a variable name and do not allow a name to start with a digit. Common adaptations are:

| ISA Tag | PLC Symbol (example) | Rule |
| --- | --- | --- |
| `TT-110` | `TT_110` | Hyphen replaced by an underscore |
| `FIC-111` | `FIC_111` | Same |
| `10-TT-110` | `U10_TT_110` | Letter prepended because the name cannot begin with a digit |
| `PSV-204A` | `PSV_204A` | Suffix retained |

Whatever the adaptation, apply the **same rule everywhere** (PLC, HMI, historian, alarm system) so that one tag always maps to one name. The original ISA tag with its hyphens should remain in the symbol comment or a string field.

```pascal
TYPE ST_Instrument :
STRUCT
    IsaTag      : STRING[24];      // original tag, e.g. '10-TT-110'
    Description : STRING[48];
    Units       : STRING[12];      // engineering units, e.g. 'degC'
    RawMin      : INT;             // counts at 0 % (module dependent)
    RawMax      : INT;             // counts at 100 % (module dependent)
    EUMin       : REAL;
    EUMax       : REAL;
    Raw         : INT;
    PV          : REAL;
    BadQuality  : BOOL;
    AlarmH      : BOOL;
    AlarmL      : BOOL;
END_STRUCT
END_TYPE

VAR
    U10_TT_110  : ST_Instrument;   // P&ID tag 10-TT-110
    U10_FT_111  : ST_Instrument;   // P&ID tag 10-FT-111
END_VAR
```

String length syntax, symbol length limits, and permitted characters vary by platform and by the HMI or historian connected to it.

#### Instrument Index as CSV for Tool Import

Many engineering tools import tag databases from spreadsheets. A flat index might look like this:

```plaintext
Tag,Description,Loop,FirstLetter,Function,SignalType,Range,Units,PlcSymbol
10-TT-110,Tank temperature transmitter,110,T,T,AI 4-20mA,0-150,degC,U10_TT_110
10-TIC-110,Tank temperature controller,110,T,IC,Software,0-150,degC,U10_TIC_110
10-FT-111,Steam flow transmitter,111,F,T,AI 4-20mA,0-500,kg/h,U10_FT_111
10-FV-111,Steam flow control valve,111,F,V,AO 4-20mA,0-100,%,U10_FV_111
10-LSLL-120,Tank level switch low-low,120,L,SLL,DI,,,U10_LSLL_120
```

### Parsing and Validating Tags in the PLC

A tag parser can support automatic alarm grouping, HMI navigation, and report generation. The function block below splits a tag of the form `PREFIX-FUNC-LOOP` or `FUNC-LOOP` and returns the pieces. It uses the standard IEC 61131-3 string functions `LEN`, `FIND`, `LEFT`, and `MID`.

```pascal
FUNCTION_BLOCK FB_TagParse
VAR_INPUT
    Tag       : STRING[32];       // e.g. '10-TIC-101A' or 'LT-201'
END_VAR
VAR_OUTPUT
    Prefix    : STRING[8];
    Func      : STRING[8];        // functional letters
    LoopId    : STRING[12];       // loop number plus optional suffix
    FirstLtr  : STRING[1];        // measured-variable letter
    Valid     : BOOL;
END_VAR
VAR
    L         : INT;
    P1        : INT;
    P2        : INT;
    Rest      : STRING[32];
END_VAR

Prefix := '';  Func := '';  LoopId := '';  FirstLtr := '';  Valid := FALSE;

L  := LEN(Tag);
P1 := FIND(Tag, '-');                              // first hyphen, 0 if none

IF (P1 > 1) AND (P1 < L) THEN
    Rest := MID(Tag, L - P1, P1 + 1);              // everything after the first hyphen
    P2   := FIND(Rest, '-');                       // second hyphen within the remainder

    IF P2 = 0 THEN
        // No prefix: FUNC-LOOP
        Func   := LEFT(Tag, P1 - 1);
        LoopId := Rest;
    ELSIF (P2 > 1) AND (P2 < LEN(Rest)) THEN
        // With prefix: PREFIX-FUNC-LOOP
        Prefix := LEFT(Tag, P1 - 1);
        Func   := LEFT(Rest, P2 - 1);
        LoopId := MID(Rest, LEN(Rest) - P2, P2 + 1);
    END_IF;

    IF LEN(Func) > 0 THEN
        FirstLtr := LEFT(Func, 1);
        Valid    := (LEN(Func) <= 5) AND (LEN(LoopId) > 0);
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

A companion function converts the first letter into a human-readable variable name, which is useful for alarm grouping and diagnostic displays:

```pascal
FUNCTION FC_VarName : STRING[24]
VAR_INPUT
    FirstLtr : STRING[1];
END_VAR

IF    FirstLtr = 'A' THEN FC_VarName := 'Analysis';
ELSIF FirstLtr = 'F' THEN FC_VarName := 'Flow';
ELSIF FirstLtr = 'H' THEN FC_VarName := 'Hand';
ELSIF FirstLtr = 'I' THEN FC_VarName := 'Current';
ELSIF FirstLtr = 'L' THEN FC_VarName := 'Level';
ELSIF FirstLtr = 'P' THEN FC_VarName := 'Pressure';
ELSIF FirstLtr = 'S' THEN FC_VarName := 'Speed';
ELSIF FirstLtr = 'T' THEN FC_VarName := 'Temperature';
ELSIF FirstLtr = 'W' THEN FC_VarName := 'Weight';
ELSIF FirstLtr = 'X' THEN FC_VarName := 'Unclassified';
ELSIF FirstLtr = 'Y' THEN FC_VarName := 'Event or state';
ELSIF FirstLtr = 'Z' THEN FC_VarName := 'Position';
ELSE                      FC_VarName := 'User-defined or other';
END_IF;
END_FUNCTION
```

The function covers only the letters most frequently used. User-defined letters need a project-specific mapping. String-handling functions, `STRING[n]` length syntax, and case sensitivity vary by platform, and some platforms require a different string library.

**Output**

| Input `Tag` | `Prefix` | `Func` | `LoopId` | `FirstLtr` | `Valid` |
| --- | --- | --- | --- | --- | --- |
| `10-TIC-101A` | `10` | `TIC` | `101A` | `T` | TRUE |
| `LT-201` | (empty) | `LT` | `201` | `L` | TRUE |
| `U20-FSLL-305` | `U20` | `FSLL` | `305` | `F` | TRUE |
| `PSV401` | (empty) | (empty) | (empty) | (empty) | FALSE (no hyphen) |
| `TT-` | (empty) | (empty) | (empty) | (empty) | FALSE (no loop number) |

The parser checks structure only. It does not confirm that the letters form a valid combination or that the tag exists in the instrument index.

### Tagging and the Rest of the Control Project

| Project Artifact | How Tags Are Used |
| --- | --- |
| P&ID | Each bubble carries a tag, and the legend defines project conventions |
| Instrument index | One row per tag with service, range, signal, location, data sheet |
| I/O list | PLC channel assignment keyed by the tag |
| Loop diagram | Wiring from field device to PLC terminal, labeled by tag |
| Data sheets | One sheet per instrument tag |
| Cause-and-effect matrix | Causes and effects listed by tag |
| PLC program | Variable names and comments derived from tags |
| HMI and alarm database | Tag-based graphics, faceplates, alarm identifiers |
| Maintenance system | Asset records and calibration schedules keyed by tag |
| Field labeling | Physical tag plates attached to each device |

**Example: Traceability chain for one signal**

`TT-110` appears in the P&ID as a field bubble, in the instrument index with range 0–150 °C, in the I/O list as an analog input on a specific module channel, in the loop diagram with terminal numbers, in the PLC as `U10_TT_110`, on the HMI as a temperature display, and in the maintenance system with a calibration interval. A change to the transmitter range touches every one of these records, and the common tag lets each be found and updated.

### Tags Versus Other Identifiers

| Identifier | Applies To | Example |
| --- | --- | --- |
| **Instrument tag** | Instrument and control functions | `TT-101` |
| **Equipment tag** | Tanks, pumps, exchangers, vessels | `T-201`, `P-101A` |
| **Line number** | Process pipe segments | `6"-PW-1204-A1A` |
| **Electrical or MCC tag** | Motors, starters, drives | `M-101`, `MCC1-C05` |
| **I/O address** | Physical PLC channel | `%IW256` or a vendor address |
| **PLC symbol** | Programming variable | `TT_101` |
| **Cable and terminal numbers** | Wiring | `CBL-2301`, `TB5-7` |

The instrument tag identifies a **function in a loop**, and the I/O address identifies a **hardware channel**. A channel can be re-assigned during a project without changing the tag, so keep the two separate in documents and never encode the I/O address in the tag.

### Rules for Tag Quality

| Rule | Rationale |
| --- | --- |
| Every tag is **unique** within the plant or unit | Prevents ambiguity in documents and databases |
| One tag per **function or loop device**, not one per wire | Matches the standard's intent |
| **Do not reuse** a retired tag for a different device | Avoids confusing historical records |
| Use **uppercase** letters and a fixed separator | Consistent search and import |
| Avoid **spaces** and special characters | Compatibility with PLC, OPC, and historian naming |
| Keep tags **short** (commonly under about 16 to 20 characters) | Display, label, and database field limits |
| Keep **loop numbers stable** during revisions | Supports traceable change management |
| Document **user's choice** letters in the legend | Prevents divergent meanings |
| Keep tags for **safety functions** distinguishable under project rules | Supports functional safety documentation |
| Maintain the **instrument index** as the master list | One authoritative source |

**Important distinction:** a tag convention is a **documentation and identification** rule. It does not make an instrument safe or correct. Protective functions are specified and verified under a project's safety lifecycle (for example IEC 61511), and the PLC engineer takes the independence and integrity requirements from that documentation, not from the tag letters.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Assuming a generic letter table matches the project | Misread tags, because user's choice letters and `X` meanings differ |
| Tagging a control valve with its physical variable instead of its loop variable | Valve appears in the wrong loop in the index |
| Confusing `PV-101` (pressure valve) with process variable | Misnamed variables and misleading comments |
| Treating `TAH` and `TSH` as the same thing | Wrong I/O: software alarm versus hardware switch |
| Reusing a loop number across units without a prefix | Duplicate tags in the PLC and HMI |
| Encoding the I/O address or cabinet in the tag | Re-numbering when hardware changes |
| Different name transformations in PLC, HMI, and historian | Tags no longer match across systems |
| Leaving out instruments that have no electrical signal (local gauges) | Incomplete index, missing maintenance records |
| Starting a PLC symbol with a digit | Compiler error, forced renaming |
| Assuming edition-specific symbols read the same on every drawing | Misinterpretation when legacy and current editions mix |

### Troubleshooting Tag Mismatches

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| A tag on the P&ID is missing from the I/O list | Instrument not electrical, or index not updated | Compare the P&ID revision with the index revision |
| Two devices share the same tag | Duplicate loop number or missing suffix | Search the instrument index for the tag |
| HMI value does not match the PLC value | Different tag-to-name transformation or a stale import | Compare the transformation rule and the import date |
| Alarm shows under the wrong unit | Missing or wrong prefix | Inspect the tag prefix field |
| Controller acts in the wrong direction | Valve tagged under the wrong loop or wrong fail position assumed | Check the loop, valve fail position, and controller action together |
| Tag cannot be created in the PLC | Illegal characters, length, or leading digit | Review the platform's naming rules |

### Practical Workflow

1. **Obtain** the project's tagging specification, legend, and edition reference.
2. **Read** the P&ID and list every bubble, noting location and signal type.
3. **Decode** each tag (first letter, modifiers, functions, loop number, suffix, prefix).
4. **Build or verify** the instrument index against the P&ID revision.
5. **Define** the PLC naming rule (hyphen replacement, prefix for leading digits) and apply it everywhere.
6. **Create** data types and templates by device class (analog input, discrete input, valve, motor, PID loop).
7. **Generate** I/O assignment, HMI faceplates, and alarm lists from the same tag source.
8. **Verify** during loop checks that each field tag plate, I/O list row, and program tag point to the same device.
9. **Update** all records together whenever a tag changes.

**Key Points**

- Read a tag from left to right: optional prefix, first letter for the variable, then readout letters, output letters, and modifiers, followed by the loop number and suffix.
- Devices in one loop share one loop number, and a control valve takes the letter of its loop variable.
- Distinguish software alarm functions (`TAH`) from field switches (`TSH`), and self-actuated valves (`PCV`) from signal-driven valves (`PV` or `FV`).
- Use one consistent rule to convert ISA tags into PLC symbol names, and keep the original tag in a string field and a comment.
- Treat the project legend and tagging specification as the final authority, because editions and company practices differ.
- Do not encode hardware addresses in tags, and never reuse a tag for a different device.
- The tag convention supports documentation and traceability, and safety integrity comes from the safety lifecycle and the independent design of protective functions.

**Conclusion**

ISA 5.1 gives the process industries a compact, widely understood code for naming instruments and control functions. Its first-letter and succeeding-letter structure, together with the loop number, lets an engineer decode what a device measures, what it does, and which loop it belongs to. For the PLC engineer, the tag is the thread that ties together the P&ID, the instrument index, the I/O list, the program, the HMI, and the maintenance records. Consistent tag construction, disciplined revision control, and one agreed rule for mapping tags to PLC symbols prevent the mismatches that cost time at commissioning. Because editions and company conventions differ, the project legend and tagging specification determine the final reading of every tag.

**Related Topics**

- Process and Instrumentation Diagram (P&ID) reading and symbol legends
- Instrument index and I/O list preparation
- ISA-5.1 graphic symbols: bubbles, valve bodies, actuators, and signal lines
- ISA TR5.1.02 and TR5.1.03 technical reports
- Loop diagrams and wiring documentation
- Cause-and-effect matrices and interlock tagging
- Valve fail positions and controller action selection
- Alarm management and tag-based alarm design (ISA-18.2)
- User-defined data types and tag-based PLC programming
- HMI faceplate design and tag-driven navigation
- Plant-wide identification systems (for example KKS) and their relation to ISA tags
- Management of change and as-built tag documentation
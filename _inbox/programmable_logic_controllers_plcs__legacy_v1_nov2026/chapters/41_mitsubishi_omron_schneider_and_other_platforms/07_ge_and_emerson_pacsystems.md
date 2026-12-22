## GE and Emerson PACSystems


### Introduction

**PACSystems** is a family of Programmable Automation Controllers (PACs) that began under GE Fanuc and GE Intelligent Platforms and is now sold by **Emerson** (Machine Automation Solutions). The family covers the modular **RX3i**, the legacy **RX7i**, the slice-based **RSTi-EP**, the **VersaMax** I/O and controller line, and the Linux-based **CPL410** edge controller. It is programmed with **PAC Machine Edition (PME)**, formerly Proficy Machine Edition.

PACSystems is common in process, water and wastewater, power generation, oil and gas, and large machine applications. It shares an addressing model, instruction heritage, and many I/O modules with the earlier **Series 90-30** and **Series 90-70** controllers. This gives it a large installed base and well-defined migration paths.

**IEC 61131-3 refresher:** This is the international standard defining PLC programming languages (Ladder Diagram, Function Block Diagram, Structured Text, Sequential Function Chart, Instruction List) and the program organization model (programs, function blocks, functions).

**Sweep refresher:** A PLC repeatedly reads inputs, executes the user program, services communications, and writes outputs. In GE/Emerson terminology one pass of this loop is a **sweep**, and its duration is the sweep time.

**Key Points**

- PACSystems uses a **reference-table memory model** (`%I`, `%Q`, `%M`, `%R`, `%AI`, `%AQ`, `%W`, and others) combined with **symbolic variables** that can be mapped to those references.
- Part numbers, memory sizes, port counts, supported protocols, and software features vary by CPU model, firmware, and PME version. Verify against current Emerson catalogs, manuals, and release notes.
- Items tagged [Unverified] or [Inference] are version- or model-dependent, or are general guidance not tied to a specific manual.

---

### Brand and Ownership Context

| Period | Event |
| --- | --- |
| Heritage | GE Fanuc developed the Series 90-30 and Series 90-70 PLCs. They are widely installed and still supported in many plants. |
| Early 2000s | PACSystems RX7i (VME-based) and RX3i (PCI-based) were introduced under GE Fanuc and later GE Intelligent Platforms. |
| 2018 | Emerson acquired the GE Intelligent Platforms automation and controls business. The hardware line continued under the PACSystems name within Emerson Machine Automation Solutions. |
| Afterward | Emerson added new controllers (such as the CPE400 and the Linux-based CPL410), the RSTi-EP I/O line, PACMotion, and edge and IIoT software. [Unverified: exact release timeline] |

[Inference] HMI and SCADA products carrying the Proficy name (such as iFIX and CIMPLICITY) belong to a separate GE-heritage software business, while PME and PACSystems hardware are Emerson products. Verify current ownership and licensing for each product.

[Unverified] Product lifecycle status (active, mature, or discontinued) changes over time. RX7i and some older modules are generally treated as legacy. Check Emerson's lifecycle notices before specifying new equipment.

---

### Product Family Overview

| Family | Typical Role | Notes |
| --- | --- | --- |
| **RX3i** | General-purpose and high-end modular control | Universal backplane, PCI-based high-speed bus plus serial bus, wide I/O and communication module range, redundancy and safety options |
| **RX7i** | Legacy high-end | VME-based. Superseded by RX3i in most new designs [Unverified] |
| **RSTi-EP** | Slice I/O and compact CPU | DIN-rail slice I/O with network interface units, and a compact CPU variant (such as EPSCPE115) |
| **VersaMax** | Compact modular I/O and entry-level controllers | Lower-cost I/O for distributed and small systems |
| **RXi / Industrial PCs** | PC-based control and HMI | Rugged PCs for computing and visualization alongside controllers |
| **CPL410 (Edge Controller)** | Linux-based, edge computing | Runs PACSystems control logic with containerized applications (see the Edge and IIoT section) |
| **PACMotion** | Multi-axis motion | Motion controller module and drive integration |
| **Series 90-30 / 90-70** | Legacy installed base | Migration target for RX3i and RX7i |

[Unverified] Model names and capability splits among RX3i CPUs (such as CPU310/315/320/CPE305/310/330/400) vary by firmware. Confirm in the catalog.

---

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 480" width="840" height="480" role="img" aria-label="PACSystems architecture (svg_diagram)">
<title>PACSystems Architecture (svg_diagram)</title>
<rect x="0" y="0" width="840" height="480" fill="#ffffff" stroke="#999999" />
<text x="420" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">PACSystems Architecture (svg_diagram)</text>
<rect x="30" y="55" width="230" height="70" rx="6" fill="#e8f0fe" stroke="#334466" />
<text x="145" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Engineering PC</text>
<text x="145" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PAC Machine Edition (PME)</text>
<rect x="305" y="55" width="230" height="70" rx="6" fill="#fff4e0" stroke="#664422" />
<text x="420" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">SCADA / HMI / Historian</text>
<text x="420" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OPC UA / SRTP / Modbus TCP</text>
<rect x="580" y="55" width="230" height="70" rx="6" fill="#e9f7ec" stroke="#2f6a3c" />
<text x="695" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Peer PACSystems / PLCs</text>
<text x="695" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ethernet Global Data (EGD)</text>
<line x1="40" y1="170" x2="800" y2="170" stroke="#333333" stroke-width="3" />
<text x="420" y="163" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Plant Ethernet network</text>
<line x1="145" y1="125" x2="145" y2="170" stroke="#333333" stroke-width="2" />
<line x1="420" y1="125" x2="420" y2="170" stroke="#333333" stroke-width="2" />
<line x1="695" y1="125" x2="695" y2="170" stroke="#333333" stroke-width="2" />
<rect x="40" y="215" width="360" height="100" rx="6" fill="#f3e8fe" stroke="#553377" />
<text x="220" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">RX3i Rack (universal backplane)</text>
<text x="220" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Power supply + CPU + Ethernet / PROFINET modules</text>
<text x="220" y="281" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Discrete, analog, specialty I/O, expansion racks</text>
<rect x="440" y="215" width="360" height="100" rx="6" fill="#fde8e8" stroke="#773333" />
<text x="620" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">CPL410 / CPE400 / RSTi-EP CPU</text>
<text x="620" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Embedded Ethernet, PROFINET, OPC UA</text>
<text x="620" y="281" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Edge applications on the CPL410</text>
<line x1="220" y1="170" x2="220" y2="215" stroke="#333333" stroke-width="2" />
<line x1="620" y1="170" x2="620" y2="215" stroke="#333333" stroke-width="2" />
<rect x="40" y="370" width="230" height="70" rx="6" fill="#e8fafd" stroke="#2a6677" />
<text x="155" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Remote I/O</text>
<text x="155" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">RSTi-EP / VersaMax over PROFINET</text>
<rect x="305" y="370" width="230" height="70" rx="6" fill="#f5f5f5" stroke="#555555" />
<text x="420" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Drives / Motion</text>
<text x="420" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PACMotion, VFDs, servos</text>
<rect x="570" y="370" width="230" height="70" rx="6" fill="#fff9e0" stroke="#776622" />
<text x="685" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Field Devices</text>
<text x="685" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sensors, valves, motors, analyzers</text>
<line x1="150" y1="315" x2="155" y2="370" stroke="#333333" stroke-width="2" />
<line x1="300" y1="315" x2="420" y2="370" stroke="#333333" stroke-width="2" />
<line x1="620" y1="315" x2="685" y2="370" stroke="#333333" stroke-width="2" />
</svg>

---

### Hardware Architecture

#### RX3i System Components

A typical RX3i station consists of:

1. **Power supply module** (for example the IC695PSA/PSD series, in AC or 24 V DC variants). It is mounted in the first slot of the rack.
2. **CPU module.** Two families exist:
   - Rack-mounted CPUs (the CPU3xx series, for example CPU310, CPU315, CPU320).
   - Embedded-Ethernet CPUs (the CPE series, for example CPE305, CPE310, CPE330, CPE400), with onboard Ethernet ports and more features per CPU.
3. **Universal backplane** (typically 7-, 12-, or 16-slot) carrying both a PCI-based high-speed bus and a serial bus.
4. **I/O modules:** discrete, analog, temperature (RTD and thermocouple), high-speed counter, motion, and specialty modules.
5. **Communication modules:** Ethernet interface (IC695ETM001), PROFINET IO controller (IC695PNC001), PROFIBUS master (IC695PBM300), serial modules, and others. [Unverified: availability varies with CPU and firmware]
6. **Expansion racks** connected through expansion modules, with a limit on the number of racks and distance that depends on the expansion method.

**Bus concept:** The high-speed (PCI-style) bus carries newer RX3i modules at higher speed, and the serial bus carries legacy Series 90-30 I/O modules. The universal backplane lets both module types coexist in one rack. [Unverified: module compatibility lists should be checked per module]

#### RSTi-EP

RSTi-EP is a DIN-rail slice I/O system with:

- **Network interface units** (NIUs) for PROFINET, Modbus TCP, PROFIBUS, and other networks, depending on the NIU model.
- **A compact CPU** (EPSCPE115 and related variants) that runs PACSystems control logic and offers Ethernet-based communication.
- Slice modules for discrete, analog, temperature, and specialty functions.

#### CPL410 Edge Controller

The CPL410 is a Linux-based controller that runs PACSystems control logic alongside user applications. Typical features include multi-core processing, multiple Ethernet ports, OPC UA, MQTT, and containerized software support. [Unverified] Supported protocols, container tooling, and programming workflow depend on the firmware and software version.

**Key Points**

- Match the CPU type to the module set. The CPE series and rack CPUs support different communication options.
- Use the RX3i power budget tool in PME to verify that the supply can carry the configured modules.

---

### Engineering Software: PAC Machine Edition

PAC Machine Edition is the integrated engineering environment for PACSystems. It also supports the Series 90 and VersaMax families.

| Component | Purpose |
| --- | --- |
| **Logic Developer PLC** | Main programming tool for PACSystems, with hardware configuration, program editing, online monitoring, and fault viewing |
| **Navigator** | Project tree for targets, hardware configuration, logic, variables, and documentation |
| **Reference View Tables** | Monitor and modify groups of references or variables online |
| **Data Watch** | Quick online monitoring of values |
| **Ladder, FBD, ST, IL editors** | Programming languages supported by PACSystems targets [Unverified: availability varies by target type] |
| **Motion tools** | Configuration support for motion modules and drives |
| **View (HMI)** | HMI development for QuickPanel+ and related panels [Unverified: product naming and availability changed over versions] |
| **Station Manager and diagnostic tools** | Ethernet module diagnostics, CPU status, and communication statistics |

**Project hierarchy:**

```text
Project
├── Target (PACSystems RX3i)
│   ├── Hardware Configuration
│   │   ├── Main Rack (slot 0: power supply, slot 1: CPU, ...)
│   │   ├── Expansion Racks
│   │   └── Ethernet / PROFINET / Serial modules
│   ├── Logic
│   │   ├── Program Blocks (_MAIN and called blocks)
│   │   ├── Parameterized Blocks
│   │   ├── User Defined Function Blocks (UDFBs)
│   │   └── Interrupt Blocks (timed, I/O triggered)
│   ├── Variables
│   │   ├── Reference mapping (%I, %Q, %M, %R, %AI, %AQ, %W)
│   │   ├── Symbolic variables and structures
│   │   └── I/O variables
│   ├── Reference View Tables
│   └── EGD and communication configuration
├── HMI / View project (optional)
└── Documentation
```

**Key Points**

- A PACSystems project has one **target** per controller. A project may contain multiple targets.
- PME version determines which firmware versions and CPU models can be configured. Match the PME version to the firmware of the controller.

---

### Memory Model and Reference Tables

PACSystems keeps data in **reference tables**, each with a type prefix. Variables can be assigned to references (located) or left symbolic with automatic allocation.

| Reference | Type | Description |
| --- | --- | --- |
| `%I` | Bit | Discrete inputs from I/O modules |
| `%Q` | Bit | Discrete outputs to I/O modules |
| `%M` | Bit | Internal discrete memory (retentive through power cycle depending on configuration) |
| `%T` | Bit | Temporary memory (not retentive, scratch bits) |
| `%G` | Bit | Genius global data (legacy Genius network) |
| `%S`, `%SA`, `%SB`, `%SC` | Bit | System status references. `%S` is read-only, `%SA`, `%SB`, `%SC` are user-writable system memory areas |
| `%AI` | Word | Analog inputs |
| `%AQ` | Word | Analog outputs |
| `%R` | Word | Register memory (general-purpose 16-bit words) |
| `%W` | Word | Bulk word memory (large data area, on supported CPUs) |
| `%L` | Mixed | Local variables of a block (exist only while the block executes) |
| `%P` | Mixed | Program-block-local variables retained between calls (block static data) |

**Address format:** The reference letter is followed by a decimal number, usually written with five digits for most tables. For example:

| Address | Meaning |
| --- | --- |
| `%I00001` | Discrete input point 1 |
| `%Q00017` | Discrete output point 17 |
| `%R00100` | Register word 100 |
| `%AI0001` | Analog input word 1 |

[Unverified] Addresses for `%AI`, `%AQ`, and `%W` use different digit widths in some tools. The memory sizes of each table depend on the CPU model and the configured sizes.

#### Commonly Used System References

| Reference | Typical Name | Function |
| --- | --- | --- |
| `%S00001` | FST_SCN | On during the first sweep after run starts |
| `%S00003` | T_10MS | 0.01 s clock pulse (50 percent duty) |
| `%S00004` | T_100MS | 0.1 s clock pulse |
| `%S00005` | T_SEC | 1 s clock pulse |
| `%S00006` | T_MIN | 1 minute clock pulse |
| `%S00007` | ALW_ON | Always on |
| `%S00008` | ALW_OFF | Always off |

[Unverified] Confirm the exact system reference assignments against the PACSystems CPU reference manual for the target version.

#### Data Types

| Type | Description |
| --- | --- |
| `BOOL` | Single bit |
| `BYTE` / `WORD` / `DWORD` | Bit strings of 8, 16, 32 bits |
| `INT` / `UINT` / `DINT` / `UDINT` | 16-bit and 32-bit integers (signed and unsigned) |
| `REAL` / `LREAL` | 32-bit and 64-bit floating point [Unverified: LREAL support depends on CPU] |
| `STRING` | Character strings |
| `TIME` and related | Time data types supported in newer environments [Unverified] |
| Arrays and structures | User-defined structured data for variables |

**Key Points**

- A `REAL` value occupies two consecutive registers (32 bits) in `%R` or `%W`. Overlapping a `REAL` with another variable corrupts both. Plan register maps carefully.
- Reserve distinct reference ranges for external interfaces (HMI, SCADA, peer controllers) and document each range.

---

### Execution Model

#### Sweep Phases

```mermaid
flowchart TD
    A[Start of sweep] --> B[Housekeeping: update clocks, check system]
    B --> C[Input scan: read %I and %AI from I/O modules]
    C --> D[Execute program: _MAIN block and called blocks]
    D --> E[Output scan: write %Q and %AQ to I/O modules]
    E --> F[Programmer window: service engineering software]
    F --> G[Controller communications window: Ethernet and serial requests]
    G --> H[Backplane communications window: intelligent module messaging]
    H --> I[Background window: low-priority tasks]
    I --> A
```

Timed interrupt blocks and I/O interrupt blocks execute asynchronously with higher priority than the main sweep and are not shown as separate phases.

#### Sweep Modes

| Mode | Behavior |
| --- | --- |
| **Normal sweep** | The next sweep begins as soon as the previous one completes. Sweep time varies with logic and communication load. |
| **Constant sweep time** | The CPU extends each sweep to a configured time, using the spare time for windows. If the logic takes longer than the setting, an oversweep condition is raised. |
| **Constant window** | Fixed time slices for the programmer and communication windows regardless of load [Unverified: mode names vary by firmware] |

#### Sweep Time and Response Time

$$T_{sweep} = T_{housekeeping} + T_{in} + T_{logic} + T_{out} + T_{windows}$$

A conservative worst-case response for a point updated once per sweep is:

$$t_{resp} \approx t_{filter} + 2 \times T_{sweep} + t_{out}$$

**Example**

An input has a 10 ms filter, the sweep time is 12 ms, and the output module delay is 5 ms.

$$t_{resp} \approx 10 + 2 \times 12 + 5 = 39\ ms$$

[Inference] This is a planning estimate. Remote I/O over PROFINET adds the I/O update time of the network. Timed and I/O interrupt blocks respond faster than the sweep-based estimate. Verify by measurement.

#### Block Types

| Block Type | Purpose |
| --- | --- |
| **`_MAIN`** | Entry point called every sweep. All other blocks are called from it (directly or through other blocks). |
| **Program block (parameterless)** | Reusable section of logic with access to global references. |
| **Parameterized block** | Block with typed inputs, outputs, and local variables (`%L`), enabling reuse with different data. |
| **User Defined Function Block (UDFB)** | Function block with instance data, usable as multiple instances. |
| **Timed interrupt block** | Executes at a fixed period independently of the main sweep (for tight control loops). |
| **I/O interrupt block** | Executes when a hardware event occurs on an interrupt-capable input module. |

**Key Points**

- Keep `_MAIN` as a call list. Put equipment logic in blocks and UDFBs.
- Use timed interrupt blocks for PID and other algorithms that depend on a consistent sample time, and keep their execution short.

---

### Programming Languages and Instructions

PACSystems targets support Ladder Diagram, Function Block Diagram, Structured Text, and Instruction List. [Unverified: SFC availability varies by environment and version]

#### Common Instruction Groups

| Group | Examples |
| --- | --- |
| **Relay** | Normally open and closed contacts, coils, set and reset coils, positive and negative transition contacts |
| **Timers and counters** | `TMR` (on-delay, with 0.1 s, 0.01 s, or 0.001 s time bases), `ONDTR` (retentive on-delay), `OFDT` (off-delay), `UPCTR`, `DNCTR` |
| **Math** | `ADD`, `SUB`, `MUL`, `DIV`, `MOD`, `SQRT`, trigonometric and logarithmic functions |
| **Relational** | `EQ`, `NE`, `GT`, `GE`, `LT`, `LE`, `RANGE` |
| **Data move** | `MOVE`, `BLKMV` (block move), `BLKCLR`, `COMMREQ` (see below) |
| **Conversion** | `INT_TO_REAL`, `REAL_TO_INT`, `BCD` conversions, scaling functions |
| **Bit operation** | `AND`, `OR`, `XOR`, `NOT`, shift and rotate |
| **Control** | `CALL`, `DO_IO` (immediate I/O update), `MCR`, `JUMP`, `PID_ISA`, `PID_IND` |
| **Service request** | `SVC_REQ` for clock access, sweep timing, and fault table functions |

[Unverified] IEC standard timers (`TON`, `TOF`, `TP`) and counters (`CTU`, `CTD`) are available in newer PME and firmware versions. Confirm support before using them.

#### Example: Motor Seal-In (Ladder)

**Example**

```text
        START                STOP_OK                          MOTOR
       %I00001               %I00002                         %Q00001
  +-------| |----------+--------| |-----------------------------( )-----+
|                    |
|      MOTOR         |
  +-------| |----------+
         %Q00001
```

The start contact and the motor's own contact are in parallel, followed in series by the stop circuit. The stop pushbutton is wired normally closed, so `%I00002` is TRUE when the stop circuit is healthy.

**Output**

| Condition | Result |
| --- | --- |
| Start pressed and stop healthy | `%Q00001` turns on and seals in |
| Stop circuit opens | `%Q00001` turns off |
| Wire break in stop circuit | `%I00002` goes FALSE and the motor stops |

**Key Points**

- A standard stop pushbutton is not a safety function. Emergency stop and other safety functions must use certified safety hardware.

#### Example: Motor Control Block with Feedback Supervision (Structured Text)

In PME, a UDFB has its inputs, outputs, and local variables defined in a variable editor, and the logic goes in the ST editor. The listing below shows declarations and logic together for readability.

**Example**

```iecst
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    Start        : BOOL;
    StopOK       : BOOL;       // TRUE = stop circuit healthy (NC wiring)
    OverloadOK   : BOOL;       // TRUE = healthy
    RunFeedback  : BOOL;       // contactor auxiliary contact
    Reset        : BOOL;
END_VAR
VAR_OUTPUT
    Contactor    : BOOL;
    Running      : BOOL;
    Fault        : BOOL;
END_VAR
VAR
    FbTimer      : TON;        // [Unverified] IEC TON availability depends on PME/firmware
    ResetEdge    : R_TRIG;     // [Unverified] same
    Latch        : BOOL;
END_VAR

// Feedback supervision: commanded on but no feedback
FbTimer(IN := Contactor AND NOT RunFeedback, PT := T#2S);
IF FbTimer.Q OR NOT OverloadOK THEN
    Fault := TRUE;
END_IF

// Reset on rising edge, only when causes are cleared
ResetEdge(CLK := Reset);
IF ResetEdge.Q AND OverloadOK AND StopOK AND NOT FbTimer.Q THEN
    Fault := FALSE;
END_IF

// Seal-in
IF NOT StopOK OR Fault THEN
    Latch := FALSE;
ELSIF Start THEN
    Latch := TRUE;
END_IF

Contactor := Latch AND NOT Fault;
Running   := Contactor AND RunFeedback;
```

**Output**

| Condition | Result |
| --- | --- |
| Start pressed, no fault | `Contactor` latches TRUE |
| Stop circuit opens | `Contactor` drops to FALSE |
| Feedback missing for more than 2 s | `Fault` TRUE and contactor drops |
| Overload trips | `Fault` TRUE until the overload clears and a reset edge occurs |

[Inference] If IEC timers are not available on the target, replace `FbTimer` with `TMR` or `ONDTR` ladder instructions and a stored preset in a register, and use a positive transition contact for the reset edge.

#### Example: Valve State Machine

PME structured text does not necessarily support enumerated types in every version, so integer constants are used here for portability.

**Example**

```iecst
FUNCTION_BLOCK FB_Valve
VAR_INPUT
    CmdOpen      : BOOL;
    LimitOpen    : BOOL;
    LimitClosed  : BOOL;
    Reset        : BOOL;
END_VAR
VAR_OUTPUT
    DriveOpen    : BOOL;
    DriveClose   : BOOL;
    State        : INT;        // 0 Closed, 1 Opening, 2 Open, 3 Closing, 4 Fault
END_VAR
VAR
    TravelTimer  : TON;        // [Unverified] IEC TON availability
END_VAR

TravelTimer(IN := (State = 1) OR (State = 3), PT := T#10S);

CASE State OF
    0:  // Closed
        DriveOpen := FALSE; DriveClose := FALSE;
        IF CmdOpen THEN State := 1; END_IF

    1:  // Opening
        DriveOpen := TRUE; DriveClose := FALSE;
        IF LimitOpen THEN
            State := 2;
        ELSIF TravelTimer.Q THEN
            State := 4;
        END_IF

    2:  // Open
        DriveOpen := FALSE; DriveClose := FALSE;
        IF NOT CmdOpen THEN State := 3; END_IF

    3:  // Closing
        DriveOpen := FALSE; DriveClose := TRUE;
        IF LimitClosed THEN
            State := 0;
        ELSIF TravelTimer.Q THEN
            State := 4;
        END_IF

    4:  // Fault
        DriveOpen := FALSE; DriveClose := FALSE;
        IF Reset AND LimitClosed THEN State := 0; END_IF
END_CASE
```

**Output**

- Open command: `Closed → Opening → Open` when the open limit is reached.
- Command removed: `Open → Closing → Closed`.
- If travel exceeds 10 s, the valve enters `Fault` with both drives off until reset with the closed limit active.

---

### I/O Configuration

Hardware configuration in PME must match the installed hardware. For each slot:

1. Select the **module type** (catalog number).
2. Set **reference addresses** for inputs and outputs (starting address and size).
3. Configure **module parameters** such as input filter times, analog ranges (4–20 mA, 0–10 V, and so on), output default states on fault, and channel enable.
4. Configure **fault actions** and, where available, **I/O variable** names.

| Module Class | Typical Notes |
| --- | --- |
| Discrete input and output | Point density, voltage, sinking or sourcing, and fault reporting vary by module |
| Analog input and output | Channel range, scaling, and filtering are configured per channel. Raw count ranges depend on the module and configuration |
| Temperature (RTD, thermocouple) | Sensor type, units, and open-wire detection configured per channel |
| High-speed counter | Counting modes, preset and compare outputs, and input frequency limits depend on the module |
| Communication | Ethernet, PROFINET, PROFIBUS, serial, and other interface modules, with parameters configured in the module dialog |

#### Output Behavior on Stop or Fault

Outputs can be configured to **hold last state** or **go to default** values when the CPU stops or the module loses communication. Select the behavior for each module according to the safety analysis of the process.

**Key Points**

- Slot order and module types in PME must match the physical rack. A mismatch generates a fault in the I/O fault table and may block the system from running.
- Use symbolic I/O variable names where available so that rack changes do not require edits throughout the logic.

---

### Analog Scaling

Raw analog values depend on the module type and the configured range. A general linear scaling formula is:

$$y = y_{min} + \frac{x - x_{min}}{x_{max} - x_{min}} \times (y_{max} - y_{min})$$

**Example**

A 4–20 mA pressure transmitter measures 0 to 10 bar. For a module configured so that 4 mA gives a raw count of 0 and 20 mA gives 32000 (a common arrangement; verify for the module), a raw count of 8000 gives:

$$y = 0 + \frac{8000 - 0}{32000 - 0} \times (10 - 0) = 2.5\ bar$$

[Unverified] Many analog modules support a built-in scaled range and engineering units configuration, and some use signed counts or other ranges. Consult the module manual, and confirm how out-of-range and open-wire conditions are reported.

**Example**

```iecst
FUNCTION F_Scale : REAL
VAR_INPUT
    Raw     : INT;
    RawMin  : INT;
    RawMax  : INT;
    EngMin  : REAL;
    EngMax  : REAL;
END_VAR
VAR
    Span    : REAL;
    RawR    : REAL;
END_VAR

Span := INT_TO_REAL(RawMax) - INT_TO_REAL(RawMin);
IF Span = 0.0 THEN
    F_Scale := EngMin;           // avoid division by zero
    RETURN;
END_IF

// Clamp raw value to the configured range
IF Raw < RawMin THEN
    RawR := INT_TO_REAL(RawMin);
ELSIF Raw > RawMax THEN
    RawR := INT_TO_REAL(RawMax);
ELSE
    RawR := INT_TO_REAL(Raw);
END_IF

F_Scale := EngMin + ((RawR - INT_TO_REAL(RawMin)) / Span) * (EngMax - EngMin);
```

**Key Points**

- Always check for sensor failure (for example, a raw value below the 4 mA live-zero level) before using the scaled value in control.
- The built-in `SCALE` function and the module's own scaling parameters are alternatives. Pick one scaling location per signal to avoid double scaling.

---

### PID Control

PACSystems provides PID function blocks, typically **PID_ISA** (ISA-style gains) and **PID_IND** (independent gains). [Unverified: parameter names and units differ between the two blocks and by version]

The standard ISA form of the PID law is:

$$u(t) = K_p \left( e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d \frac{de(t)}{dt} \right)$$

where $e(t) = SP - PV$ is the error, $K_p$ is the proportional gain, $T_i$ is the integral time, and $T_d$ is the derivative time.

**Implementation guidance**

- Run the PID block at a **fixed sample period**. Call it from a timed interrupt block, or from a block executed at a controlled interval, since a variable sweep time disturbs the integral and derivative terms.
- Provide **anti-windup**, output limits, and manual/auto transfer with bumpless behavior.
- Scale the process variable and the output to engineering units consistently and document the ranges.
- Handle signal failure by forcing manual mode or a defined fail-safe output.

**Example: choosing the sample period**

For a process with a dominant time constant $\tau = 20\ s$, a rule of thumb places the sample period near $\tau / 10$ or faster.

$$T_s \approx \frac{20}{10} = 2\ s$$

[Inference] This is a general guideline. Fast loops (flow, pressure) need shorter periods, and the final choice depends on the process dynamics and tuning method.

---

### Communications

#### Protocol Summary

| Protocol | Typical Use | Notes |
| --- | --- | --- |
| **SRTP** (Service Request Transport Protocol) | Engineering access, HMI and SCADA drivers, peer messaging | Proprietary TCP-based protocol, TCP port 18245 [Unverified] |
| **EGD** (Ethernet Global Data) | Deterministic peer-to-peer data sharing | Producer/consumer model over UDP [Unverified: port numbers] |
| **Modbus TCP** | Third-party devices, SCADA | Server (and client on supported modules) using TCP port 502 |
| **Modbus RTU (serial)** | Meters, drives, legacy devices | Via serial communication modules or ports |
| **PROFINET IO** | Remote I/O, drives | Controller (via module or onboard on some CPUs) and device options [Unverified] |
| **PROFIBUS DP** | Legacy field devices | Master module |
| **OPC UA** | IT/OT integration | Server on supported CPUs (such as the CPE400 and CPL410), TCP port 4840 by default [Unverified: availability varies by firmware] |
| **Genius** | Legacy I/O and global data | Legacy network, used in older installations |
| **MQTT and edge protocols** | IIoT data publishing | Available on edge-oriented controllers [Unverified] |

#### Ethernet Global Data (EGD)

EGD lets controllers share blocks of data with minimal programming. One controller **produces** an **exchange** (a defined block of data) on a configured period, and other controllers **consume** it.

**Key concepts**

| Concept | Description |
| --- | --- |
| **Exchange** | A block of data from a defined source reference range, with a defined layout |
| **Producer** | Controller that sends the exchange at a configured production period |
| **Consumer** | Controller that receives the exchange and maps it to a destination reference range |
| **Addressing** | Unicast, multicast, or broadcast delivery |
| **Consumer timeout** | Time after which a missing exchange is reported as lost |
| **Exchange status** | Status words or bits indicating that data is being received and is current |

An exchange is limited in size (commonly 1400 bytes of data) so that it fits in one Ethernet frame. [Unverified: confirm for the specific module and firmware]

**Network load estimate**

For one exchange of $S$ bytes produced every $T_p$ seconds, the application payload rate is:

$$B = \frac{8 \times S}{T_p}$$

**Example**

An exchange of $S = 1400$ bytes produced every $T_p = 20\ ms$:

$$B = \frac{8 \times 1400}{0.020} = 560000\ bit/s = 560\ kbit/s$$

[Inference] Protocol headers add overhead, and the load multiplies with the number of producers. If multicast is used, configure IGMP snooping or segmentation so that multicast traffic does not flood unrelated ports.

**Key Points**

- Always monitor the consumer status of each exchange and drive a safe fallback when data goes stale.
- Keep exchange definitions identical on the producer and consumers, because mismatched layouts cause consumption errors or misinterpreted data.

#### COMM_REQ

The `COMM_REQ` function sends a **command block** to an intelligent module (such as an Ethernet interface, serial module, or the CPU's embedded port) to start a communication operation, for example a Modbus TCP client read, an SRTP channel read, or serial communication.

The command block sits in register memory and typically includes:

| Element | Purpose |
| --- | --- |
| Data block length | Number of words in the command data |
| Wait/no-wait flag | Whether the CPU waits for completion |
| Status pointer | Location where the completion status is written |
| Idle timeout and maximum communication time | Limits for starting and finishing the operation |
| Command-specific data | Command code, target address, remote register range, local register range, and so on |

[Unverified] The exact layout, command numbers, and status codes differ for each module and protocol. Consult the communications manual of the specific module.

**Usage pattern**

1. Build the command block in registers during the first sweep, or with a one-shot trigger.
2. Trigger the `COMM_REQ` on a rising edge, never continuously.
3. Check the **function block output** (command accepted) and the **status word** (operation result).
4. On error, log the code and retry after a delay with a retry limit.

```text
// [Unverified] Pseudocode. Command layout and status codes depend on module and protocol.
IF TriggerRead AND NOT BusyFlag THEN
    BusyFlag := TRUE;
    COMM_REQ(IN := TRUE, SYSID := <rack/slot>, TASK := <channel>, 
             CMD_BLOCK := %R00100);
END_IF
IF StatusWord = 1 THEN              // typically 1 means success
    BusyFlag := FALSE;
ELSIF StatusWord > 1 THEN
    ErrorCount := ErrorCount + 1;   // handle error
    BusyFlag := FALSE;
END_IF
```

#### Modbus Addressing Caution

Modbus documentation commonly uses one-based register numbering while the wire protocol uses zero-based offsets. PACSystems maps Modbus coils and registers to reference tables (for example, coils to `%Q` or `%M`, holding registers to `%R`) through server configuration. Verify the mapping and offset convention in the module manual and in the master's configuration before commissioning.

---

### Redundancy

PACSystems RX3i supports **CPU redundancy** with two synchronized CPUs, using dedicated redundancy CPUs (CRU320 family) and redundancy memory exchange modules over fiber links. [Unverified: model names and supported configurations vary by firmware]

| Concept | Description |
| --- | --- |
| **Primary / Secondary roles** | One CPU is active and controls outputs while the other tracks its state |
| **Synchronization** | Data and logic state are exchanged each sweep through the redundancy links |
| **Switchover** | The secondary takes over if the primary fails, with a defined transfer time and I/O behavior |
| **Redundant I/O options** | Remote I/O on Ethernet can be shared by both CPUs, depending on the architecture |
| **Redundancy status references** | System bits and registers report role, synchronization, and link health |

**Key Points**

- Redundancy is not just a hardware feature. Application design must define which data is synchronized, how outputs behave at switchover, and how operators are alerted to a degraded state.
- Test planned switchover, link failure, and power failure scenarios during commissioning.
- [Inference] Embedded-Ethernet CPEs and the CPL410 may use different redundancy approaches than the CRU320. Consult current Emerson documentation.

---

### Functional Safety

Emerson offers a PACSystems RX3i safety system with safety-rated CPU and I/O modules for applications requiring SIL 3 (IEC 61508) capability. [Unverified: certified configuration, module names, and standard versions]

| Concept | Description |
| --- | --- |
| **Safety and standard separation** | Safety logic is separated from the standard application, with defined data exchange between them |
| **Safety I/O** | Certified discrete and analog modules with diagnostic coverage |
| **Safety program protection** | Signatures or checksums identify the safety logic, and changes require a controlled procedure |
| **Validation** | Safety logic must be verified against the safety requirements specification and tested |

**Key Points**

- SIL or PL claims apply to the validated safety function as implemented, not merely to the use of safety hardware.
- Follow the product safety manual and applicable standards. A qualified safety engineer should review the safety concept and acceptance tests.
- Do not implement safety functions in the standard application.

---

### Motion Control

| Option | Description |
| --- | --- |
| **PACMotion multi-axis controller** | Motion controller module for coordinated multi-axis applications, integrated with the RX3i backplane and PME configuration [Unverified: model and feature set] |
| **Drive integration** | Servo and VFD drives connected over PROFINET or other networks, with PLC-side control and status words |
| **High-speed counter and pulse modules** | Simple positioning and counting tasks |

**Pulse output frequency estimate**

For stepper or servo axes driven by pulses:

$$f = \frac{v}{p} \times N_{ppr}$$

where $v$ is linear speed, $p$ is travel per motor revolution, and $N_{ppr}$ is pulses per revolution set in the drive.

**Example**

$p = 10\ mm$, $N_{ppr} = 4000$, $v = 250\ mm/s$:

$$f = \frac{250}{10} \times 4000 = 100000\ Hz = 100\ kHz$$

Confirm that the module's maximum output frequency exceeds this value with margin.

---

### Edge and IIoT Capabilities

The CPL410 and related edge-oriented products extend the PLC with computing features:

- **Linux-based runtime** that runs PACSystems control logic and application containers side by side. [Unverified: runtime architecture details]
- **PACEdge** software, a set of edge services for data collection and delivery. [Unverified: components and naming]
- **Data publishing** through OPC UA and MQTT.
- **Containerized applications** such as data transformation, visualization, or analytics tools, subject to supported container tooling. [Unverified]

**Key Points**

- Treat the control application as the highest priority. Use resource limits so that edge applications cannot starve control tasks.
- Apply the same cybersecurity hardening to containers and the Linux host as to any networked computer, and include them in patch management.

---

### Diagnostics

| Tool | Purpose |
| --- | --- |
| **CPU and module LEDs** | Power, run/stop, output enable, battery, fault, and network activity indication |
| **PLC Fault Table** | Controller-level faults (for example, watchdog, memory, configuration mismatch, constant sweep exceeded) |
| **I/O Fault Table** | Module and channel faults (loss of module, add-on module mismatch, open wire, overrange) |
| **Reference View Tables** | Monitor and force references and variables online |
| **Data Watch** | Quick monitoring of selected values |
| **Station Manager** | Ethernet module diagnostics (statistics, connections, EGD status) |
| **Sweep time display** | Current, minimum, and maximum sweep time from the controller |
| **Trace and logging tools** | Data capture for troubleshooting, depending on the tool and CPU [Unverified] |

**Key Points**

- Clear the fault tables only after reading and recording them. The cause of a stop is often visible only in the table.
- Forcing values on a live process can be hazardous. Use forcing only under a defined procedure, and track active overrides.

---

### Download, Store, and Online Changes

| Operation | Description |
| --- | --- |
| **Download** | Transfers hardware configuration, logic, and variables to the CPU, normally in stop mode |
| **Run Mode Store (RMS)** | Allows certain logic changes while the CPU runs. Changes must fit within memory and structural rules [Unverified: limits depend on CPU] |
| **Store to flash** | Writes the program and configuration to non-volatile memory so they survive a power loss |
| **Verify / Compare** | Compares the project in PME with the CPU's contents |
| **Upload** | Reads the program from the CPU. May be restricted by protection settings |
| **Memory retention** | Retentive reference ranges are preserved through power cycles, while volatile ranges are cleared |

Behavior may vary by CPU model and firmware. Always test the procedure on a non-production system before applying it to a live plant.

**Key Points**

- Download to RAM does not persist through power loss on its own. Confirm the store to non-volatile memory after commissioning.
- A hardware configuration change usually requires a stop and a full store, while some logic changes can use RMS.

---

### Cybersecurity

Emerson and the industry recommend defense in depth guided by IEC 62443. Practical measures for PACSystems:

- Segment control networks, and restrict engineering access with firewalls, VPN, or managed switches.
- Use the controller's **password and access levels** to restrict reading, writing, and configuration changes. Several protection levels exist, and an **OEM protection** feature can lock logic against viewing and modification. [Unverified: level definitions and capabilities vary by CPU and firmware]
- Disable unused services and ports (web server, FTP, SRTP, Modbus TCP, EGD, OPC UA) on each controller and communication module.
- Do not expose SRTP, Modbus TCP, or EGD to untrusted networks, since these protocols have limited or no authentication.
- Enable **secure communication features** (for example TLS for supported services and OPC UA security policies) where the CPU and firmware support them. [Unverified]
- Control physical access to USB, SD, and programming ports, and track changes with project archives.
- Keep firmware and PME updated, and review Emerson security notices.

---

### Migration

| Scenario | Notes |
| --- | --- |
| **Series 90-30 to RX3i** | A well-established path. PME can convert projects, and RX3i can host many Series 90-30 I/O modules in the universal backplane. Verify module compatibility, reference table sizes, and instruction differences. [Unverified: module compatibility list] |
| **Series 90-70 to RX7i or RX3i** | Conversion within PME with hardware replacement. Review communication modules, Genius network use, and I/O assignments. |
| **RX7i to RX3i** | Requires hardware change and configuration review. [Unverified: tooling support] |
| **VersaMax to RSTi-EP** | Conceptual mapping of I/O and network interfaces. Review addressing and parameters. |
| **Cross-vendor migration** | No automatic conversion. Rebuild from the functional specification, I/O list, and documented logic. |

Always check the PME and firmware compatibility matrix before upgrading, and keep the original project archive.

---

### Project Workflow

```mermaid
flowchart TD
    A[Define I/O list and functional specification] --> B[Select CPU, racks, and I/O modules]
    B --> C[Create PME project and target]
    C --> D[Configure hardware: slots, module parameters, network modules]
    D --> E[Define variables and reference map]
    E --> F[Write logic: _MAIN, blocks, UDFBs, interrupt blocks]
    F --> G[Configure EGD, Modbus, PROFINET, OPC UA]
    G --> H[Validate and fix errors]
    H --> I[Set IP, connect, and download]
    I --> J[Commission: monitor, tune, test fault behavior]
    J --> K[Store to flash, set protection, and archive project]
```

---

### Best Practices

1. **Standardize naming** for variables, blocks, UDFBs, and I/O with consistent prefixes.
2. **Reserve and document reference ranges** for HMI, SCADA, EGD, and peer exchanges. Keep them stable across projects.
3. **Prefer symbolic variables and UDFBs** for equipment logic, using located references only where an external system requires a fixed address.
4. **Keep `_MAIN` as a call list** and place logic in well-named blocks.
5. **Use timed interrupt blocks** for control loops that need constant sample time, and keep them short.
6. **Verify `REAL` and `DINT` register allocation** to prevent overlap in `%R` and `%W`.
7. **Handle faults explicitly**: module faults, communication loss, sensor out-of-range, EGD stale data, and feedback timeouts.
8. **Configure output behavior on stop or fault** for every output module according to the process safety analysis.
9. **Monitor sweep time** and set constant sweep time deliberately. Investigate oversweep events.
10. **Store to non-volatile memory** after commissioning and verify that the project in the CPU matches the archive.
11. **Keep safety functions on certified safety hardware**, not on standard I/O.
12. **Pin and record versions** of PME, firmware, and modules, and archive before every change.

---

### Common Issues and Troubleshooting

| Symptom | Likely Causes | Actions |
| --- | --- | --- |
| Cannot connect to the CPU | Wrong IP or subnet, firewall, wrong connection type, disabled service | Verify addressing and cabling, use the correct connection settings, and check CPU access settings |
| Download rejected or warning on version | PME version, firmware, and configured CPU version differ | Align the project target version with actual firmware and check the compatibility matrix |
| CPU in stop-fault after download | Configuration mismatch, memory size error, watchdog, or missing module | Read the PLC and I/O Fault Tables, and compare the configuration with the hardware |
| Module reported missing or mismatched | Wrong catalog number configured, slot misordered, bus or power problem | Compare PME configuration with the rack, check the power budget, and reseat or replace the module |
| Oversweep or watchdog fault | Heavy logic, large block moves, communication load, or constant sweep time too short | Measure sweep time, optimize logic, move heavy tasks, and adjust constant sweep time |
| EGD data not received | Mismatched exchange definition, multicast not forwarded, wrong IP, consumer timeout too short | Check producer and consumer configuration, verify IGMP or network setup, and monitor exchange status |
| Modbus data offset by one | Zero-based versus one-based confusion | Verify the register mapping convention in documentation and tool settings |
| Analog values wrong | Range mismatch between module configuration, wiring, and scaling, or double scaling | Verify channel configuration, wiring, and where scaling is applied |
| Retentive values lost | Value in a non-retentive range, battery depleted, or program stored incorrectly | Move the value to a retentive range, check the battery, and review the store procedure |
| `COMM_REQ` never completes | Wrong command block layout, wrong target channel, or trigger held continuously | Check the status word, command block data, and trigger logic |
| PID output unstable | Variable sample period, wrong scaling, or integral windup | Run the PID at a fixed period, verify scaling, and enable anti-windup |

---

**Conclusion**

PACSystems carries the Series 90 heritage into a modern family that spans slice I/O, modular RX3i systems, redundancy, safety, motion, and Linux-based edge control. Its reference-table memory model, sweep-based execution, block structure, and EGD-based data sharing form a distinct engineering style, supported by the PAC Machine Edition toolset. Reliable results depend on matching software, firmware, and hardware versions, structuring logic into reusable blocks, managing reference ranges and communication exchanges deliberately, handling faults explicitly, and following current Emerson documentation for the specific CPU and firmware in use.

**Related Topics**

- PAC Machine Edition project structure, UDFBs, and parameterized blocks
- Reference table memory planning and symbolic variable mapping
- Ethernet Global Data design, multicast tuning, and exchange status handling
- COMM_REQ programming for Modbus TCP, SRTP, and serial channels
- PROFINET IO configuration for RX3i and RSTi-EP
- RX3i CPU redundancy design and switchover testing
- PACSystems safety application development and validation
- PID control tuning and timed interrupt block design
- PACMotion configuration and drive integration
- CPL410 edge computing, OPC UA, and MQTT integration
- Migration from Series 90-30 and 90-70 to RX3i
- IEC 62443 cybersecurity hardening for PACSystems networks
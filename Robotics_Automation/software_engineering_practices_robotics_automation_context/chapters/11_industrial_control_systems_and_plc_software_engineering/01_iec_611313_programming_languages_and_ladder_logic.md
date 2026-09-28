## IEC 61131-3 Programming Languages and Ladder Logic


### Overview

IEC 61131-3 is the international standard defining programming languages, software model, and execution semantics for programmable logic controllers (PLCs). It standardizes five programming languages sharing a common software architecture (POUs, data types, variable declarations) so logic written for one vendor's platform is conceptually portable, even though vendor-specific extensions still limit true source-level portability across platforms.

### The Five IEC 61131-3 Languages

| Language | Type | Typical Use Case |
| --- | --- | --- |
| Ladder Diagram (LD) | Graphical | Relay-replacement logic, discrete I/O, interlocks |
| Function Block Diagram (FBD) | Graphical | Signal-flow/process control, reusable function blocks |
| Sequential Function Chart (SFC) | Graphical | Sequential/state-based process control |
| Structured Text (ST) | Textual | Complex algorithms, math, string/array handling |
| Instruction List (IL) | Textual | Low-level, assembly-like (deprecated in IEC 61131-3:2013) |

[Unverified] IL was formally removed from the third edition of the standard (2013) though many legacy controllers and toolchains still support it for backward compatibility.

### Common Software Model

All five languages operate on a shared architecture defined by the standard:

- **Program Organization Units (POUs)**: Programs, Function Blocks, and Functions — the reusable units of logic.
- **Variable declarations**: strongly typed (`BOOL`, `INT`, `REAL`, `TIME`, `STRING`, arrays, structures), with defined scope (`VAR`, `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT`, `VAR_GLOBAL`).
- **Configuration/Resource/Task model**: defines how programs are mapped onto physical controller resources and scheduled (cyclic, event-driven, or interrupt-driven tasks).
- **Scan cycle execution**: most PLCs execute in a repeating scan cycle — read inputs, execute logic, write outputs — rather than continuously, which shapes how all five languages behave at runtime.

### Ladder Diagram (LD)

#### Concept

Ladder Diagram graphically mimics relay control circuits: two vertical "rails" represent power, and horizontal "rungs" contain contacts (inputs) and coils (outputs) connected between them. A rung's coil energizes when the logical path of contacts from left rail to coil is "closed" (true).

#### Core Elements

- **Normally Open (NO) contact** `—| |—`: passes power when the associated variable is `TRUE`.
- **Normally Closed (NC) contact** `—|/|—`: passes power when the associated variable is `FALSE`.
- **Output coil** `—( )—`: sets the associated variable `TRUE` when its rung logic evaluates true, `FALSE` otherwise.
- **Set/Reset coils** `—(S)—` / `—(R)—`: latch a variable `TRUE` or `FALSE` persistently, independent of rung re-evaluation each scan.
- **Function blocks embedded on rungs**: timers (`TON`, `TOF`), counters (`CTU`, `CTD`), and custom function blocks can be placed inline.

#### Example: Motor Start/Stop with Seal-In (Latching)

```mermaid
flowchart LR
    subgraph Rung1["Ladder Rung 1 (svg_diagram omitted - text label)"]
        direction LR
        L1["| Left Rail |"] --> Start["Start_PB (NO)"]
        Start --> Stop["Stop_PB (NC)"]
        Stop --> Coil["Motor_Run (Coil)"]
        Coil --> R1["| Right Rail |"]
        SealIn["Motor_Run (NO, parallel to Start_PB)"]
    end
```

Equivalent logical expression:

$$Motor\_Run = (Start\_PB \lor Motor\_Run) \land \lnot Stop\_PB$$

This is the canonical **seal-in circuit**: pressing `Start_PB` energizes `Motor_Run`; a parallel contact using `Motor_Run` itself then "seals in" the coil so it remains energized after the start button is released, until `Stop_PB` (normally closed) breaks the circuit.

#### Timers and Counters in Ladder Logic

- **TON (Timer On-Delay)**: output becomes `TRUE` only after the input has been `TRUE` continuously for a preset duration.
- **TOF (Timer Off-Delay)**: output stays `TRUE` for a preset duration after the input goes `FALSE`.
- **CTU (Count Up)** / **CTD (Count Down)**: increment/decrement a counter on each rising edge of the count input, with a done bit when the preset is reached.

```mermaid
flowchart LR
    A["Sensor_Active (NO contact)"] --> T["TON: PT=T#5s"]
    T -- "Q (after 5s delay)" --> C["Conveyor_Enable (Coil)"]
```

### Function Block Diagram (FBD)

FBD represents logic as interconnected blocks with inputs and outputs, resembling signal-flow diagrams. It is well suited to continuous/process control and to composing reusable function blocks (PID controllers, scaling blocks, filters).

```mermaid
flowchart LR
    SP["Setpoint (REAL)"] --> PID["PID Function Block"]
    PV["Process_Value (REAL)"] --> PID
    PID -- "Output (REAL)" --> AO["Analog_Output"]
```

### Sequential Function Chart (SFC)

SFC models processes as a sequence of **steps** and **transitions**, well suited to batch processes and state-machine-like sequencing.

- **Step**: represents a state; contains associated actions (using LD, FBD, or ST) executed while the step is active.
- **Transition**: a boolean condition that, when true, moves the active state from the current step to the next.
- **Divergence/convergence**: supports both selective (OR) and simultaneous (AND) branching for parallel or alternative process paths.

```mermaid
flowchart TD
    S0["Step0: Idle"] -->|"Start_Cmd = TRUE"| S1["Step1: Fill_Tank"]
    S1 -->|"Level >= Setpoint"| S2["Step2: Heat"]
    S2 -->|"Temp >= Target"| S3["Step3: Drain"]
    S3 -->|"Level <= Empty"| S0
```

### Structured Text (ST)

ST is a high-level, Pascal-like textual language suited to complex algorithms, mathematical expressions, string/array manipulation, and conditional logic that is cumbersome to express graphically.

```pascal
FUNCTION_BLOCK FB_TankFill
VAR_INPUT
    StartCmd : BOOL;
    Level    : REAL;
    HighSP   : REAL;
END_VAR
VAR_OUTPUT
    FillValveOpen : BOOL;
    AlarmHighLevel : BOOL;
END_VAR
VAR
    State : INT := 0;
END_VAR

CASE State OF
    0: // Idle
        IF StartCmd THEN
            FillValveOpen := TRUE;
            State := 1;
        END_IF;
    1: // Filling
        IF Level >= HighSP THEN
            FillValveOpen := FALSE;
            State := 0;
        END_IF;
        IF Level > (HighSP * 1.1) THEN
            AlarmHighLevel := TRUE;
        END_IF;
END_CASE;
```

- **Key Points**
  - ST supports standard control-flow constructs: `IF/ELSIF/ELSE`, `CASE`, `FOR`, `WHILE`, `REPEAT`.
  - ST is typically the language of choice when logic requires nested conditionals, iteration over arrays, or floating-point math that would be unwieldy in ladder form.
  - Because it is textual, ST is generally more amenable to version control diffing than the graphical languages, though tool-specific export formats (e.g., XML-based project files) can still complicate plain-text diffing.

### Instruction List (IL) — Legacy Context

IL is a low-level, accumulator-based textual language resembling assembly:

```plaintext
LD    Start_PB
OR    Motor_Run
ANDN  Stop_PB
ST    Motor_Run
```

[Unverified] IL is formally deprecated in the 2013 edition of IEC 61131-3, and new development is discouraged in favor of ST or the graphical languages; it remains relevant primarily for maintaining legacy programs on older controllers.

### Choosing a Language for a Given Task

- **Key Points**
  - **Ladder Diagram**: best for discrete interlocking logic, safety circuits, and contexts where maintenance technicians with electrical/relay backgrounds must read and troubleshoot the code.
  - **Function Block Diagram**: best for continuous/analog control loops and reusable, composable control elements.
  - **Sequential Function Chart**: best for batch processes and multi-stage sequences with clear discrete states.
  - **Structured Text**: best for complex calculations, data manipulation, and algorithmic logic.
  - Many industrial projects mix languages: SFC for top-level sequencing, with ST or LD implementing the logic inside individual steps/actions — this is an explicitly supported pattern under the standard's POU model, not a workaround.

### Execution Semantics and the Scan Cycle

Regardless of language, most PLC runtimes execute a **cyclic scan**:

1. **Input scan**: read physical/network inputs into the local process image.
2. **Program execution**: evaluate the program logic (in whichever IEC 61131-3 language(s)) against the process image.
3. **Output scan**: write the resulting process image values to physical/network outputs.
4. **Housekeeping**: communications servicing, diagnostics, watchdog reset.

This cycle repeats continuously, with scan time behavior that may vary by controller model, program size, and I/O configuration — a factor that affects timer accuracy and responsiveness and should be validated on the target platform rather than assumed from datasheet nominal values.

```mermaid
flowchart LR
    A["Read Inputs"] --> B["Execute Program Logic"]
    B --> C["Write Outputs"]
    C --> D["Housekeeping / Comms"]
    D --> A
```

### Portability and Vendor Considerations

While IEC 61131-3 standardizes language syntax and the software model, full source portability across vendors (Siemens, Rockwell, Schneider, Beckhoff, CODESYS-based platforms, etc.) is not guaranteed in practice, because:

- Vendors implement differing subsets of standard library function blocks.
- Proprietary extensions and vendor-specific data types are common.
- Project file formats are generally not standardized, even where the underlying language syntax is.

[Inference] Projects intended for multi-vendor deployment often standardize on a CODESYS-based toolchain (used by many third-party PLC vendors) specifically to improve portability, though this remains a design choice rather than a guarantee enforced by the IEC standard itself.

### Related Topics

- PLC Scan Cycle Timing and Determinism
- Function Blocks and Reusable POU Design Patterns
- Safety PLCs and IEC 61508 / IEC 62061 Functional Safety
- CODESYS and Vendor-Specific PLC Toolchains
- OPC UA Integration with PLC Control Systems
- SCADA and HMI Integration with IEC 61131-3 Controllers
- Version Control Strategies for Graphical PLC Programs
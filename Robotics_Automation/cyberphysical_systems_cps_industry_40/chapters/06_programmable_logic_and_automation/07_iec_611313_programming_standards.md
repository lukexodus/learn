## IEC 61131-3 Programming Standards


### Overview

IEC 61131-3 is the international standard that defines the programming languages, software architecture, and semantic model for Programmable Logic Controllers, published by the International Electrotechnical Commission as part of the broader IEC 61131 series covering PLC standards. It is the foundational software standard underpinning most industrial PLC programming environments used across Cyber-Physical Systems today, defining not just syntax for five distinct programming languages but also the shared data model, program organization structure, and execution semantics that allow those languages to interoperate within a single controller project.

### The Five IEC 61131-3 Languages

IEC 61131-3 defines five standardized programming languages, split between graphical and textual representations, allowing engineers to select the language best suited to a given control task while working within a common underlying execution model.

#### Graphical Languages

- **Ladder Diagram (LD)**: Relay-schematic-style graphical language using contacts, coils, and rungs; suited to discrete/Boolean interlocking logic.
- **Function Block Diagram (FBD)**: Graphical language representing logic as interconnected function blocks with signal-flow lines between inputs and outputs; suited to continuous/process control and signal processing chains.
- **Sequential Function Chart (SFC)**: Graphical state-machine/flowchart-style language representing control as a sequence of steps and transitions; suited to batch processes and sequential operations.

#### Textual Languages

- **Structured Text (ST)**: Pascal-like high-level textual language; suited to complex algorithms, math, string/array handling, and conditional logic.
- **Instruction List (IL)**: Low-level, assembly-like textual language; largely deprecated in the current edition of the standard and increasingly unsupported in modern tooling in favor of ST.

```mermaid
flowchart TD
    A[IEC 61131-3 Standard] --> B[Graphical Languages]
    A --> C[Textual Languages]
    B --> D[Ladder Diagram - LD]
    B --> E[Function Block Diagram - FBD]
    B --> F[Sequential Function Chart - SFC]
    C --> G[Structured Text - ST]
    C --> H[Instruction List - IL, deprecated]
    D --> I[Shared Execution Model:<br/>Common data types, POUs, scan cycle]
    E --> I
    F --> I
    G --> I
    H --> I
```

### Program Organization Units (POUs)

IEC 61131-3 structures all control logic into **Program Organization Units (POUs)**, the fundamental modular building blocks of a controller project, regardless of which language is used to write them:

- **Programs**: The top-level executable unit, containing the main control logic called by the runtime system each scan cycle.
- **Function Blocks (FBs)**: Reusable, instantiable logic units with **persistent internal state** (their own memory that retains values between calls) and named inputs/outputs — analogous to a class/object instance in general-purpose programming. A timer (TON) is a canonical example of a standard function block.
- **Functions (FUNs)**: Reusable logic units with **no persistent internal state** — given the same inputs, a function always produces the same outputs, analogous to a pure function in general-purpose programming (e.g., a mathematical calculation or unit conversion).

This POU model is what allows Ladder Logic rungs to call a Structured Text-written function block, or an SFC step to invoke FBD logic, all within the same project — a key practical benefit of the standard's unified architecture.

### Standard Data Types

IEC 61131-3 defines a standardized set of elementary data types, ensuring portability of logic and consistent behavior across compliant platforms:

| Category | Data Types | Description |
| --- | --- | --- |
| **Boolean** | `BOOL` | Single bit, TRUE/FALSE |
| **Integer** | `SINT`, `INT`, `DINT`, `LINT` (and unsigned `USINT`, `UINT`, `UDINT`, `ULINT`) | Signed/unsigned integers of varying bit width (8/16/32/64-bit) |
| **Floating point** | `REAL`, `LREAL` | Single (32-bit) and double (64-bit) precision floating point |
| **Time** | `TIME`, `DATE`, `TIME_OF_DAY`, `DATE_AND_TIME` | Time duration and calendar/clock values |
| **String** | `STRING`, `WSTRING` | Character strings (WSTRING for wide/Unicode character support) |
| **Bit strings** | `BYTE`, `WORD`, `DWORD`, `LWORD` | Fixed-width bit patterns (8/16/32/64-bit) |

Derived types build on these elementary types: **Arrays** (indexed collections of a single type), **Structures** (`STRUCT`, grouping multiple named fields of different types, analogous to a C struct), and **Enumerations** (named sets of discrete values), giving IEC 61131-3 programs data-modeling capability comparable to conventional structured programming languages.

### Variable Declaration and Scope

IEC 61131-3 defines standardized keywords for variable scope and storage class, used consistently across all five languages:



```
VAR
    LocalVariable : INT;              (* local to this POU *)
END_VAR

VAR_INPUT
    InputValue : REAL;                (* input parameter to a function/FB *)
END_VAR

VAR_OUTPUT
    OutputResult : BOOL;              (* output parameter from a function/FB *)
END_VAR

VAR_IN_OUT
    SharedBuffer : ARRAY[0..9] OF INT; (* passed by reference, modifiable *)
END_VAR

VAR_GLOBAL
    SystemStatus : WORD;              (* accessible across all POUs in the project *)
END_VAR

VAR_EXTERNAL
    SystemStatus : WORD;              (* references a VAR_GLOBAL declared elsewhere *)
END_VAR
```

This variable scoping model is consistent across Ladder, FBD, ST, and SFC, allowing a variable declared once to be referenced correctly regardless of which language accesses it within the project.

### Function Block Instantiation Example (Structured Text)

Function blocks must be **instantiated** (declared as named instances) before use, since each instance maintains its own independent internal state:



```
VAR
    MotorStartTimer : TON;      (* instance of standard TON function block *)
    ConveyorRunning : BOOL;
    StartCommand : BOOL;
END_VAR

MotorStartTimer(IN := StartCommand, PT := T#3s);
ConveyorRunning := MotorStartTimer.Q;
```

Here, `MotorStartTimer` is a distinct instance of the standard `TON` (Timer On-Delay) function block; a separate instance (e.g., `PumpStartTimer`) would maintain entirely independent timing state, illustrating the object-like instantiation model central to IEC 61131-3 function blocks.

### Sequential Function Chart (SFC) Structure

SFC represents control as **steps** (states) connected by **transitions** (conditions that must be true to move to the next step), with **actions** associated with each step defining what the controller does while in that state:

```mermaid
flowchart TD
    S0([Step: Idle]) -->|Transition: StartButton = TRUE| S1([Step: Fill])
    S1 -->|Transition: LevelSensor >= Setpoint| S2([Step: Mix])
    S2 -->|Transition: MixTimer.Q = TRUE| S3([Step: Drain])
    S3 -->|Transition: LevelSensor <= 0| S0
```

Each step can have associated action blocks (often written in ST or LD) that execute while that step is active, and SFC supports parallel branches (simultaneous sequences) and alternative branches (selection between sequences), making it well suited to modeling complex batch process sequencing that would be unwieldy to express directly in Ladder Logic or pure ST.

### Function Block Diagram (FBD) Example

FBD represents logic as a graphical network of connected blocks, with signal flow typically left to right:



```
[Sensor1]---+
|--[AND]---[Timer TON, PT=2s]---[Output: Alarm]
[Sensor2]---+
```

This describes: if both `Sensor1` AND `Sensor2` are true continuously for 2 seconds, `Alarm` activates — a structure commonly used for analog signal processing chains and continuous control logic where FBD's graphical signal-flow representation maps intuitively to the underlying process instrumentation diagram.

### Key Points

- IEC 61131-3 languages compile to and execute within the **same underlying PLC scan-cycle model** (input scan, program execution, output scan, housekeeping), so the choice of language affects program authoring, not the deterministic execution semantics of the controller.
- The **POU model (Programs, Function Blocks, Functions)** is the standard's key architectural contribution, enabling modular, reusable control code and mixed-language projects within a single controller — a program written primarily in Ladder Logic can call a Structured Text function block without friction.
- **Function Blocks maintain persistent state between scan cycles** (e.g., a timer's elapsed time), while **Functions do not** — this distinction is fundamental to correctly modeling stateful versus stateless control logic.
- Despite being an international standard, IEC 61131-3 implementations vary by vendor: [Inference] most major vendors (Rockwell, Siemens, Schneider Electric, Beckhoff, CODESYS-based platforms) implement the core standard but add proprietary extensions, instruction sets, or IDE-specific syntax variations, so code portability between vendor platforms is often limited in practice despite the shared standard, and specific compatibility should be verified against target platform documentation.
- **CODESYS** is a widely adopted, vendor-independent IEC 61131-3 development environment licensed to numerous PLC hardware manufacturers, and represents one of the most standards-compliant implementations commonly referenced in the industry, though vendors using it may still add platform-specific extensions.
- Newer editions and related standards continue to extend the base standard — for example, **IEC 61131-3 Edition 3** incorporated object-oriented programming extensions (classes, inheritance, methods) for platforms that support them, extending beyond the traditional POU model toward more conventional software engineering paradigms. [Inference] Adoption of these object-oriented extensions varies significantly by vendor and platform maturity, so their availability should be verified against the specific target development environment.

### Language Selection Guidance

| Task Characteristic | Recommended Language |
| --- | --- |
| Discrete interlocking, relay-logic replacement | Ladder Diagram (LD) |
| Continuous signal processing, standard control loops | Function Block Diagram (FBD) |
| Batch/sequential process with distinct states | Sequential Function Chart (SFC) |
| Complex math, string handling, algorithms | Structured Text (ST) |
| Legacy low-level logic (largely avoided in new development) | Instruction List (IL) |

### Conclusion

IEC 61131-3 provides the foundational software architecture and multi-language programming model underlying most modern PLC-based control in Cyber-Physical Systems, defining five distinct languages (Ladder Diagram, Function Block Diagram, Sequential Function Chart, Structured Text, and the largely deprecated Instruction List) unified by a common data type system, variable scoping model, and Program Organization Unit (Program/Function Block/Function) architecture. This shared foundation allows engineers to select the language best suited to each control task while maintaining interoperability within a single controller project, and continues to evolve — notably through object-oriented extensions in later editions — to meet the growing complexity demands of modern industrial automation.

**Related Topics**

- Ladder Logic and Structured Text programming in depth
- Sequential Function Chart (SFC) design patterns for batch processes
- CODESYS development environment and vendor implementations
- Object-oriented extensions in IEC 61131-3 Edition 3
- Function block library design and reusable control modules
- PLC scan cycle and deterministic execution timing
- Version control and software engineering practices for PLC code
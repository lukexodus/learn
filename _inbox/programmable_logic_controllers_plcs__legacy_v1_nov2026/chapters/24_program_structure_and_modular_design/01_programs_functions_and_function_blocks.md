## Programs, Functions, and Function Blocks


### Introduction

IEC 61131-3 is the international standard that defines the programming languages and software model for PLCs. It organizes all user code into **Program Organization Units (POUs)**. The three classic POU types are:

- **Program**: the top-level unit that a task schedules for cyclic or event-driven execution.
- **Function**: a stateless, reusable calculation that returns a result.
- **Function Block (FB)**: a stateful, instantiable unit that keeps data between calls.

Choosing the right POU type determines how reusable, testable, deterministic, and maintainable a control application is. This topic covers each type, its syntax, its rules, vendor mappings, a worked example, and design guidance.

### POU Fundamentals

#### Structure of a POU

Every POU has two parts:

1. **Declaration part**: the variable sections (inputs, outputs, locals, constants) that define the POU's interface and data.
2. **Body**: the executable logic, written in one of the IEC languages: Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Sequential Function Chart (SFC), or Instruction List (IL, deprecated in the third edition).

A plain-text outline of the generic shape:

```pascal
POU_KEYWORD  Name [: ReturnType]
    (* declaration part: VAR_INPUT, VAR_OUTPUT, VAR, ... *)
    (* body: LD / FBD / ST / SFC *)
END_POU_KEYWORD
```

#### Scan Cycle Refresher

A PLC repeatedly executes a **scan cycle**: read physical inputs into the process image, execute the scheduled programs, then write the process image to physical outputs. A **task** (cyclic, event, or freewheeling) is the scheduler object that decides when programs execute. Programs, and the Functions and Function Blocks they call, run inside this cycle.

#### Variable Sections

| Section | Meaning | Program | Function | Function Block |
| --- | --- | --- | --- | --- |
| `VAR_INPUT` | Input passed by value into the POU | Yes | Yes | Yes |
| `VAR_OUTPUT` | Output produced by the POU | Yes | Third edition only (in addition to the return value) | Yes |
| `VAR_IN_OUT` | Input and output passed by reference | Yes | Yes | Yes |
| `VAR` | Local variable | Static (persists across scans) | Temporary (re-initialized on every call) | Static (persists in the instance) |
| `VAR_TEMP` | Temporary, re-initialized on every execution | Yes | Not needed, because `VAR` is already temporary | Yes |
| `VAR_EXTERNAL` | Reference to a `VAR_GLOBAL` | Yes | `CONSTANT` only (per the standard) | Yes |
| `RETAIN` / `PERSISTENT` modifier | Value survives warm restart or power cycle | Yes | Not applicable | Yes |

**Key Points**

- A **qualifier** such as `CONSTANT` or `RETAIN` is attached after the section keyword, for example `VAR RETAIN ... END_VAR`.
- Direct-address locations (`AT %IX0.0`) are restricted by the standard to programs, resources, and configurations. A common practice is to map I/O in the program and pass values into Functions and Function Blocks as parameters. Vendor implementations may be more permissive.
- Variable behavior at cold start versus warm start (initial values versus retained values) depends on the `RETAIN` and `PERSISTENT` qualifiers and on the controller. Check the target platform's documentation.

### Programs

#### Definition

A **Program** is the highest-level POU. It can hold its own static data and run logic on every execution. It is **instantiated in a resource** (a processing unit within a configuration) and **associated with a task** that controls when it runs. A program behaves like a Function Block with exactly one instance, created at configuration time, whose memory persists for the controller's lifetime.

#### Characteristics

- Has persistent internal data (`VAR` retains its value from one scan to the next).
- Supports `VAR_INPUT`, `VAR_OUTPUT`, and `VAR_IN_OUT`. In practice, programs are often self-contained and communicate through global variables.
- May declare Function Block instances as local variables.
- May own direct-address I/O mappings and use global variables via `VAR_EXTERNAL`.
- Is scheduled by a task, not called directly by user logic in the strict standard model. Many vendor platforms let one program call another, and some let function blocks call programs. [Inference] This is vendor-dependent, so verify on the target platform.

#### Syntax

```pascal
PROGRAM PRG_Main
VAR_EXTERNAL
    iStartButton : BOOL;
    qLamp        : BOOL;
END_VAR
VAR
    lampLatched : BOOL;       (* static: persists between scans *)
    scanCounter : UDINT;      (* static *)
END_VAR

scanCounter := scanCounter + 1;

IF iStartButton THEN
    lampLatched := TRUE;
END_IF;

qLamp := lampLatched;
END_PROGRAM
```

#### Configuration, Resource, and Task Association

A program becomes executable once it is instantiated and bound to a task. Most IDEs generate this binding through a task-configuration editor. The textual form of the standard is:

```pascal
CONFIGURATION PLC_Config
    RESOURCE CPU1 ON PLC
        VAR_GLOBAL
            iStartButton AT %IX0.0 : BOOL;
            qLamp        AT %QX0.0 : BOOL;
        END_VAR

        TASK FastTask (INTERVAL := T#10ms,  PRIORITY := 1);
        TASK SlowTask (INTERVAL := T#100ms, PRIORITY := 5);

        PROGRAM InstMain   WITH FastTask : PRG_Main;
        PROGRAM InstReport WITH SlowTask : PRG_Reporting;
    END_RESOURCE
END_CONFIGURATION
```

| Task type | Trigger | Typical use |
| --- | --- | --- |
| Cyclic | Fixed `INTERVAL` | Control loops, sequencing, I/O handling |
| Event-driven | Rising edge of a BOOL variable | Reaction to a specific signal |
| Freewheeling | Re-run as soon as the previous run ends | Low-priority background work |

**Key Points**

- Each program instance has its own memory. Two instances of the same program type in different tasks are independent.
- Task priority and interval choices affect determinism and jitter. Behavior varies by controller.

### Functions

#### Definition

A **Function** is a POU that, when executed with the same input values, produces the same result. It has **no internal state**, so it cannot remember anything between calls. It is invoked by name and returns a value assigned to its own name.

#### Characteristics

- Local `VAR` variables are **temporary**. They are initialized on every call and discarded afterward.
- The function name acts as the return variable. The function must assign to it for a defined result.
- A function may call other functions. It **cannot instantiate or call Function Blocks**, because Function Blocks carry state.
- Per the standard, a function may read global data only through `VAR_EXTERNAL CONSTANT`. It should not modify global state, which keeps it free of side effects.
- Recursion is not required by the standard, and many platforms disallow it or limit it. This is vendor-dependent.
- In Ladder and FBD, a function may expose the optional **EN** (enable) input and **ENO** (enable out) output.

#### Syntax

```pascal
FUNCTION FC_ScaleLinear : REAL
VAR_INPUT
    rawValue : INT;
    rawMin   : INT  := 0;
    rawMax   : INT  := 27648;
    engMin   : REAL := 0.0;
    engMax   : REAL := 100.0;
END_VAR
VAR
    span : REAL;
END_VAR

span := INT_TO_REAL(rawMax - rawMin);

IF span = 0.0 THEN
    FC_ScaleLinear := engMin;   (* guard against division by zero *)
ELSE
    FC_ScaleLinear := engMin + (INT_TO_REAL(rawValue - rawMin) * (engMax - engMin)) / span;
END_IF;
END_FUNCTION
```

The function implements linear scaling:

$$y = y_{min} + \frac{(x - x_{min})\,(y_{max} - y_{min})}{x_{max} - x_{min}}$$

where $x$ is the raw input, $x_{min}$ and $x_{max}$ are the raw limits, and $y$ is the engineering-unit result. With the default parameters, $x = 13824$ gives $y = 50.0$.

#### Calling a Function

```pascal
(* Formal call: parameters named; unspecified inputs take their defaults *)
level := FC_ScaleLinear(rawValue := iTankRaw);

(* Formal call overriding defaults *)
temp := FC_ScaleLinear(rawValue := iTempRaw, engMin := -50.0, engMax := 150.0);

(* Non-formal call: positional, in declaration order *)
temp := FC_ScaleLinear(iTempRaw, 0, 27648, -50.0, 150.0);
```

**Key Points**

- For a function, an input omitted from a formal call takes its **declared default value**.
- Formal calls are self-documenting and robust against interface changes. They are preferred over positional calls.

#### Standard Functions

The standard provides a library of built-in functions grouped by category:

| Category | Examples |
| --- | --- |
| Type conversion | `INT_TO_REAL`, `REAL_TO_INT`, `BOOL_TO_INT`, `TIME_TO_DINT` |
| Numerical | `ABS`, `SQRT`, `LN`, `LOG`, `EXP`, `SIN`, `COS`, `TAN` |
| Arithmetic | `ADD`, `SUB`, `MUL`, `DIV`, `MOD`, `EXPT`, `MOVE` |
| Bit shift and bitwise | `SHL`, `SHR`, `ROL`, `ROR`, `AND`, `OR`, `XOR`, `NOT` |
| Selection | `SEL`, `MAX`, `MIN`, `LIMIT`, `MUX` |
| Comparison | `GT`, `GE`, `EQ`, `LE`, `LT`, `NE` |
| String | `LEN`, `LEFT`, `RIGHT`, `MID`, `CONCAT`, `INSERT`, `DELETE`, `REPLACE`, `FIND` |
| Date and time | `ADD_TIME`, `SUB_TIME`, `CONCAT_DATE_TOD` |

Standard functions are typically **overloaded** across the generic data types (`ANY_NUM`, `ANY_INT`, `ANY_BIT`, and so on). Some are **extensible**, meaning the number of inputs can be increased, for example `ADD(a, b, c, d)`.

#### EN/ENO in Graphical Languages

In LD and FBD, a function or function block can carry:

- `EN`: if FALSE, the body is not executed.
- `ENO`: set TRUE when execution completes without error, FALSE otherwise. It can be chained to the next block.

Support for EN/ENO on user-defined POUs is implementation-dependent.

### Function Blocks

#### Definition

A **Function Block (FB)** is a POU that combines a **reusable algorithm** with **its own persistent data**. It is a *type*. To use it, the programmer declares one or more **instances** (variables of that FB type). Each instance has its own copy of all internal and output variables.

#### Characteristics

- Retains all `VAR` and `VAR_OUTPUT` values between calls, per instance.
- Supports `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT`, `VAR`, `VAR_TEMP`, and `VAR_EXTERNAL`.
- May call Functions and other Function Blocks. Nested FB instances are declared as local variables.
- Executes only when its instance is **called**. An uncalled instance does not run its logic.
- Outputs of an instance can be read from outside by dot notation: `instanceName.outputName`.

#### Standard Function Blocks

| FB | Purpose | Key interface |
| --- | --- | --- |
| `TON` | On-delay timer | `IN`, `PT` → `Q`, `ET` |
| `TOF` | Off-delay timer | `IN`, `PT` → `Q`, `ET` |
| `TP` | Pulse timer | `IN`, `PT` → `Q`, `ET` |
| `CTU` | Count up | `CU`, `R`, `PV` → `Q`, `CV` |
| `CTD` | Count down | `CD`, `LD`, `PV` → `Q`, `CV` |
| `CTUD` | Count up/down | `CU`, `CD`, `R`, `LD`, `PV` → `QU`, `QD`, `CV` |
| `R_TRIG` | Rising-edge detect | `CLK` → `Q` |
| `F_TRIG` | Falling-edge detect | `CLK` → `Q` |
| `SR` | Set-dominant latch | `S1`, `R` → `Q1` |
| `RS` | Reset-dominant latch | `S`, `R1` → `Q1` |

Each timer and counter instance owns its elapsed time or count. Two separate `TON` instances never interfere.

#### Defining a Function Block

```pascal
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    cmdStart        : BOOL;              (* start request, edge-triggered *)
    stopHealthy     : BOOL;              (* TRUE while the normally-closed stop circuit is intact *)
    permissive      : BOOL := TRUE;      (* upstream interlock; default permits start *)
    feedbackRun     : BOOL;              (* contactor/drive running feedback *)
    faultReset      : BOOL;              (* reset request, edge-triggered *)
    feedbackTimeout : TIME := T#3s;      (* max time allowed without feedback *)
END_VAR
VAR_OUTPUT
    runCmd  : BOOL;                      (* command to the starter *)
    running : BOOL;                      (* commanded and confirmed *)
    fault   : BOOL;                      (* latched feedback fault *)
END_VAR
VAR
    runLatch   : BOOL;
    rtStart    : R_TRIG;                 (* nested standard FB instance *)
    rtReset    : R_TRIG;
    tonFeedback: TON;
END_VAR

rtStart(CLK := cmdStart);
rtReset(CLK := faultReset);

(* Fault reset *)
IF rtReset.Q AND fault THEN
    fault := FALSE;
END_IF;

(* Seal-in run latch *)
IF NOT stopHealthy OR NOT permissive OR fault THEN
    runLatch := FALSE;
ELSIF rtStart.Q THEN
    runLatch := TRUE;
END_IF;

(* Feedback supervision *)
tonFeedback(IN := runLatch AND NOT feedbackRun, PT := feedbackTimeout);
IF tonFeedback.Q THEN
    fault    := TRUE;
    runLatch := FALSE;
END_IF;

runCmd  := runLatch;
running := runLatch AND feedbackRun;
END_FUNCTION_BLOCK
```

#### Instantiating and Calling

```pascal
VAR
    mtrFeed : FB_Motor;                  (* instance 1: own memory *)
    mtrBelt : FB_Motor;                  (* instance 2: own memory *)
    mtrBank : ARRAY[1..4] OF FB_Motor;   (* array of instances *)
END_VAR

(* Formal call: ':=' maps inputs, '=>' captures outputs *)
mtrBelt(cmdStart := iStartBelt,
        stopHealthy := iStopBeltOk,
        feedbackRun := iFbBelt,
        faultReset := iResetBtn,
        feedbackTimeout := T#5s,
        runCmd => qBelt);

(* Reading an output after the call *)
IF mtrBelt.fault THEN
    alarmActive := TRUE;
END_IF;
```

**Key Points**

- For an FB instance, an input omitted from a call **retains its previous value** (or its initial value if never set). It does not revert to the default as it does for a function.
- Every instance must be called each scan for time-based or edge-based internals to behave correctly. Calling an instance only inside an `IF` branch freezes its internal state while the branch is inactive. Timer behavior under conditional calling is implementation-dependent, so avoid it.
- An instance may be passed as `VAR_IN_OUT`, so another POU can operate on it by reference. Passing an instance as `VAR_INPUT` is supported by some platforms and by the third edition. Verify on the target.

#### `VAR_IN_OUT` Behavior

`VAR_IN_OUT` passes a reference. The callee reads and modifies the caller's variable directly, with no copy. It must be connected to a variable (never a literal, constant, or expression), and it is typically used for large structures, arrays, and FB instances.

```pascal
FUNCTION_BLOCK FB_Filter
VAR_IN_OUT
    samples : ARRAY[0..9] OF REAL;       (* modified in place *)
END_VAR
VAR_OUTPUT
    average : REAL;
END_VAR
VAR
    i   : INT;
    sum : REAL;
END_VAR

sum := 0.0;
FOR i := 0 TO 9 DO
    sum := sum + samples[i];
END_FOR;
average := sum / 10.0;
END_FUNCTION_BLOCK
```

### Comparison of the Three POU Types

| Attribute | Program | Function | Function Block |
| --- | --- | --- | --- |
| Internal state between calls | Yes (single instance) | No | Yes (per instance) |
| How it is used | Instantiated in a resource, scheduled by a task | Called by name | Declared as a variable, then called |
| Number of instances | One per program instance in the configuration | Not applicable | As many as declared |
| Return value | None | One return value (plus optional outputs in the third edition) | Outputs read via `instance.output` |
| Can call Functions | Yes | Yes | Yes |
| Can call Function Blocks | Yes | No | Yes (nested instances) |
| Can use direct addresses (`AT %I...`) | Yes | No | Generally no (standard); vendor-dependent |
| Global data access | Yes | Read-only (`CONSTANT`), per the standard | Yes (`VAR_EXTERNAL`) |
| Typical use | Orchestration of a machine or area | Pure computation, conversion, scaling | Reusable devices, controllers, timers, state machines |

### Call Rules and Hierarchy

The permitted call relationships form a strict hierarchy: a POU may only call units that cannot hold state that it cannot own.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img" aria-labelledby="svgTitle">
<title id="svgTitle">POU Call Hierarchy (svg_diagram)</title>
<rect x="0" y="0" width="760" height="440" rx="8" fill="#ffffff" stroke="#cbd5e1" />
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Task, Program, Function Block, and Function Relationships (svg_diagram)</text>
<rect x="230" y="50" width="300" height="44" rx="6" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="380" y="77" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#0f172a">TASK MainTask (cyclic, 20 ms)</text>
<line x1="380" y1="94" x2="380" y2="122" stroke="#334155" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="170" y="124" width="420" height="56" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="380" y="148" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">PROGRAM PRG_Conveyor</text>
<text x="380" y="166" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">single instance, static data, owns I/O mapping</text>
<line x1="290" y1="180" x2="135" y2="236" stroke="#334155" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="380" y1="180" x2="375" y2="236" stroke="#334155" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="470" y1="180" x2="620" y2="236" stroke="#334155" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="30" y="238" width="210" height="60" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="135" y="262" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">FB instance mtrFeed</text>
<text x="135" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">type FB_Motor, own memory</text>
<rect x="270" y="238" width="210" height="60" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="375" y="262" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">FB instance mtrBelt</text>
<text x="375" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">type FB_Motor, own memory</text>
<rect x="510" y="238" width="220" height="60" rx="6" fill="#fce7f3" stroke="#be185d" stroke-width="1.5" />
<text x="620" y="262" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#0f172a">FUNCTION FC_ScaleLinear</text>
<text x="620" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">no memory, returns REAL</text>
<line x1="135" y1="298" x2="135" y2="336" stroke="#334155" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="375" y1="298" x2="375" y2="336" stroke="#334155" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="620" y1="298" x2="620" y2="336" stroke="#334155" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="30" y="338" width="210" height="48" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="135" y="359" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">Nested TON tonFeedback</text>
<text x="135" y="376" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">R_TRIG rtStart, rtReset</text>
<rect x="270" y="338" width="210" height="48" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="375" y="359" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">Nested TON tonFeedback</text>
<text x="375" y="376" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">R_TRIG rtStart, rtReset</text>
<rect x="510" y="338" width="220" height="48" rx="6" fill="#fce7f3" stroke="#be185d" stroke-width="1.5" stroke-dasharray="5,3" />
<text x="620" y="359" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">Calls other FUNCTIONs only</text>
<text x="620" y="376" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">(no FB instances allowed)</text>
<text x="380" y="418" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#334155">Arrows: schedules, instantiates, or calls. Yellow: stateful. Pink: stateless.</text>
</svg>

The same call rules as a flowchart:

```mermaid
flowchart TD
    CFG["Configuration / Resource / Task"] -->|"schedules"| PRG["Program"]
    PRG -->|"instantiates and calls"| FB["Function Block instance"]
    PRG -->|"calls"| FUN["Function"]
    FB -->|"instantiates and calls"| FB2["Nested Function Block instance"]
    FB -->|"calls"| FUN
    FUN -->|"calls"| FUN2["Other Function"]
    FUN -.->|"cannot call"| FBX["Any Function Block instance"]
```

### Parameter Passing and Call Semantics

| Mechanism | Declared as | Semantics | Notes |
| --- | --- | --- | --- |
| By value (in) | `VAR_INPUT` | A copy is made on entry | The callee cannot alter the caller's variable |
| By value (out) | `VAR_OUTPUT` | The value is copied back or read after the call | Read from outside as `instance.output` |
| By reference | `VAR_IN_OUT` | The callee works on the caller's variable | Must be connected to a variable; no literals |
| Return value | Function name | A single value returned | Function only |

**Formal versus non-formal calls**

- **Formal**: `Name(param := value, ...)` uses named parameters in any order. It is less error-prone and preferred.
- **Non-formal**: `Name(v1, v2, ...)` uses positional values in declaration order. It breaks silently if the interface changes. FB calls in the non-formal style are supported by the standard but are discouraged.

**Unspecified inputs**

| POU type | Input omitted from call |
| --- | --- |
| Function | Takes the declared default or initial value |
| Function Block | Keeps its previous value (the initial value on the first call) |

### Calling Style in Each Language

The same Function Block call in different IEC languages (descriptions of the graphical forms are textual):

```pascal
(* Structured Text *)
tonDelay(IN := iSensor, PT := T#2s);
qOutput := tonDelay.Q;
```

```text
Ladder Diagram (textual description):
  Rung 1: [ iSensor ]----[ TON  tonDelay, PT = T#2s ]----( qOutput := tonDelay.Q )

Function Block Diagram (textual description):
  iSensor ──► IN  ┌────────┐
  T#2s    ──► PT  │  TON   │ Q ──► qOutput
                  │tonDelay│ ET ──► (unconnected)
                  └────────┘
```

In graphical languages, the instance name appears above the block. In SFC, actions and transitions can call Functions and invoke FB instances declared in the owning POU. Support details vary by platform.

### Vendor Implementation Mapping

The terms differ by vendor. The following mapping is approximate, and exact capabilities depend on the product and firmware or software version.

| Platform | Program-level unit | Function equivalent | Function Block equivalent | Notes |
| --- | --- | --- | --- | --- |
| CODESYS and CODESYS-based runtimes | `PROGRAM` (PRG) | `FUNCTION` (FUN) | `FUNCTION_BLOCK` (FB) | Closest to the standard; supports third-edition OOP features |
| Beckhoff TwinCAT 3 | `PROGRAM` | `FUNCTION` | `FUNCTION_BLOCK` | Adds `METHOD`, `PROPERTY`, `INTERFACE`, and `FB_init` |
| Siemens TIA Portal (S7-1200/1500) | Organization Block (OB) | Function (FC) | Function Block (FB) with instance data block or multi-instance | FC can read and write global DBs, so it need not be side-effect-free. FC has `Temp` memory only |
| Rockwell Studio 5000 Logix Designer | Program within a Task, containing Routines | Closest: routine with parameters (`JSR`) or an instruction | Add-On Instruction (AOI) | No native user-defined stateless function type [Inference]; verify per version |
| Mitsubishi GX Works3 | Program | Function (FUN) | Function Block (FB) | IEC-style POUs alongside label-based programming |
| Schneider Control Expert | Section/Task | Elementary or user function | Derived Function Block (DFB) | Machine Expert variants are CODESYS-based |

**Key Points**

- Siemens FBs hold their instance data in an **instance data block** or as a **multi-instance** inside a parent FB's `Static` section.
- Rockwell's Add-On Instructions provide stateful encapsulation with parameters and local tags, which makes them conceptually similar to Function Blocks.
- Terminology and limits (number of parameters, nesting depth, recursion) differ across vendors. Treat vendor manuals as authoritative for the target controller.

### Object-Oriented Extensions (Third Edition)

IEC 61131-3 Edition 3 extends Function Blocks with object-oriented features, available where the platform implements them:

- **Methods**: functions attached to an FB, with access to its instance data.
- **Inheritance**: `FUNCTION_BLOCK FB_Child EXTENDS FB_Parent`.
- **Interfaces**: `INTERFACE` definitions implemented via `IMPLEMENTS`, enabling polymorphism.
- **Access specifiers**: `PUBLIC`, `PRIVATE`, `PROTECTED`, `INTERNAL`.
- **Classes**: similar to Function Blocks, but with no body logic and only methods.

```pascal
INTERFACE I_Actuator
    METHOD Enable : BOOL
    END_METHOD
END_INTERFACE

FUNCTION_BLOCK FB_Valve IMPLEMENTS I_Actuator
VAR
    enabled : BOOL;
END_VAR

METHOD Enable : BOOL
    enabled := TRUE;
    Enable := enabled;
END_METHOD
END_FUNCTION_BLOCK
```

Support for these features varies by vendor and version.

### Worked Example: Two-Conveyor Line with Scaled Level Signal

The system consists of a **belt conveyor** and a **feed conveyor**. The feed may run only while the belt is confirmed running (interlock). Each motor has a start edge, a normally-closed stop circuit, a run-feedback timeout, and a fault reset. A tank level analog input (0–27648 raw) is scaled to a percentage.

**Example**

Global I/O mapping (resource-level `VAR_GLOBAL`):

```pascal
VAR_GLOBAL
    iStartFeed  AT %IX0.0 : BOOL;
    iStopFeedOk AT %IX0.1 : BOOL;   (* TRUE = stop circuit healthy *)
    iFbFeed     AT %IX0.2 : BOOL;
    iStartBelt  AT %IX0.3 : BOOL;
    iStopBeltOk AT %IX0.4 : BOOL;
    iFbBelt     AT %IX0.5 : BOOL;
    iResetBtn   AT %IX0.6 : BOOL;
    iTankRaw    AT %IW64  : INT;
    qFeed       AT %QX0.0 : BOOL;
    qBelt       AT %QX0.1 : BOOL;
    qFault      AT %QX0.2 : BOOL;
END_VAR
```

Function (stateless scaling) as defined in the Functions section: `FC_ScaleLinear`.

Function Block (stateful motor logic) as defined in the Function Blocks section: `FB_Motor`.

Program (orchestration):

```pascal
PROGRAM PRG_Conveyor
VAR_EXTERNAL
    iStartFeed, iStopFeedOk, iFbFeed : BOOL;
    iStartBelt, iStopBeltOk, iFbBelt : BOOL;
    iResetBtn                        : BOOL;
    iTankRaw                         : INT;
    qFeed, qBelt, qFault             : BOOL;
END_VAR
VAR
    mtrBelt      : FB_Motor;
    mtrFeed      : FB_Motor;
    tankLevelPct : REAL;
END_VAR

(* Belt is called first so the feed sees this scan's belt state *)
mtrBelt(cmdStart        := iStartBelt,
        stopHealthy     := iStopBeltOk,
        feedbackRun     := iFbBelt,
        faultReset      := iResetBtn,
        feedbackTimeout := T#5s);

mtrFeed(cmdStart        := iStartFeed,
        stopHealthy     := iStopFeedOk,
        permissive      := mtrBelt.running,
        feedbackRun     := iFbFeed,
        faultReset      := iResetBtn,
        feedbackTimeout := T#3s);

qBelt  := mtrBelt.runCmd;
qFeed  := mtrFeed.runCmd;
qFault := mtrBelt.fault OR mtrFeed.fault;

tankLevelPct := FC_ScaleLinear(rawValue := iTankRaw);
END_PROGRAM
```

**Output**

Expected behavior for a scripted sequence (a 20 ms task; timeout events can lag by up to one scan period):

| Time (s) | Event | `mtrBelt.runCmd` | `mtrBelt.running` | `mtrFeed.runCmd` | `mtrFeed.running` | `qFault` |
| --- | --- | --- | --- | --- | --- | --- |
| 0.0 | Stop circuits healthy, no commands | FALSE | FALSE | FALSE | FALSE | FALSE |
| 1.0 | Feed start pulse (belt not running) | FALSE | FALSE | FALSE | FALSE | FALSE |
| 2.0 | Belt start pulse | TRUE | FALSE | FALSE | FALSE | FALSE |
| 2.4 | Belt feedback arrives | TRUE | TRUE | FALSE | FALSE | FALSE |
| 3.0 | Feed start pulse (belt confirmed running) | TRUE | TRUE | TRUE | FALSE | FALSE |
| 3.3 | Feed feedback arrives | TRUE | TRUE | TRUE | TRUE | FALSE |
| 6.0 | Belt stop pressed | FALSE | FALSE | FALSE | FALSE | FALSE |
| 10.0 | Belt stop released (healthy again) | FALSE | FALSE | FALSE | FALSE | FALSE |
| 11.0 | Belt start pulse, feedback never arrives | TRUE | FALSE | FALSE | FALSE | FALSE |
| about 16.0 | Belt feedback timeout (5 s) expires | FALSE | FALSE | FALSE | FALSE | TRUE |
| 18.0 | Reset pulse | FALSE | FALSE | FALSE | FALSE | FALSE |

At 6.0 s, both conveyors drop in the same scan. The belt is called first, so its `running` output is already FALSE when the feed evaluates `permissive`. If the call order were reversed, the feed would stop one scan later. [Inference] The one-scan lag follows from the sequential execution model and the observed ordering of calls, so confirm it on the target runtime.

For the analog scaling, `iTankRaw = 13824` yields `tankLevelPct = 50.0`, and `iTankRaw = 6912` yields `tankLevelPct = 25.0`.

### Choosing the Right POU Type

```mermaid
flowchart TD
    A["New piece of logic"] --> B{"Must remember values between scans?"}
    B -- "No" --> C{"Pure computation from inputs to a result?"}
    C -- "Yes" --> F["Use a FUNCTION"]
    C -- "No, needs side effects or I/O" --> P["Use a PROGRAM or an FB"]
    B -- "Yes" --> D{"Needed as multiple independent copies?"}
    D -- "Yes" --> FB["Use a FUNCTION_BLOCK"]
    D -- "No, single top-level unit scheduled by a task" --> PR["Use a PROGRAM"]
```

#### Design Guidelines

- **Single responsibility**: each POU does one job (scale a signal, control one motor, sequence one machine).
- **Functions for pure logic**: scaling, conversions, checksums, and formulas belong in Functions. They are trivially unit-testable because output depends only on input.
- **Function Blocks per equipment item**: instantiate one FB per motor, valve, drive, or PID loop, so every device keeps its own state, alarms, and timers.
- **Programs as orchestrators**: the program maps I/O, calls FB instances in a deliberate order, and applies cross-device interlocks. It should hold minimal device-level logic.
- **Explicit interfaces over globals**: pass data through `VAR_INPUT`, `VAR_OUTPUT`, and `VAR_IN_OUT` rather than hidden global reads. This keeps POUs portable and testable.
- **Safe defaults**: give inputs that act as enables or permissives a default that fails safe for the application.
- **Call-order awareness**: order calls so that producers execute before consumers within a scan, or accept the one-scan delay consciously.
- **Naming conventions**: consistent prefixes (for example `PRG_`, `FC_`, `FB_`) and instance-name prefixes make code readable. Consistency matters more than the specific scheme.
- **Scan-time budget**: unbounded loops (`WHILE`, `REPEAT`) and large array operations inside POUs can extend scan time. Bound them. Impact on scan time depends on the controller.
- **Library packaging**: group reusable Functions and FBs into versioned libraries with documented interfaces.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Putting an edge detector or timer logic inside a Function | A function has no memory, so edge or elapsed time cannot persist | Use an FB (or `R_TRIG`/`TON` instances in the caller) |
| Calling an FB instance only inside an `IF` | Internal timers or edges do not update while skipped | Call every scan; gate with inputs |
| Reusing one FB instance for two different devices | State from one device corrupts the other | One instance per device |
| Writing the same output variable from multiple POUs | Last writer wins, causing unpredictable behavior | One owner per output; arbitrate in a single place |
| Not assigning the function's return value on every path | Return value is undefined | Assign on all branches; initialize at the start |
| Assuming omitted FB inputs revert to defaults | Stale values persist | Always pass inputs explicitly, or reset them intentionally |
| Hidden dependence on global variables in a Function | Not reusable or testable; may violate the standard | Pass values as inputs |
| Recursion in Functions | Not guaranteed by the standard; may be rejected or risk stack overflow | Use iterative algorithms |
| Mixing I/O addressing inside deeply nested FBs | Hard to reuse, and often disallowed | Map I/O in the program, pass signals as parameters |
| Calling order ignored for interlocks | One-scan lag in dependent logic | Call producers first, or document the lag |

### Testing and Documentation

- **Functions**: test with table-driven cases (inputs → expected return), including boundary values (zero span, minimum, maximum, out-of-range).
- **Function Blocks**: drive inputs over many scans and assert outputs and internal state at specific scans. Include power-up, fault-reset, and timeout scenarios.
- **Programs**: use simulation or a test harness to force input signals and verify the output patterns.
- **Documentation**: comment each interface variable's purpose, units, and valid range. Record version and change history on reusable library POUs.

**Conclusion**

Programs, Functions, and Function Blocks are the three building blocks of IEC 61131-3 software. Programs are scheduled top-level units that map I/O and orchestrate. Functions are stateless, deterministic calculations. Function Blocks combine an algorithm with per-instance memory, which makes them the right vehicle for reusable stateful behavior such as timers, device controllers, and state machines. Respecting the call rules (programs call FBs and Functions, FBs call FBs and Functions, Functions call only Functions) and using clear parameter interfaces yields modular, testable, and maintainable PLC code. Vendor platforms implement these concepts with different names and varying extensions, so confirm specifics against the target controller's documentation.

**Related Topics**

- Variable scopes, global variable lists, and `VAR_EXTERNAL`
- Task configuration, priorities, and scan-time analysis
- Data types, structures (`STRUCT`), enumerations, and arrays used in POU interfaces
- State machines implemented in Function Blocks and in SFC
- Methods, properties, interfaces, and inheritance in the third edition
- Add-On Instructions (Rockwell) and instance data blocks (Siemens)
- Edge detection, timers, and counters in depth
- PLC library design, versioning, and reuse
- Error handling with EN/ENO and status outputs
- Unit testing and simulation of POUs
- Retentive memory and start-up behavior (cold versus warm start)
- Naming conventions and coding standards for PLC projects
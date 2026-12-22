## Program Organization Units


### Overview

A **Program Organization Unit (POU)** is the smallest independently declarable, reusable, and callable software element of a PLC user program in the IEC 61131-3 programming model. POUs are the building blocks from which a control application is assembled. A POU is declared once, as a type, and then called or instantiated wherever it is needed.

The standard defines three classic POU types:

- **Function:** a stateless unit that computes a result from its inputs.
- **Function Block (FB):** a unit with persistent internal data, instantiated once per use.
- **Program:** a top-level unit that is deployed and scheduled through the standard's software model.

The third edition of the standard added **object-oriented extensions**: classes, methods, and interfaces. Function blocks can also own methods and inherit from other function blocks.

**Refresher: the software model.** In IEC 61131-3, a **configuration** is the complete control software for one controller system. It contains **resources** (processing facilities such as CPUs). A resource runs **tasks** (periodic or event-triggered scheduling elements), and tasks execute **program instances**. POUs are the code that these program instances contain and call.

**Disclaimer:** Support for individual POU features differs by vendor, tool, runtime, and edition. Examples include object-oriented extensions, recursion, access to global variables from functions, instantiation rules for programs, and constructor-like initialization. Behavior stated as implementer-specific should be verified against the documentation for the specific platform and firmware.

### POU Types at a Glance

| POU type | Internal state kept between calls | Instantiated? | Can be called by | Can call | Typical use |
| --- | --- | --- | --- | --- | --- |
| **Function** | No | No (called directly) | Functions, function blocks, programs, methods | Other functions | Math, conversion, scaling, string handling, pure computations |
| **Function Block** | Yes (instance data) | Yes (declared as a variable of the FB type) | Function blocks, programs, methods (through the instance) | Functions, other FB instances | Devices, controllers, state machines, timers, counters |
| **Program** | Yes | Yes (instance created in a resource or configuration) | Tasks (scheduled by the runtime) | Functions, FB instances | Top-level logic of a task |
| **Class** (third edition) | Yes | Yes | Through instances and methods | Functions, FB instances, other methods | Object-oriented data and behavior without a free-running body |
| **Method** (third edition) | Uses the owner's data plus its own temporaries | Part of an FB or class | The owning instance | Functions, other methods | Operations of an object |
| **Interface** (third edition) | None (prototypes only) | No (referenced through variables) | Not directly callable | Not applicable | Contract that FBs or classes implement |

```mermaid
flowchart TD
    TSK["TASK: schedules program instances"]
    PRG["PROGRAM instance"]
    FB1["FUNCTION BLOCK instance"]
    FB2["FUNCTION BLOCK instance (nested)"]
    FUN1["FUNCTION"]
    FUN2["FUNCTION"]
    CLS["CLASS or FB with METHODS"]
    IFC["INTERFACE: method prototypes"]

    TSK --> PRG
    PRG --> FB1
    PRG --> FUN1
    PRG --> CLS
    FB1 --> FB2
    FB1 --> FUN2
    FB2 --> FUN2
    FUN1 --> FUN2
    CLS -. "implements" .-> IFC
    FB1 -. "may implement" .-> IFC
```

**Key Points**

- Calls flow **downward**: programs call function blocks and functions, function blocks call functions and other function block instances, and functions call only other functions.
- A function cannot instantiate or call a function block, because a function has no memory in which to hold the instance data.
- Function blocks and programs are the only classic POU types that **remember** values between executions.

### Structure of a POU Declaration

Every POU has the same three-part layout.

1. **Header:** the POU keyword, its name, and (for a function) the return data type.
2. **Declaration part:** variable sections that define the POU's interface and its internal data.
3. **Body:** the executable logic, written in a standard language.

```pascal
FUNCTION_BLOCK FB_Example          (* header *)
VAR_INPUT                          (* declaration part *)
    Enable : BOOL;
END_VAR
VAR_OUTPUT
    Active : BOOL;
END_VAR

Active := Enable;                  (* body, here in Structured Text *)
END_FUNCTION_BLOCK
```

#### Languages Available for POU Bodies

| Language | Functions | Function blocks | Programs |
| --- | --- | --- | --- |
| Ladder Diagram (LD) | Yes | Yes | Yes |
| Function Block Diagram (FBD) | Yes | Yes | Yes |
| Structured Text (ST) | Yes | Yes | Yes |
| Sequential Function Chart (SFC) | No (needs state) | Yes | Yes |
| Instruction List (IL) | Where supported by the tool and edition | Where supported | Where supported |

[Inference: the status of Instruction List differs between editions (older editions include it and later ones deprecate or remove it). Check the edition of the standard and the tool documentation for current availability.]

**Key Points**

- Each POU has **one body language** (a POU body is not a mixture, although a project mixes languages freely across POUs).
- An SFC body also contains **actions and transitions**, each written in a standard language.
- A POU in one language can call a POU written in any other language.

### Variable Sections

Variable sections define a POU's interface and its internal data. Interface sections form the parameters seen by callers.

| Section | Direction / role | Allowed in | Notes |
| --- | --- | --- | --- |
| `VAR_INPUT` | Value passed into the POU | Function, FB, program, method | Passed by value (a copy). The POU should not assign to it |
| `VAR_OUTPUT` | Value returned from the POU | Function (extra outputs), FB, program, method | The function's primary result is the function name itself |
| `VAR_IN_OUT` | Variable passed by reference | Function, FB, program, method | The caller must supply a variable. It cannot be a literal or a constant |
| `VAR` | Internal data | All | Persistent in an FB or program. In a function it is temporary and exists only during the call |
| `VAR_TEMP` | Temporary data | FB, program, method | Re-initialized on every execution |
| `VAR_EXTERNAL` | Reference to a global variable | Function (constants only), FB, program | Must match the global's name and type |
| `VAR_GLOBAL` | Global declaration | Resource, configuration | Not declared in a function or FB |
| `VAR_ACCESS` | Externally visible path | Configuration | For communication partners |

**Qualifiers** that modify a section or variable:

| Qualifier | Meaning |
| --- | --- |
| `CONSTANT` | Value cannot be modified after initialization |
| `RETAIN` | Value kept across a warm restart |
| `NON_RETAIN` | Value reinitialized at restart |
| `PERSISTENT` | Value kept across more events such as download. Support and semantics vary [Inference] |
| `R_EDGE`, `F_EDGE` | Applied to a `VAR_INPUT` of an FB or function to give the input implicit edge detection |

#### Initial Values and Located Variables

- Initial values use `:=` in the declaration (for example `Limit : INT := 100;`).
- Fully located variables (those tied to physical or memory addresses with `AT %...`) are normally declared in **programs, resources, and configurations**. Functions and function blocks receive I/O data through their parameters, which keeps them reusable. [Inference: some tools relax this rule, so check the platform documentation.]

**Key Points**

- Declare every variable that matters with an explicit initial value, since the default for each data type is implementation-defined only where unspecified, and explicit values avoid ambiguity.
- Use `VAR_IN_OUT` for large structures and arrays to avoid copying them on each call.
- Use `CONSTANT` for fixed parameters to document intent and prevent accidental modification.

### Functions

A **function** has no internal state. Its result depends only on its inputs (and on constants it references). If the same inputs are supplied, the same result comes back, which makes functions simple to test.

**Characteristics**

- The return value is assigned to the **function's own name** inside the body.
- Functions can have several inputs, and the third-edition and later forms allow additional `VAR_OUTPUT` values.
- Local `VAR` variables exist only during the call and do not keep their values.
- A function does not instantiate function blocks or call program and FB instances.
- A function does not write global variables, and it should avoid side effects. [Inference: tools differ on enforcement, and many allow external access.]
- Recursive calls are not supported in the standard model. [Inference: some runtimes allow them. Verify before relying on recursion.]

**Example: a scaling function**

The linear scaling relationship is:

$$y = y_{min} + (x - x_{min})\,\frac{y_{max} - y_{min}}{x_{max} - x_{min}}$$

```pascal
FUNCTION Scale_Linear : REAL
VAR_INPUT
    X      : REAL;
    X_Min  : REAL;
    X_Max  : REAL;
    Y_Min  : REAL;
    Y_Max  : REAL;
END_VAR
VAR
    Span_X : REAL;
END_VAR

Span_X := X_Max - X_Min;
IF Span_X = 0.0 THEN
    Scale_Linear := Y_Min;                 (* guard against division by zero *)
ELSE
    Scale_Linear := Y_Min + (X - X_Min) * (Y_Max - Y_Min) / Span_X;
END_IF
END_FUNCTION
```

Two equivalent call styles:

```pascal
(* Formal call: parameters named, any order *)
Level_Pct := Scale_Linear(X := Raw_Level, X_Min := 0.0, X_Max := 27648.0,
                          Y_Min := 0.0, Y_Max := 100.0);

(* Non-formal call: parameters positional, in declaration order *)
Level_Pct := Scale_Linear(Raw_Level, 0.0, 27648.0, 0.0, 100.0);
```

**Output**

With `Raw_Level = 13824.0`:

$$y = 0 + (13824 - 0)\,\frac{100 - 0}{27648 - 0} = 50.0$$

`Level_Pct` becomes `50.0`. The value 27648 is the nominal full-scale count used by some analog input modules. The right numbers depend on the module's data sheet.

**Key Points**

- **Formal calls** (named parameters) are clearer and safer. Positional calls depend on parameter order and are easy to break when a signature changes.
- An unconnected function input takes its **declared default (initial) value** for that call.
- A guard for invalid input (such as division by zero) belongs inside the function so that every caller is protected.

#### Standard Functions

The standard supplies a library of functions that every compliant system provides.

| Category | Examples |
| --- | --- |
| Type conversion | `INT_TO_REAL`, `REAL_TO_INT`, `TIME_TO_DINT` |
| Numerical | `ABS`, `SQRT`, `SIN`, `COS`, `LN`, `EXP` |
| Arithmetic | `ADD`, `SUB`, `MUL`, `DIV`, `MOD`, `EXPT`, `MOVE` |
| Bit shift and bitwise | `SHL`, `SHR`, `ROL`, `ROR`, `AND`, `OR`, `XOR`, `NOT` |
| Selection | `SEL`, `MAX`, `MIN`, `LIMIT`, `MUX` |
| Comparison | `GT`, `GE`, `EQ`, `LE`, `LT`, `NE` |
| String | `LEN`, `LEFT`, `RIGHT`, `MID`, `CONCAT`, `INSERT`, `DELETE`, `REPLACE`, `FIND` |
| Date and time | Arithmetic and conversion functions for `TIME`, `DATE`, `TIME_OF_DAY`, `DATE_AND_TIME` |

Many standard functions are **overloaded** through generic data types (such as `ANY_NUM`), so one function name works with several numeric types. Some, such as `ADD` and `AND`, are **extensible** and accept more than two inputs.

#### EN and ENO

In graphical languages, a function or function block can show an **EN** (enable) input and an **ENO** (enable out) output.

| Terminal | Meaning |
| --- | --- |
| `EN` | When FALSE, the body is not executed (and `ENO` becomes FALSE) |
| `ENO` | Reports successful execution (TRUE) or an error such as overflow or an invalid conversion (FALSE) |

In Structured Text, `EN` and `ENO` are generally not used explicitly. [Inference: availability and behavior are implementer-specific.]

### Function Blocks

A **function block** combines **data** and **behavior**. Each time a function block type is declared as a variable, an **instance** is created. Each instance has its own private copy of every variable (inputs, outputs, and internal data). The code is shared among instances, and the data is not.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 390" width="880" height="390" role="img" aria-label="Function calls have no memory, function block instances keep separate data">
<title>Function Call vs Function Block Instances (svg_diagram)</title>
<rect width="880" height="390" fill="#ffffff" />
<text x="20" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Function Call vs Function Block Instances (svg_diagram)</text>

<text x="20" y="62" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">FUNCTION: no memory between calls</text>

<rect x="20" y="75" width="380" height="75" fill="`#cfe8ff`" stroke="`#1f5fa8`" stroke-width="2" />

<text x="210" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Call 1: Scale_Linear(13824.0, ...)</text>

<text x="210" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">locals created, result 50.0 returned</text>

<text x="210" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">locals discarded</text>

<rect x="20" y="170" width="380" height="75" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<text x="210" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Call 2: Scale_Linear(6912.0, ...)</text>
<text x="210" y="213" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">fresh locals, result 25.0 returned</text>
<text x="210" y="231" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">no trace of Call 1</text>
<line x1="210" y1="150" x2="210" y2="170" stroke="#111111" stroke-width="1.5" />
<polygon points="205,165 210,173 215,165" fill="#111111" />
<line x1="425" y1="55" x2="425" y2="370" stroke="#bbbbbb" stroke-width="1.5" stroke-dasharray="5,4" />

<text x="450" y="62" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">FUNCTION BLOCK: one instance, one private data set</text>

<rect x="450" y="75" width="190" height="115" fill="`#d9f2d9`" stroke="`#2e7d32`" stroke-width="2" />

<text x="545" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#111111`">Instance Pump1</text>

<text x="545" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Run_Cmd = TRUE</text>

<text x="545" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Fault = FALSE</text>

<text x="545" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Fb_Timer.ET = 1.2 s</text>

<text x="545" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Start_Edge.M = TRUE</text>

<rect x="665" y="75" width="195" height="115" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<text x="762" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Instance Pump2</text>
<text x="762" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Run_Cmd = FALSE</text>
<text x="762" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Fault = TRUE</text>
<text x="762" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Fb_Timer.ET = 0 s</text>
<text x="762" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Start_Edge.M = FALSE</text>
<rect x="450" y="235" width="410" height="60" fill="#fff3cd" stroke="#b58900" stroke-width="2" />
<text x="655" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">FB_Motor code (one shared copy)</text>
<text x="655" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">executes against whichever instance is called</text>
<line x1="545" y1="190" x2="545" y2="235" stroke="#111111" stroke-width="1.5" />
<line x1="762" y1="190" x2="762" y2="235" stroke="#111111" stroke-width="1.5" />

<text x="20" y="330" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Function: results depend only on the call's inputs. Function block: results also depend on the instance's stored history.</text>

<text x="20" y="348" font-family="Arial, sans-serif" font-size="11" fill="`#333333`">Instance values shown are illustrative.</text>

</svg>

**Characteristics**

- **Instance data persists** between calls, including outputs and internal variables.
- The same type can be instantiated any number of times, including as arrays and inside structures.
- An FB can contain instances of other FBs (**nesting**) and call functions.
- Outputs are readable from outside as `InstanceName.OutputName`.
- Inputs are normally set through the call. [Inference: standard-conforming code supplies inputs through the call, although many tools also allow direct access to instance inputs from outside.]
- The body executes **only when the instance is called**. The instance data exists whether or not it is called.

**Example: a motor control function block**

```pascal
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    Start    : BOOL;
    Stop     : BOOL;
    Reset    : BOOL;
    Feedback : BOOL;
    Fb_Time  : TIME := T#3s;      (* time allowed for run feedback *)
END_VAR
VAR_OUTPUT
    Run_Cmd  : BOOL;
    Fault    : BOOL;
END_VAR
VAR
    Start_Edge : R_TRIG;          (* nested standard FB instances *)
    Fb_Timer   : TON;
END_VAR

Start_Edge(CLK := Start);

(* Supervise feedback while running *)
Fb_Timer(IN := Run_Cmd AND NOT Feedback, PT := Fb_Time);

IF Reset THEN
    Fault := FALSE;
END_IF
IF Fb_Timer.Q THEN
    Fault := TRUE;               (* last write wins: fault dominates reset *)
END_IF

Run_Cmd := (Start_Edge.Q OR Run_Cmd) AND NOT Stop AND NOT Fault;
END_FUNCTION_BLOCK
```

**Example: using two instances in a program**

```pascal
PROGRAM Pump_Station
VAR
    Pump1, Pump2 : FB_Motor;
END_VAR
VAR
    Start_PB1 AT %IX0.0 : BOOL;
    Stop_PB1  AT %IX0.1 : BOOL;
    Fb1       AT %IX0.2 : BOOL;
    Contactor1 AT %QX0.0 : BOOL;
    Start_PB2 AT %IX0.3 : BOOL;
    Stop_PB2  AT %IX0.4 : BOOL;
    Fb2       AT %IX0.5 : BOOL;
    Contactor2 AT %QX0.1 : BOOL;
    Reset_PB  AT %IX0.6 : BOOL;
END_VAR

Pump1(Start := Start_PB1, Stop := Stop_PB1, Reset := Reset_PB, Feedback := Fb1);
Pump2(Start := Start_PB2, Stop := Stop_PB2, Reset := Reset_PB, Feedback := Fb2,
      Fb_Time := T#5s);
Contactor1 := Pump1.Run_Cmd;
Contactor2 := Pump2.Run_Cmd;
END_PROGRAM
```

**Output**

| Event | Pump1 | Pump2 |
| --- | --- | --- |
| `Start_PB1` pressed, `Fb1` follows within 3 s | `Run_Cmd` TRUE and holds, no fault | Unchanged |
| `Start_PB2` pressed, `Fb2` never arrives | Unchanged | `Run_Cmd` TRUE for 5 s, then `Fault` TRUE and `Run_Cmd` FALSE |
| `Reset_PB` after fault cleared | Not affected | `Fault` FALSE, ready for a new start |

Each instance has its own timer, edge detector, and fault latch, so the two pumps never interfere. `Pump2` overrides the feedback time with `T#5s`, while `Pump1` uses the declared default of `T#3s`.

#### Behavior of Unconnected Inputs

| POU type | Input not supplied in a call |
| --- | --- |
| Function | Takes the declared initial (default) value for that call |
| Function block | Keeps the **last value** stored in the instance (or the initial value before any call) |

This difference matters. A function block input that was TRUE in a previous call and is omitted later stays TRUE.

#### Instance Initialization

- Initial values in declarations set up the instance.
- The standard's earlier editions define **no constructor** mechanism. [Inference: the third edition adds object-oriented features, and some runtimes provide constructor-like hooks such as an initialization method called when the instance is created. These are implementer-specific.]
- Logic that must run once at startup should use an explicit first-scan or initialization flag rather than depending on tool-specific hooks.

#### Calling Frequency

A function block body executes only when called. For stateful blocks that depend on the call count (a counter, an edge detector, a custom state machine), the call rate and conditional calling directly affect behavior. A timer such as `TON` measures real elapsed time from the system clock, but its outputs are updated only when it is called.

**Key Points**

- Call stateful function blocks **unconditionally and every cycle** unless there is a clear reason not to.
- Do not place a call to a timer or edge detector inside an `IF` branch unless skipping its update is intended.
- Pass an FB instance to another POU through `VAR_IN_OUT` (or an input where the tool allows it) when a shared device needs to be operated by several POUs. [Inference: allowed parameter forms for FB instances vary by tool.]

#### Standard Function Blocks

| Category | Function blocks | Behavior summary |
| --- | --- | --- |
| Bistable | `SR` (set dominant), `RS` (reset dominant) | Latching memory with defined dominance |
| Edge detection | `R_TRIG`, `F_TRIG` | One-cycle pulse on rising or falling edge of `CLK` |
| Counters | `CTU`, `CTD`, `CTUD` | Up, down, and up/down counting with preset `PV` and count `CV` |
| Timers | `TP` (pulse), `TON` (on-delay), `TOF` (off-delay) | Time-based outputs with `IN`, `PT`, `Q`, `ET` |
| Communication (older parts of the standard family) | Communication function blocks | Defined in a separate part of the standard series |

### Programs

A **program** is the top-level executable POU. A function block's body runs when another POU calls it. A program's body runs when a **task** runs it. Programs have persistent state like function blocks, and they bind a controller's I/O to the logic.

**Characteristics**

- Program instances are created in a **resource or configuration**, normally associated with a task (`PROGRAM Inst WITH Task : ProgType;`).
- Programs can declare **located variables** (`AT %IX0.0`), incomplete addresses (`AT %Q*`), and external references to global variables.
- Programs call functions and function block instances.
- In standard-conforming code, a program is scheduled by tasks. It is **not called from a function or function block**. [Inference: many tools allow one program to call another program. This is an extension, and the behavior (instance data, scheduling) is tool-specific.]

**Example: instantiating the program**

```pascal
CONFIGURATION PlantA
    RESOURCE CPU1 ON PLC
        TASK Slow(INTERVAL := T#100ms, PRIORITY := 5);
        PROGRAM Station1 WITH Slow : Pump_Station;
    END_RESOURCE
END_CONFIGURATION
```

**Key Points**

- Keep programs thin. They connect I/O to function block instances and sequence the major sections of the application.
- Put reusable logic in function blocks and functions, and keep machine-specific wiring in programs.

### Object-Oriented Extensions

The third edition of the standard added object-oriented POU features. [Inference: availability varies widely. Some runtimes support the full set, some a subset, and some none. Always check the target platform.]

| Feature | Description |
| --- | --- |
| **Method** | A named operation belonging to a function block or class. It has its own inputs, outputs, and temporaries, and it accesses the owner's data |
| **Class** | A data-plus-methods unit without its own free-running body. It is called through its methods |
| **Interface** | A named set of method prototypes. Implementers promise to provide those methods |
| **Inheritance** (`EXTENDS`) | A function block or class derives from a base and inherits its data and methods |
| **Interface implementation** (`IMPLEMENTS`) | A function block or class declares that it supplies all methods of an interface |
| **Overriding** (`OVERRIDE`) | A derived type replaces a base method with its own version |
| **Access specifiers** | `PUBLIC`, `PROTECTED`, `PRIVATE`, `INTERNAL` control visibility |
| **Abstract and final** | `ABSTRACT` prevents direct instantiation. `FINAL` prevents further extension or overriding |
| **Self reference** | `THIS` refers to the current instance and `SUPER` refers to the base |

**Example: programming to an interface**

```pascal
INTERFACE I_Actuator
    METHOD Activate : BOOL
    END_METHOD
    METHOD Deactivate : BOOL
    END_METHOD
END_INTERFACE

FUNCTION_BLOCK FB_Valve IMPLEMENTS I_Actuator
VAR
    Opened : BOOL;
END_VAR

METHOD PUBLIC Activate : BOOL
    Opened := TRUE;
    Activate := TRUE;
END_METHOD

METHOD PUBLIC Deactivate : BOOL
    Opened := FALSE;
    Deactivate := TRUE;
END_METHOD
END_FUNCTION_BLOCK
```

```pascal
(* Using the interface polymorphically *)
VAR
    V1  : FB_Valve;
    Act : I_Actuator;
END_VAR

Act := V1;          (* interface reference refers to the instance *)
Act.Activate();     (* calls FB_Valve.Activate, resolved at run time *)
```

The listing illustrates the concept. The exact syntax of keywords, method placement, and interface assignment differs between tools.

**Key Points**

- An interface lets higher-level logic work with any device that honors the contract (valve, damper, gate) without knowing its type.
- Inheritance suits families of devices with shared behavior. Over-deep hierarchies make PLC code hard to read and debug.
- A class or method does not run on its own. Something must call it from a task-scheduled program.

### Calling POUs From Each Language

| Language | Function call | Function block call | Notes |
| --- | --- | --- | --- |
| **ST** | `Result := Fun(A := x, B := y);` | `Inst(In1 := x, In2 := y); z := Inst.Out;` | Formal or positional parameters. Outputs read from the instance or assigned with `=>` |
| **LD** | A box on a rung with `EN` and `ENO` | A box with an instance name above it | Power flow into `EN` enables the call |
| **FBD** | A block with inputs and a result output | A block with instance name and output pins | Data-flow connections between pins |
| **SFC** | Called inside step actions and transitions | Called inside step actions | The body of an action is written in another language |

ST also supports binding outputs at call time:

```pascal
Pump1(Start := Start_PB1, Stop := Stop_PB1, Reset := Reset_PB, Feedback := Fb1,
      Run_Cmd => Contactor1, Fault => Pump1_Fault);
```

The `=>` operator copies the output to a variable as part of the call.

### Parameter Passing Semantics

| Mode | Mechanism | Effect |
| --- | --- | --- |
| `VAR_INPUT` | Copy in | The POU works on a copy, and the caller's variable is unchanged |
| `VAR_OUTPUT` | Copy out | The value is available after the call |
| `VAR_IN_OUT` | Reference | The POU reads and writes the caller's variable directly. The argument must be a variable |

Choose the mode deliberately.

- **Small scalars:** `VAR_INPUT` and `VAR_OUTPUT`.
- **Large structures and arrays:** `VAR_IN_OUT` to avoid repeated copying.
- **Data that the POU must modify in place:** `VAR_IN_OUT`.

**Example: in-out processing**

```pascal
FUNCTION_BLOCK FB_Filter_Array
VAR_IN_OUT
    Data : ARRAY[0..99] OF REAL;     (* modified in place, not copied *)
END_VAR
VAR_INPUT
    Alpha : REAL := 0.2;
END_VAR
VAR
    i : INT;
END_VAR

FOR i := 1 TO 99 DO
    Data[i] := Alpha * Data[i] + (1.0 - Alpha) * Data[i - 1];
END_FOR
END_FUNCTION_BLOCK
```

### Design Patterns for POUs

#### Layered Architecture

```mermaid
flowchart TD
    L1["Program: task-level orchestration and I/O mapping"]
    L2["Equipment and unit function blocks: motors, valves, drives, sequences"]
    L3["Basic function blocks: timers, counters, edge detectors, filters, PID"]
    L4["Functions: scaling, conversion, limits, string and math utilities"]

    L1 --> L2
    L2 --> L3
    L3 --> L4
    L2 --> L4
```

Higher layers call lower layers and never the reverse. This keeps dependencies one-directional and makes the lower layers independently testable.

#### Command and Status Interface for Function Blocks

A consistent interface helps every POU of one kind look the same to callers. A widely used convention (popularized by PLCopen function block specifications) defines:

| Signal | Direction | Meaning |
| --- | --- | --- |
| `Execute` or `Enable` | Input | Start the action (edge-triggered) or keep it active (level-triggered) |
| `Done` | Output | Action completed successfully |
| `Busy` | Output | Action in progress |
| `Error` | Output | Action failed |
| `ErrorID` | Output | Code identifying the failure |

**Example**

```pascal
FUNCTION_BLOCK FB_Clamp
VAR_INPUT
    Execute : BOOL;
END_VAR
VAR_OUTPUT
    Done    : BOOL;
    Busy    : BOOL;
    Error   : BOOL;
    ErrorID : UINT;
END_VAR
VAR
    Trig    : R_TRIG;
    Timeout : TON;
END_VAR
(* body implements: on Execute rising edge set Busy, wait for clamped sensor,
   set Done or set Error and ErrorID after a timeout *)
END_FUNCTION_BLOCK
```

#### Other Guidelines

**Key Points**

1. **One responsibility per POU.** A POU that does one job is easier to name, test, and reuse.
2. **Keep interfaces small and explicit.** Expose only the inputs and outputs that callers need. Group related signals in a structure when the list grows.
3. **Prefer functions when no state is needed.** Stateless logic is easier to test and cannot hide history.
4. **Use function blocks for anything with memory:** devices, state machines, timers, filters, and controllers.
5. **Avoid direct access to globals inside reusable POUs.** Pass data through parameters so the POU does not depend on the project.
6. **Return status, not just values.** Provide `Error` and `ErrorID` outputs so callers can react to failures.
7. **Document each POU interface** with a short comment for every parameter, its units, and its valid range.
8. **Name consistently.** Use a prefix or suffix convention for POU types (for example `FB_` for function blocks and `FC_` or none for functions) and a consistent style for instances.
9. **Version library POUs** and record changes, because interface changes affect every caller.
10. **Test POUs in isolation** with a test program that drives inputs and checks outputs.

### Choosing the Right POU Type

```mermaid
flowchart TD
    A{"Does the logic need to remember anything between calls?"}
    A -- "No" --> F["Use a FUNCTION"]
    A -- "Yes" --> B{"Is it the top-level unit scheduled by a task?"}
    B -- "Yes" --> P["Use a PROGRAM"]
    B -- "No" --> C{"Will several instances share the same behavior?"}
    C -- "Yes" --> FB["Use a FUNCTION BLOCK"]
    C -- "No, and OOP is supported" --> D{"Need inheritance or interface-based substitution?"}
    D -- "Yes" --> CL["Use a FUNCTION BLOCK or CLASS with METHODS and INTERFACES"]
    D -- "No" --> FB
```

| Need | Choose |
| --- | --- |
| Convert, scale, limit, or compute a value | Function |
| Timer, counter, latch, or edge detector | Function block (standard or user-defined) |
| Device with commands, status, and faults (motor, valve, drive) | Function block |
| Sequence or state machine that must keep its step | Function block or program, with SFC or a state variable |
| Binding I/O and wiring everything together for a task | Program |
| Family of devices that can be substituted for each other | Interface with implementing function blocks or classes |

### Mapping to Vendor Platforms

| IEC concept | CODESYS-based tools and TwinCAT | Rockwell Logix 5000 | Siemens TIA Portal (S7-1200/1500) |
| --- | --- | --- | --- |
| Function | `FUNCTION` | Add-On Instruction without state (not exact), or routine and instruction library | Function (FC) |
| Function block | `FUNCTION_BLOCK` | Add-On Instruction (AOI) | Function block (FB) with instance data block |
| Program | `PROGRAM` | Program containing routines | Organization block (OB), as the task-level entry point |
| Method, class, interface | Supported in major tools | Not part of the standard IEC form | Limited, depending on platform and version |
| Instance data | Instance of the FB type | AOI tag | Instance DB or multi-instance within another FB |

[Inference: the table is a conceptual mapping. Vendors use their own terminology and architecture, and equivalents are approximate. Review the platform documentation before porting code.]

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating a function as if it remembers state | Values reset on every call | Use a function block for anything that needs memory |
| Calling a timer or edge detector conditionally | Timer stops updating, or edges are missed or duplicated | Call stateful FBs every cycle and gate with their inputs |
| Omitting a function block input and assuming a default | The instance keeps the previous value | Assign every input in every call, or reset explicitly |
| Writing the same instance output from outside | Conflicting writers and hard-to-trace behavior | Let the FB body own its outputs |
| Sharing one FB instance across several callers | Interleaved use corrupts state | Use one instance per use, or serialize access through a request/grant interface |
| Unbounded loops in a POU body | Long scans and watchdog faults | Bound loop counts and spread heavy work across cycles |
| Large structures passed by value | Extra copying and longer scan time | Use `VAR_IN_OUT` for large data |
| Reusable POUs referencing project globals | Code that cannot move to another project | Pass data through parameters |
| Relying on positional parameters | Silent errors when signatures change | Use formal (named) parameters |
| Assuming POU features are portable | Code fails or behaves differently on another platform | Document used features and test on each target |
| Hiding side effects in functions (writing globals) | Behavior depends on call order | Keep functions pure |
| Deep inheritance in OOP code | Hard-to-follow logic | Prefer composition and shallow hierarchies |

### Review Checklist

- Is each POU the correct type (function, function block, program) for its role?
- Does every function stay stateless, and does every stateful block use an instance per use?
- Are all inputs of every call assigned, with formal parameter names?
- Are interface parameters documented with units and ranges?
- Are timers, counters, and edge detectors called unconditionally and every cycle?
- Are large data structures passed by reference?
- Does each POU avoid depending on project-specific globals and I/O addresses?
- Are error and status outputs provided and handled by callers?
- Are POU names, versions, and library dependencies recorded?
- Has each reusable POU been tested in isolation, including boundary and fault inputs?

**Conclusion**

Program Organization Units are the structural vocabulary of IEC 61131-3. **Functions** supply stateless computation, **function blocks** package data with behavior and are instantiated per device or use, and **programs** tie logic to tasks and I/O. The third edition adds methods, classes, and interfaces for object-oriented design where the platform supports them. Choosing the correct POU type, keeping interfaces small and explicit, calling stateful blocks consistently, and passing data through parameters yields code that is reusable, testable, and portable. Because tools differ in feature support and in how they handle instance data, restrictions, and extensions, verify each POU feature against the target platform and the edition of the standard in use.

**Related Topics**

- Function Block Instances, Multi-Instance Declarations, and Arrays of Instances
- Variable Declarations, Scope, and Qualifiers (VAR, VAR_IN_OUT, VAR_EXTERNAL, RETAIN)
- Standard Function Libraries: Conversion, Selection, Comparison, and String Functions
- Standard Function Blocks: Timers, Counters, Bistables, and Edge Detectors
- Software Model: Configuration, Resource, Task, and Program
- Structured Text, Ladder Diagram, Function Block Diagram, and SFC Body Languages
- Object-Oriented Programming in IEC 61131-3: Methods, Interfaces, Inheritance
- Library Design, Versioning, and Reuse
- PLCopen Function Block Conventions (Execute, Done, Busy, Error)
- Unit Testing of POUs
- Data Types and Derived Types for POU Interfaces
- Porting POUs Between Vendor Platforms
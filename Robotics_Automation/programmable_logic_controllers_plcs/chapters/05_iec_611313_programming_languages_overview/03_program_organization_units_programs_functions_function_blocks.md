## Program Organization Units: Programs, Functions, Function Blocks


### Overview

A **Program Organization Unit (POU)** is the smallest independent, reusable software element defined by IEC 61131-3. Every PLC project is built by declaring POUs and then calling them from one another, from tasks, or from the resource configuration. The standard defines three classic POU types:

| POU Type | Keyword | Retains State Between Calls | Instantiated | Return Value | Typical Role |
| --- | --- | --- | --- | --- | --- |
| Function | `FUNCTION` | No | No (called directly) | Exactly one (plus optional outputs in Edition 3) | Stateless calculations, conversions |
| Function Block | `FUNCTION_BLOCK` | Yes | Yes (declared as a variable) | Via output variables | Reusable stateful logic (timers, drives, PID) |
| Program | `PROGRAM` | Yes | Yes (once, in a resource/task) | Via output variables or global data | Top-level entry point tied to a task |

**Key Points**

- Each POU consists of a **declaration part** (variables) and a **body** written in any of the five IEC 61131-3 languages: Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Instruction List (IL), or Sequential Function Chart (SFC).
- The distinction between POU types is defined by state retention, instantiation, and permitted contents, not by language.
- Edition 3 (2013) added object-oriented extensions (methods, interfaces, inheritance) to function blocks. Vendor support varies. [Unverified: the extent of OOP support differs by product and version.]

### POU Anatomy

Every POU has the same overall shape:

```iecst
<POU keyword> <Name> [: <ReturnType>]
    VAR_INPUT    ... END_VAR
    VAR_OUTPUT   ... END_VAR
    VAR_IN_OUT   ... END_VAR
    VAR          ... END_VAR
    (* body: ST, LD, FBD, IL or SFC *)
END_<POU keyword>
```

### Variable Declaration Sections

| Section | Meaning | Available In |
| --- | --- | --- |
| `VAR_INPUT` | Value passed in by the caller (copied) | Function, FB, Program |
| `VAR_OUTPUT` | Value produced for the caller | FB, Program (Functions in Edition 3) |
| `VAR_IN_OUT` | Passed by reference; read and written by the callee | Function, FB, Program |
| `VAR` | Internal (local) variable | All |
| `VAR_TEMP` | Re-initialized on every call | FB, Program |
| `VAR_EXTERNAL` / `VAR_GLOBAL` | Access to global data | Program, FB (with restrictions) |
| `VAR_CONSTANT` | Read-only value | All |
| `RETAIN` / `PERSISTENT` (qualifiers) | Values kept across power cycles or restarts | Vendor-dependent behavior |

**Key Points**

- `VAR_IN_OUT` passes a reference, so the actual parameter must be a variable, not a literal or expression.
- Inputs are conceptually copied in; modifying an input inside a function block is restricted by the standard, though some tools relax this.

### Functions

**Concept**

A **Function** is a POU with no internal memory. For identical input values it yields identical results, because it has no static local storage. Local variables are re-initialized on every call.

**Characteristics**

- Declared with `FUNCTION Name : ReturnType`.
- The function name acts as a variable that receives the return value.
- May not instantiate function blocks (the standard prohibits functions from containing function block instances or timers with internal state).
- Cannot access `VAR_GLOBAL` data directly in a strictly compliant implementation, and cannot call a program.
- Can call other functions.
- Called with formal parameters (`Name(In := x)`) or non-formal, positional parameters (`Name(x, y)`).

**Example: Scaling an Analog Input**

```iecst
FUNCTION ScaleLinear : REAL
VAR_INPUT
    Raw     : INT;
    RawMin  : INT  := 0;
    RawMax  : INT  := 27648;
    EngMin  : REAL := 0.0;
    EngMax  : REAL := 100.0;
END_VAR

ScaleLinear := EngMin + (INT_TO_REAL(Raw - RawMin) / INT_TO_REAL(RawMax - RawMin)) * (EngMax - EngMin);
END_FUNCTION
```

The computation is:

$$y = y_{min} + \frac{x - x_{min}}{x_{max} - x_{min}} \cdot (y_{max} - y_{min})$$

**Example: Calling It**

```iecst
Temperature := ScaleLinear(Raw := AI_Temp, EngMin := -20.0, EngMax := 120.0);
```

**Output**

With `AI_Temp = 13824` (half of the 27648 range), `Temperature` evaluates to $-20 + 0.5 \cdot 140 = 50.0$.

**Standard Functions**

IEC 61131-3 supplies a library of standard functions, including type conversions (`INT_TO_REAL`), numeric functions (`ABS`, `SQRT`, `LN`, `EXP`, `SIN`), selection functions (`SEL`, `MAX`, `MIN`, `LIMIT`, `MUX`), comparison functions, bit-shift functions, and string functions (`LEN`, `LEFT`, `CONCAT`, `FIND`).

**Extensible and Typed Functions**

Some standard functions are *overloaded* (generic over related types, such as `ADD` across `INT`, `REAL`, and `TIME`) and some are *extensible* (accept a variable number of inputs, such as `ADD(a, b, c)`).

**EN/ENO in Graphical Languages**

In LD and FBD, a function may expose optional `EN` (enable) and `ENO` (enable out) pins. When `EN` is FALSE, the function body is not executed and `ENO` is FALSE, allowing conditional execution and error propagation along a power-flow path.

### Function Blocks

**Concept**

A **Function Block (FB)** is a POU that combines algorithm with **persistent internal data**. A function block type is a template. You create an **instance** by declaring a variable of that type, and each instance owns its own copy of the internal and output variables.

**Characteristics**

- Declared with `FUNCTION_BLOCK Name`.
- Instances are declared in `VAR` sections (or as global variables, or inside other function blocks or programs).
- Values in `VAR` and `VAR_OUTPUT` persist between calls of the same instance.
- May instantiate other function blocks, forming a hierarchy (composition).
- Outputs are read through the instance name, for example `Inst.Q`.
- Can be called from programs, other function blocks, and, with restrictions, not from functions.

**Instance Model**

```mermaid
flowchart LR
    T[FUNCTION_BLOCK type: MotorCtrl] --> I1[Instance: Pump1]
    T --> I2[Instance: Pump2]
    T --> I3[Instance: Fan1]
    I1 --> D1[(Own data: state, timers)]
    I2 --> D2[(Own data: state, timers)]
    I3 --> D3[(Own data: state, timers)]
```

**Example: Reusable Motor Controller**

```iecst
FUNCTION_BLOCK MotorCtrl
VAR_INPUT
    Start     : BOOL;
    Stop      : BOOL;
    Fault     : BOOL;
    RunFbk    : BOOL;
    FbkTime   : TIME := T#3s;
END_VAR
VAR_OUTPUT
    RunCmd    : BOOL;
    FbkFault  : BOOL;
END_VAR
VAR
    FbkTimer  : TON;
END_VAR

(* Seal-in run command *)
RunCmd := (Start OR RunCmd) AND NOT Stop AND NOT Fault AND NOT FbkFault;

(* Feedback supervision: command present but no feedback *)
FbkTimer(IN := RunCmd AND NOT RunFbk, PT := FbkTime);
IF FbkTimer.Q THEN
    FbkFault := TRUE;
END_IF;
IF NOT RunCmd AND Stop THEN
    FbkFault := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

**Example: Instantiating and Calling**

```iecst
PROGRAM Main
VAR
    Pump1 : MotorCtrl;
    Pump2 : MotorCtrl;
END_VAR

Pump1(Start := PB_Start1, Stop := PB_Stop1, Fault := OL_Trip1, RunFbk := Aux1, FbkTime := T#2s);
Pump2(Start := PB_Start2, Stop := PB_Stop2, Fault := OL_Trip2, RunFbk := Aux2);

Q_Pump1 := Pump1.RunCmd;
Q_Pump2 := Pump2.RunCmd;
END_PROGRAM
```

**Output**

Each instance evolves independently. If `Pump1` loses feedback for longer than 2 s, `Pump1.FbkFault` latches TRUE without affecting `Pump2`.

**Standard Function Blocks**

| Category | Function Blocks |
| --- | --- |
| Bistable | `SR` (set dominant), `RS` (reset dominant) |
| Edge detection | `R_TRIG`, `F_TRIG` |
| Counters | `CTU`, `CTD`, `CTUD` |
| Timers | `TP` (pulse), `TON` (on-delay), `TOF` (off-delay) |

**Timer Behavior**

For `TON`, output `Q` becomes TRUE when input `IN` has been TRUE continuously for the preset time `PT`. Elapsed time `ET` counts up to `PT` and resets when `IN` goes FALSE.

**Key Points**

- Calling an FB instance more than once per scan, or skipping it conditionally, changes its behavior, since time-based and edge-based blocks depend on being executed every scan. [Unverified: exact consequences depend on the block and the runtime.]
- Never share one instance of an edge detector or timer across unrelated logic, because they will interfere through the shared internal state.

**Copy Semantics**

Assigning one FB instance to another (`A := B`) is generally not allowed by the base standard. Vendor extensions may permit it. Behavior varies by product.

### Programs

**Concept**

A **Program** is the top-level POU. Like a function block it holds persistent state and is instantiated, but its instance is created within a **resource** and associated with a **task**, which controls when it executes.

**Characteristics**

- Declared with `PROGRAM Name`.
- May declare `VAR_GLOBAL` access through `VAR_EXTERNAL`, and may read and write directly mapped I/O addresses (for example, `%IX0.0`, `%QW4`), which function blocks and functions generally should avoid for reusability.
- May instantiate function blocks and call functions.
- Cannot be called from functions or function blocks.
- May be assigned to one or more tasks, each producing a separate program instance.

**Configuration Hierarchy**

```mermaid
flowchart TD
    C[CONFIGURATION] --> R[RESOURCE: CPU]
    R --> T1[TASK Fast: periodic 10 ms, priority 1]
    R --> T2[TASK Slow: periodic 100 ms, priority 5]
    T1 --> P1[PROGRAM instance: MotionCtrl]
    T2 --> P2[PROGRAM instance: Supervisor]
    T2 --> P3[PROGRAM instance: Alarms]
```

**Example: Configuration Declaration**

```iecst
CONFIGURATION PlantCfg
    RESOURCE Cpu1 ON PLC
        TASK FastTask (INTERVAL := T#10ms, PRIORITY := 1);
        TASK SlowTask (INTERVAL := T#100ms, PRIORITY := 5);

        PROGRAM MotionInst WITH FastTask : MotionCtrl;
        PROGRAM SuperInst  WITH SlowTask : Supervisor;
    END_RESOURCE
END_CONFIGURATION
```

**Task Types**

| Task Type | Trigger |
| --- | --- |
| Periodic | Fixed `INTERVAL` |
| Event-driven (single) | Rising edge of a Boolean `SINGLE` variable |
| Cyclic / free-running | Vendor-defined continuous execution (implementation-specific) |

Many commercial PLC environments hide the configuration syntax behind a task-configuration dialog, and terminology such as "OB" (Siemens) or "routine" (Rockwell) maps only approximately to these concepts. Behavior may vary.

### Comparison: Function vs Function Block vs Program

```mermaid
flowchart TD
    A[Need reusable logic?] --> B{Does it need memory between calls?}
    B -- No --> C[FUNCTION]
    B -- Yes --> D{Is it the top-level entry point tied to a task?}
    D -- Yes --> E[PROGRAM]
    D -- No --> F[FUNCTION_BLOCK]
```

| Aspect | Function | Function Block | Program |
| --- | --- | --- | --- |
| Internal state | None | Per instance | Per instance |
| Instantiation | None | Declared as variable | Declared in a resource or task |
| Can call functions | Yes | Yes | Yes |
| Can instantiate FBs | No | Yes | Yes |
| Can call programs | No | No | Restricted by vendor (generally no) |
| Direct I/O addresses | Avoid (not recommended) | Avoid (not recommended) | Yes |
| Return mechanism | Function name | Output variables | Output variables, globals |
| Reuse level | Highest, pure logic | High, stateful components | Low, application level |

### Design Guidelines

**Best Practices**

- Prefer **functions** for pure calculations, and function blocks whenever state, timers, or edge detection are needed.
- Keep function blocks **hardware-independent**: pass I/O as inputs and outputs, and map physical addresses only at the program level.
- Use meaningful, typed parameters with default values in `VAR_INPUT` to keep call sites short.
- Use `VAR_IN_OUT` for large structures or arrays to avoid copying data.
- Keep programs thin: they should wire together instances, not contain deep algorithmic logic.
- Encapsulate device behavior (valves, drives, PID loops) in function block libraries and reuse them across projects.
- Initialize all variables explicitly, and document units and ranges.

**Common Pitfalls**

- Attempting to use a `TON` or other stateful block inside a function, which is prohibited by the standard or behaves incorrectly where a vendor permits it.
- Reusing one timer or edge-detector instance in multiple places.
- Calling function block instances conditionally, which freezes timers and skips edge detection.
- Placing physical I/O addressing inside function blocks, which reduces portability and testability.
- Assuming an `INT` division or conversion behaves like `REAL` arithmetic without explicit conversion.
- Assuming that a local `VAR` in a function retains its value between calls. It does not.

### Edition 3 Extensions (Overview)

Edition 3 of the standard extends function blocks with object-oriented features:

- **Methods:** functions owned by an FB, with access to its instance data.
- **Interfaces:** contracts (`INTERFACE ... END_INTERFACE`) that FBs can implement.
- **Inheritance:** `EXTENDS` for deriving one FB from another.
- **Access specifiers:** `PUBLIC`, `PRIVATE`, `PROTECTED`, `INTERNAL`.
- **Polymorphism** via interface references and overriding.

```iecst
FUNCTION_BLOCK BaseValve
VAR_INPUT  Open : BOOL; END_VAR
VAR_OUTPUT IsOpen : BOOL; END_VAR
END_FUNCTION_BLOCK

FUNCTION_BLOCK ProportionalValve EXTENDS BaseValve
VAR_INPUT  Position : REAL; END_VAR
END_FUNCTION_BLOCK
```

[Unverified: keyword spelling, supported features, and restrictions differ across vendor implementations, so consult the target platform documentation.]

**Conclusion**

Functions, function blocks, and programs form the structural backbone of IEC 61131-3 software. Functions supply stateless computation, function blocks package reusable behavior with per-instance memory, and programs bind those elements to tasks and physical I/O. Sound PLC architecture keeps hardware mapping in programs, stateful logic in well-defined function blocks, and pure calculations in functions.

**Related Topics**

- Variable scopes, qualifiers, and initialization (`RETAIN`, `PERSISTENT`, `CONSTANT`)
- Formal versus non-formal parameter passing
- Tasks, priorities, and scan cycle execution model
- Resources and configurations
- User-defined data types (structures, enumerations, arrays, derived types)
- Standard function block library in detail (timers, counters, bistables, edge detectors)
- Object-oriented programming in IEC 61131-3 Edition 3
- Function block libraries and reuse strategies
- Vendor mapping (Siemens OB/FC/FB/DB, Rockwell AOI/routines, CODESYS POUs)
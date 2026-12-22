## Input, Output, and In Out Parameters


### Introduction

A **parameter** is a named variable that forms part of a Program Organization Unit's (POU's) **interface**. It lets a caller hand data to a reusable unit and receive results back, without the unit needing to know anything about the caller's internal variables. Parameters are what make logic modular: the interface documents the dependencies, and the body can be reused, tested, and changed independently.

IEC 61131-3 defines three parameter directions:

- **Input** (`VAR_INPUT`): data passed **into** the unit, by value.
- **Output** (`VAR_OUTPUT`): data produced **by** the unit and made available to the caller.
- **In Out** (`VAR_IN_OUT`): a **reference** to a caller-owned variable that the unit can both read and modify.

A **Function** is a stateless POU that returns a result computed from its inputs. A **Function Block (FB)** is a POU that combines an algorithm with per-instance persistent data. A **scan cycle** is the repeated sequence of reading inputs, executing logic, and writing outputs. These definitions underpin the parameter rules below.

Vendors use different names for the same ideas (Rockwell Add-On Instruction parameters, Siemens `Input`/`Output`/`InOut` sections, Schneider DFB parameters). This topic covers the semantics of each direction, how they differ by POU type, call syntax, initial and default values, data-type considerations, vendor mappings, design guidance, a worked example, and common pitfalls.

### Parameter Directions at a Glance

| Direction | IEC keyword | Mechanism | Caller sees changes made by callee? | Callee can modify? | Can be connected to a literal or expression? |
| --- | --- | --- | --- | --- | --- |
| Input | `VAR_INPUT` | Copy (by value) | Not applicable | Not allowed in the standard model (read-only inside the callee) | Yes |
| Output | `VAR_OUTPUT` | Copy out (by value) | Yes, after the call | Yes (writes it) | Not applicable (receives a value) |
| In Out | `VAR_IN_OUT` | Reference (by address) | Yes, immediately | Yes (reads and writes) | **No**, must be a variable |

```mermaid
flowchart LR
    subgraph CALLER["Caller"]
        CI["Input source: variable, literal, or expression"]
        CO["Output destination variable"]
        CIO["Shared variable"]
    end
    subgraph CALLEE["Called POU"]
        PI["VAR_INPUT (value copy)"]
        PO["VAR_OUTPUT (value copy out)"]
        PIO["VAR_IN_OUT (reference)"]
    end
    CI -->|"copied in"| PI
    PO -->|"copied out"| CO
    CIO <-->|"read and write, no copy"| PIO
```

### Input Parameters (`VAR_INPUT`)

#### Semantics

An input parameter carries a value **into** the unit. The unit treats it as **read-only**: assigning to a `VAR_INPUT` inside the body is not permitted by the standard model, and most compilers reject it (some platforms allow a local overwrite of the copy, so check the target).

Because inputs are passed by value, the callee works on a copy. Changing the caller's source variable during the callee's execution does not alter the callee's copy, and the callee cannot alter the caller's variable.

#### What Can Be Connected

| Source | Allowed for an input? |
| --- | --- |
| Variable | Yes |
| Literal constant (`10`, `T#5s`, `TRUE`) | Yes |
| Expression (`a + b`) | Yes (in textual languages and in graphical blocks) |
| Constant | Yes |
| Another POU's output | Yes |

#### Default and Initial Values

An input can have a declared initial value:

```pascal
FUNCTION_BLOCK FB_Heater
VAR_INPUT
    setpoint  : REAL := 60.0;     (* initial value *)
    enable    : BOOL;             (* type default: FALSE *)
    lockout   : TIME := T#10s;
END_VAR
```

What happens when a call **omits** an input depends on the POU type:

| POU type | Omitted input takes |
| --- | --- |
| Function | The declared default (or the type default if none is declared) |
| Function Block | Its **previous value** (the initial value on the first call) |

This difference is a frequent source of defects. For a Function Block, the input is part of the instance's stored data, so an omitted input keeps whatever it held after the previous call. Pass every input explicitly when its value matters on every scan.

#### Rising-Edge and Level Semantics

Because inputs are sampled when the call executes, an input that is only briefly TRUE between calls is missed. Edge-sensitive inputs (`R_TRIG`-style behavior) detect a transition only between **two consecutive calls**. Calling an instance conditionally can hide a transition, so call stateful instances every scan.

#### Input Qualifiers: `R_EDGE` and `F_EDGE`

The IEC standard allows an input to be declared with an edge qualifier so that the unit receives an edge-detected value:

```pascal
FUNCTION_BLOCK FB_Latch
VAR_INPUT
    trigger : BOOL R_EDGE;      (* TRUE only on a FALSE-to-TRUE transition *)
END_VAR
```

Support for `R_EDGE`/`F_EDGE` varies by platform and language. A portable alternative is an explicit `R_TRIG` or `F_TRIG` instance inside the body.

### Output Parameters (`VAR_OUTPUT`)

#### Semantics

An output parameter is a value the unit **produces** for the caller. It is written inside the body, and the caller reads it after the call.

- In a **Function Block**, outputs are part of the instance data. They **persist** between calls until the body writes a new value, and the caller can read them at any time through dot notation (`instance.output`).
- In a **Function**, the primary result is the **return value** (the function's name). Additional `VAR_OUTPUT` variables on a Function are available in IEC 61131-3 Edition 3 and on platforms that implement them. In Edition 2 and some platforms, a function has only the return value.

#### Reading Outputs: Two Styles

```pascal
(* Style 1: capture with the output assignment operator =>  *)
mtr(cmdStart := iStart, feedbackRun := iFbk, runCmd => qMotor, fault => alarm);

(* Style 2: read the instance output afterward with dot notation *)
mtr(cmdStart := iStart, feedbackRun := iFbk);
qMotor := mtr.runCmd;
alarm  := mtr.fault;
```

Both are equivalent in effect. Style 2 works for any output at any time, including from other POUs when the instance is visible, and does not require connecting every output in the call.

#### Output Persistence and Initialization

| Situation | Output value |
| --- | --- |
| First scan, no initial value | Type default (0, FALSE, empty string) |
| First scan with initial value | The declared initial value |
| Body does not assign the output on this call | **Keeps its previous value** (FB) |
| Body assigns on every path | Always current |

**Key Points**

- An output that is assigned only inside an `IF` branch holds a stale value when the branch is not taken. Assign defaults at the top of the body, or ensure every path writes the output.
- Outputs of an FB are readable even when the call is skipped, but they will not update, because the body did not run.
- A Function's return value that is not assigned on every path is **undefined**. Initialize it first.

#### Outputs and Direct Addresses

The standard restricts direct addresses (`AT %QX0.0`) to programs, resources, and configurations. A common practice is to pass the result out of a Function Block through an output and let the program write the physical output, which keeps the block portable. Some vendors allow addressing inside blocks, but doing so reduces reuse.

#### Unconnected Outputs

An output that the caller does not capture is still computed. Leaving an output unconnected has no effect on the callee's behavior. In graphical languages an unconnected output pin is normal.

### In Out Parameters (`VAR_IN_OUT`)

#### Semantics

An in-out parameter is a **reference** (a pointer-like binding) to a variable owned by the caller. The callee reads and writes the caller's variable **directly**, with no copy in or out.

```pascal
FUNCTION_BLOCK FB_Normalize
VAR_IN_OUT
    samples : ARRAY[0..9] OF REAL;     (* works on the caller's array *)
END_VAR
VAR
    i      : INT;
    maxVal : REAL;
END_VAR

maxVal := samples[0];
FOR i := 1 TO 9 DO
    IF samples[i] > maxVal THEN maxVal := samples[i]; END_IF;
END_FOR;

IF maxVal <> 0.0 THEN
    FOR i := 0 TO 9 DO
        samples[i] := samples[i] / maxVal;   (* modifies the caller's data *)
    END_FOR;
END_IF;
END_FUNCTION_BLOCK
```

#### Rules

| Rule | Detail |
| --- | --- |
| Must be connected to a **variable** | Literals, constants, and expressions are not allowed |
| Must be connected on every call | An unconnected `VAR_IN_OUT` is an error in the standard model, because there is nothing to reference |
| Type must match exactly | The caller's variable must have the same data type (including array bounds and string length, where applicable) |
| Not copied | Changes are visible to the caller immediately, within the same scan |
| Cannot be an `AT`-located or `CONSTANT` variable in many compilers | Restrictions vary by platform |
| Value is not stored in the instance | The FB holds a reference, not the data |

A `VAR_IN_OUT` of a Function Block is bound on each call. Reading `instance.inoutName` from outside is generally not allowed, because the reference exists only during the call. Some platforms differ, so check the manual.

#### When to Use In Out

| Use case | Reason |
| --- | --- |
| Large structures, arrays, strings | Avoids copying the data on every call |
| A caller variable that the callee must modify | Direct update, with no output assignment needed |
| Passing **an FB instance** to another unit | Lets a generic handler operate on the caller's instance |
| A single authoritative copy of shared data | Prevents divergent copies |

```pascal
(* A generic supervisor that operates on any FB_Motor instance *)
FUNCTION_BLOCK FB_MotorSupervisor
VAR_IN_OUT
    mtr : FB_Motor;
END_VAR
VAR_OUTPUT
    needsService : BOOL;
END_VAR

needsService := mtr.fault OR (mtr.runHours > 8000);
END_FUNCTION_BLOCK
```

#### Risks of In Out

- **Hidden side effects**: the callee can change the caller's data in ways that are not visible in the call line. Document which in-out members are written.
- **Aliasing**: if the same variable is passed to two in-out parameters of one call, writes through one affect reads through the other. Avoid binding one variable twice in a single call.
- **Shared-data hazards across tasks**: if two tasks call units that modify the same referenced variable, a race condition can occur. Apply a single-owner or hand-off design.
- **Not atomic for multi-word data**: a structure written through a reference may be observed half-updated by a preempting task. Atomicity depends on the platform.

### Return Value of a Function

A Function has a primary **return value**, assigned to the function's name:

```pascal
FUNCTION FC_Clamp : REAL
VAR_INPUT
    value : REAL;
    lo    : REAL;
    hi    : REAL;
END_VAR

IF value < lo THEN
    FC_Clamp := lo;
ELSIF value > hi THEN
    FC_Clamp := hi;
ELSE
    FC_Clamp := value;
END_IF;
END_FUNCTION
```

The return value behaves like an output of the function. It is not persistent: each call produces a fresh value, and there is no memory of the previous call.

### Parameter Behavior by POU Type

| Aspect | Function | Function Block | Program |
| --- | --- | --- | --- |
| `VAR_INPUT` | Yes | Yes | Yes |
| `VAR_OUTPUT` | Edition 3 and some platforms (plus the return value) | Yes | Yes |
| `VAR_IN_OUT` | Yes | Yes | Yes |
| Input values persist between calls | No (omitted inputs take defaults) | Yes (omitted inputs keep the previous value) | Yes |
| Outputs persist between calls | No | Yes | Yes |
| Outputs readable by dot notation | Not applicable | Yes (`inst.out`) | Via global or program access, vendor-dependent |
| Primary result | Return value | Output variables | Output variables or globals |

### Call Syntax

#### Formal Calls

A **formal call** names each parameter and may list them in any order.

```pascal
(* Function *)
result := FC_Clamp(value := rawIn, lo := 0.0, hi := 100.0);

(* Function Block: ':=' for inputs and in-outs, '=>' for outputs *)
mtr(cmdStart := iStart,
    feedbackRun := iFbk,
    samples := sampleBuffer,        (* VAR_IN_OUT: must be a variable *)
    runCmd => qMotor,               (* VAR_OUTPUT captured *)
    fault  => alarm);
```

#### Non-Formal Calls

A **non-formal call** passes values positionally in declaration order.

```pascal
result := FC_Clamp(rawIn, 0.0, 100.0);
```

Non-formal calls break silently when an interface changes, and they are less readable. The standard permits them for Functions, and discourages them for Function Blocks. Formal calls are preferred.

#### Unconnected Parameters

| Parameter kind | If left out of a call |
| --- | --- |
| Function input | Declared default applies |
| FB input | Previous value is kept |
| Output | Allowed to be unconnected |
| In Out | Not allowed to be omitted |

#### Graphical Languages

In Function Block Diagram and Ladder, inputs appear on the left of a block, outputs on the right, and in-outs are drawn as a connection that passes through the block (on the left and also reflected on the right). An in-out must be wired to a variable.

```text
Function Block Diagram (textual description):

  iStart   --> cmdStart     +----------+   runCmd --> qMotor
  iFbk     --> feedbackRun  | FB_Motor |   fault  --> alarm
  buffer  <--> samples      +----------+
                              instance: mtr
```

### Data Types in Parameters

| Parameter data type | Input | Output | In Out | Notes |
| --- | --- | --- | --- | --- |
| Elementary (BOOL, INT, DINT, REAL, TIME) | Yes | Yes | Yes | Copied for input and output; referenced for in-out |
| Derived (STRUCT, ENUM, ARRAY, STRING) | Yes | Yes | Yes | Large types are costly to copy as input or output, so prefer in-out |
| Function Block instance | Platform and edition dependent | Platform dependent | Yes (standard) | Pass as in-out for generic handling |
| Pointer or reference types | Platform dependent | Platform dependent | Platform dependent | CODESYS and TwinCAT provide `POINTER TO` and `REFERENCE TO` |
| Generic types (`ANY_NUM`, `ANY`) | Yes (standard functions) | Yes | Limited | Generic parameters are mainly for standard functions and library design, with platform-specific support |

**Key Points**

- Arrays and strings passed as `VAR_INPUT` are copied on every call, which costs time and memory proportional to their size. The cost depends on the controller.
- When passing an array by `VAR_IN_OUT`, the bounds and element type typically must match the formal declaration exactly. Some platforms accept variable-length arrays (`ARRAY[*]`) in Edition 3 and vendor extensions.
- A `STRING` in-out parameter must usually match the declared string length. Mismatched lengths cause compile errors or truncation, depending on the platform.

### Timing of Copies and Evaluation Order

For a call to a Function or Function Block in a textual language, the sequence is generally:

1. Input arguments are evaluated.
2. Input values are copied to the callee's inputs.
3. In-out references are bound.
4. The callee body executes.
5. Output values are available to the caller (and copied into destinations if `=>` is used).

```mermaid
sequenceDiagram
    participant C as Caller
    participant U as Called POU
    C->>U: 1. Evaluate and copy VAR_INPUT values
    C->>U: 2. Bind VAR_IN_OUT references
    Note over U: 3. Body executes (reads inputs, writes outputs, modifies in-outs)
    U-->>C: 4. VAR_OUTPUT values available
    Note over C: In-out changes already visible in the caller's variable
```

Exact copy timing (for example, whether outputs are copied at the end of the call or accessed in place) is implementation-dependent. [Inference] The observable effect in a single-task program is the same, but timing can matter when a preempting task reads an output mid-call, so avoid relying on mid-call visibility.

### Vendor Implementations

| Platform | Input | Output | In Out | Notes |
| --- | --- | --- | --- | --- |
| CODESYS and TwinCAT 3 | `VAR_INPUT` | `VAR_OUTPUT` | `VAR_IN_OUT` | Closest to IEC; also `VAR_INPUT CONSTANT`, `REFERENCE TO`, and `POINTER TO` |
| Siemens TIA Portal (S7-1200/1500) | `Input` | `Output` | `InOut` | FB `InOut` for structured types is passed by reference. FC and FB share these sections; FC also has `Return` |
| Siemens classic STEP 7 | `IN` | `OUT` | `IN_OUT` | Complex types in `IN`/`OUT` may be passed by reference internally; behavior is documented per CPU family [Inference] |
| Rockwell Studio 5000 AOI | Input | Output | InOut | An AOI also has Local parameters. Input and Output are part of the AOI tag; InOut is by reference |
| Rockwell `JSR`/`SBR`/`RET` | Input parameters on `JSR` | Return parameters on `RET` | Not available | Parameters copied by value |
| Schneider Control Expert DFB | Input | Output | Input/Output (In-out) | DFB parameters |
| Mitsubishi GX Works3 FB | `VAR_INPUT` | `VAR_OUTPUT` | `VAR_IN_OUT` | IEC style labels |
| Omron Sysmac Studio | `Input` | `Output` | `In-Out` | IEC style |

**Key Points**

- Rockwell AOI **Required** and **Visible** flags control whether a parameter must be wired on the instruction and whether it is displayed. Support for required parameters is specific to AOIs.
- Siemens FB inputs that are not wired keep their previous values, as with other IEC systems. Siemens FCs have no memory, so unwired FC inputs take the data type's default unless a default is declared.
- Rockwell AOI Input parameters are copied into the instance tag during execution. Large structure inputs are better handled by `InOut` to avoid copies. Exact copy behavior depends on the controller and software version.

### Parameter Design Guidelines

| Guideline | Rationale |
| --- | --- |
| Use **inputs** for anything the unit only needs to read | Makes read-only intent explicit and keeps the unit free of side effects on the caller |
| Use **outputs** for results the caller consumes | Clear data flow out of the unit |
| Use **in-out** only for data that must be modified in place, or large types | Avoids hidden side effects and unnecessary copies |
| Give **fail-safe defaults** to enable and permissive inputs | An omitted input must not start equipment by accident |
| Keep interfaces **small and cohesive** | Fewer parameters are easier to wire and test |
| Group related values into a **structure** passed in one parameter | Reduces wiring errors; consider in-out for large structures |
| Use **descriptive names with units** (`flowRate_m3h`, `timeout`) | Interfaces document themselves |
| Document **range, units, and meaning** of each parameter | Prevents misuse |
| Prefer **formal calls** | Resilient to interface changes |
| Avoid hidden **global variables** in reusable units | Parameters make dependencies visible |
| Validate inputs inside the unit | A reusable unit should tolerate out-of-range or invalid values |
| Assign **every output on every path** | Avoids stale or undefined results |
| Version library blocks when the interface changes | Changing parameter order or type breaks non-formal calls and instance data |

#### Choosing the Direction

```mermaid
flowchart TD
    A["New parameter"] --> B{"Does the unit need to modify the caller's variable in place?"}
    B -- "Yes" --> IO["Use VAR_IN_OUT"]
    B -- "No" --> C{"Does the unit only read the value?"}
    C -- "Yes" --> D{"Is the value a large array, structure, or string?"}
    D -- "Yes, copying is costly" --> IO2["Consider VAR_IN_OUT, document it as read-only by convention"]
    D -- "No" --> IN["Use VAR_INPUT"]
    C -- "No, it produces a result" --> OUT["Use VAR_OUTPUT (or the return value of a Function)"]
```

A read-only use of `VAR_IN_OUT` for efficiency is a common pattern, but nothing in the language enforces read-only use, so a comment or naming convention (for example a prefix) should state the intent. Edition 3 and some platforms support `VAR_IN_OUT CONSTANT` to make this enforceable. Check the target.

### Worked Example: Batch Dosing Unit

**Example**

A dosing station adds a recipe quantity of an ingredient. The design uses one Function Block with all three parameter directions:

- **Inputs**: start command, target quantity, flow-meter pulse count, pulses per litre, and a fault reset.
- **Outputs**: valve command, dosing complete flag, fault flag, and the delivered quantity.
- **In Out**: a shared batch log structure that the block updates with the delivered quantity, so there is one authoritative copy.

The delivered quantity is computed from the pulse count:

$$Q_{del} = \frac{N_{pulses}}{K}$$

where $N_{pulses}$ is the pulses counted since the start of the dose and $K$ is the meter factor in pulses per litre. For example, $N_{pulses} = 4500$ and $K = 90$ give $Q_{del} = 50.0$ litres.

Data types:

```pascal
TYPE ST_BatchLog :
STRUCT
    totalLitres : REAL;
    doseCount   : UDINT;
END_STRUCT
END_TYPE
```

Function Block:

```pascal
FUNCTION_BLOCK FB_Dose
VAR_INPUT
    start        : BOOL;                 (* edge-triggered start *)
    targetLitres : REAL;                 (* recipe quantity *)
    pulseCount   : UDINT;                (* free-running meter counter *)
    pulsesPerL   : REAL := 90.0;         (* meter factor K *)
    faultReset   : BOOL;
END_VAR
VAR_OUTPUT
    valveCmd  : BOOL;
    done      : BOOL;
    fault     : BOOL;
    delivered : REAL;
END_VAR
VAR_IN_OUT
    log : ST_BatchLog;                   (* caller-owned batch log, updated in place *)
END_VAR
VAR
    rtStart    : R_TRIG;
    rtReset    : R_TRIG;
    startCount : UDINT;
    dosing     : BOOL;
    tonNoFlow  : TON;
    lastCount  : UDINT;
END_VAR

rtStart(CLK := start);
rtReset(CLK := faultReset);

(* Defaults assigned every call so no output goes stale *)
done := FALSE;

IF rtReset.Q THEN
    fault := FALSE;
END_IF;

(* Validate inputs *)
IF pulsesPerL <= 0.0 OR targetLitres <= 0.0 THEN
    fault := TRUE;
END_IF;

(* Start a dose *)
IF rtStart.Q AND NOT dosing AND NOT fault THEN
    dosing     := TRUE;
    startCount := pulseCount;
    lastCount  := pulseCount;
    delivered  := 0.0;
END_IF;

IF dosing THEN
    delivered := UDINT_TO_REAL(pulseCount - startCount) / pulsesPerL;

    (* No-flow supervision: pulses must keep advancing while the valve is open *)
    tonNoFlow(IN := (pulseCount = lastCount), PT := T#5s);
    lastCount := pulseCount;

    IF tonNoFlow.Q THEN
        fault  := TRUE;
        dosing := FALSE;
    ELSIF delivered >= targetLitres THEN
        dosing           := FALSE;
        done             := TRUE;
        log.totalLitres  := log.totalLitres + delivered;   (* modifies caller's data *)
        log.doseCount    := log.doseCount + 1;
    END_IF;
ELSE
    tonNoFlow(IN := FALSE, PT := T#5s);
END_IF;

valveCmd := dosing AND NOT fault;
END_FUNCTION_BLOCK
```

Program using the block:

```pascal
PROGRAM PRG_Dosing
VAR
    dose1    : FB_Dose;
    batchLog : ST_BatchLog;
END_VAR
VAR_EXTERNAL
    iStartDose  : BOOL;
    iMeterCount : UDINT;
    iReset      : BOOL;
    qDoseValve  : BOOL;
    recipeQty   : REAL;
END_VAR

dose1(start        := iStartDose,
      targetLitres := recipeQty,
      pulseCount   := iMeterCount,
      pulsesPerL   := 90.0,
      faultReset   := iReset,
      log          := batchLog,         (* in-out: must be a variable *)
      valveCmd     => qDoseValve);
END_PROGRAM
```

**Output**

Scenario: `recipeQty = 50.0`, `pulsesPerL = 90.0`, so the dose completes at 4500 pulses. The meter counter starts at 1000 when the dose begins. A scan is one call.

| Event | `pulseCount` | `delivered` (L) | `valveCmd` | `done` | `batchLog.totalLitres` | `batchLog.doseCount` |
| --- | --- | --- | --- | --- | --- | --- |
| Idle | 1000 | 0.0 | FALSE | FALSE | 0.0 | 0 |
| Start pulse | 1000 | 0.0 | TRUE | FALSE | 0.0 | 0 |
| Mid dose | 3250 | 25.0 | TRUE | FALSE | 0.0 | 0 |
| Last scan before target | 5490 | 49.9 | TRUE | FALSE | 0.0 | 0 |
| Target reached | 5500 | 50.0 | FALSE | TRUE (one scan) | 50.0 | 1 |
| Next scan | 5500 | 50.0 | FALSE | FALSE | 50.0 | 1 |

At the scan where the target is reached, `done` is TRUE for exactly one scan because the body assigns `done := FALSE` at the top of every call, and the log is updated once, through the in-out reference, so `batchLog` in the program shows the new totals immediately. The delivered quantity of 50.0 L at pulse count 5500 follows from $(5500 - 1000)/90 = 50.0$. Between those scans, intermediate values such as the 49.9 L figure are computed the same way, for example $(5490 - 1000)/90 \approx 49.9$.

If the meter stops producing pulses while the valve is open, the no-flow timer expires after 5 s, `fault` latches, and `valveCmd` drops. `faultReset` clears the fault. Because the log is an in-out, an unconnected `log` would be a compile error rather than a silent runtime fault.

### Testing and Verification

- **Input defaults**: call the block with inputs omitted (Function) and confirm defaults apply. Repeat with an FB and confirm previous values persist.
- **Output coverage**: drive every branch and confirm each output is assigned on all paths.
- **In-out effects**: compare the caller's variable before and after the call and verify only the intended members changed.
- **Aliasing**: confirm that no call binds one variable to two in-out parameters.
- **Boundary values**: test zero, negative, and maximum values for each input, such as `pulsesPerL = 0.0`.
- **Interface change tests**: after reordering or retyping a parameter, check all callers, especially non-formal calls.
- **Multi-task checks**: if an in-out variable is reachable from two tasks, verify consistency under stress. A clean run is not proof of freedom from races.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Assuming an omitted FB input reverts to its default | Stale input values persist | Pass every input each call |
| Leaving a Function's return value unassigned on some path | Undefined result | Assign on every branch, initialize at the top |
| Output assigned only in an `IF` branch | Stale output when the branch is skipped | Assign defaults first |
| Passing a literal or expression to `VAR_IN_OUT` | Compile error | Bind a variable |
| Copying a large array or structure through `VAR_INPUT` | Extra scan time and memory | Use `VAR_IN_OUT` with a read-only convention |
| Modifying an in-out without documenting it | Hidden side effects for callers | Document and name accordingly |
| Binding one variable to two in-out parameters | Aliasing surprises | Use separate variables or a copy |
| Using non-formal calls with a changing interface | Silent mis-wiring after an edit | Use formal calls |
| Mismatched array bounds or string length on in-out | Compile error or truncation | Match the declared type exactly |
| Reading an FB output before the instance has been called | Value is the initial or last value, not current | Call the instance first in the scan |
| Defaulting a permissive or enable input to an unsafe value | Equipment may start unexpectedly | Choose fail-safe defaults |
| Reordering parameters in a shipped library block | Breaks positional callers and existing instance data | Add parameters at the end, and version the block |
| Relying on mid-call output visibility from another task | Inconsistent reads | Read outputs only after the call completes, or use a hand-off |
| Writing a physical address inside a reusable block | Poor portability | Map I/O in the program and pass signals by parameter |

### Conclusion

Input, output, and in-out parameters define how a POU exchanges data with its caller. Inputs pass values in by copy and are read-only to the callee. Outputs deliver results, persist in Function Block instances, and in Functions are carried mainly by the return value. In-outs pass a reference to a caller-owned variable that the callee can read and modify, which suits large data and generic handlers but requires care because it hides side effects. The key behavioral difference to remember is that an omitted input takes its default in a Function but keeps its previous value in a Function Block. Good interface design keeps parameters few and well named, uses the narrowest direction that works, assigns every output on every path, chooses fail-safe defaults, and prefers formal calls. Vendors use different keywords and impose different restrictions on data types, instance passing, and copy behavior, so confirm the details against the target controller's documentation.

**Related Topics**

- Programs, Functions, and Function Blocks (IEC 61131-3 POU types)
- Instance Data and Reentrancy
- Local, Temporary, Static, and Constant Variables
- Global Variables and `VAR_EXTERNAL`
- Formal and Non-Formal Call Syntax
- User-Defined Data Types: Structures, Enumerations, and Arrays
- Pointers and References in CODESYS and TwinCAT
- Add-On Instruction Parameters and Visibility Flags
- Siemens FB, FC, and Instance Data Block Interfaces
- Generic Data Types and Overloading
- Interface Versioning and Library Management
- Inter-Task Data Exchange and Atomic Access
## Creating and Instantiating Custom Function Blocks


### Overview

A **custom function block (FB)** is a user-defined, stateful **Program Organization Unit (POU)**: the standard's reusable code container, consisting of a declaration part and a body. An FB is a **type** (a template). It becomes usable only when you create an **instance**, which is a variable of that FB type. Each instance owns a private copy of the FB's internal data, so the same logic can serve many devices (pumps, valves, drives) while each device keeps its own state, timers, and latches.

In **Function Block Diagram (FBD)**, the IEC 61131-3 graphical data-flow language, a custom FB is drawn exactly like a standard block: a rectangle with the instance name above it, input pins on the left, and output pins on the right. The FB body itself may be written in any of the five IEC 61131-3 languages, and the caller does not need to know which.

A **scan** is one cycle of the PLC runtime: read inputs, evaluate logic, write outputs. An FB updates its state only when its instance is executed, so instances should be called every scan.

**Key Points**

- Creating an FB means defining its type once. Instantiating means declaring one variable of that type per use.
- Instance data persists between calls. This distinguishes an FB from a **function**, which is stateless and re-initializes its local variables on every call.
- Editor workflows, library formats, and extension features (methods, interfaces, inheritance) vary by vendor. Behavior and syntax may vary by product and version.

### Function vs Function Block vs Program

| Aspect | Function | Function Block | Program |
| --- | --- | --- | --- |
| Keyword | `FUNCTION` | `FUNCTION_BLOCK` | `PROGRAM` |
| Internal memory between calls | No | Yes, per instance | Yes, per instance |
| Instantiated | No (called directly) | Yes (declared as a variable) | Once, bound to a task in a resource |
| Result returned via | Function name | Output variables | Output variables or globals |
| Can instantiate FBs | No | Yes | Yes |
| Typical use | Stateless calculations | Reusable stateful device logic | Top-level application wiring |

Choose an FB whenever the logic needs memory (timers, edge detection, counters, latches, state machines) or must be reused for several devices.

### Anatomy of an FB Declaration

```iecst
FUNCTION_BLOCK <Name>
    VAR_INPUT      ... END_VAR    (* values supplied by the caller, passed by value *)
    VAR_OUTPUT     ... END_VAR    (* values returned to the caller *)
    VAR_IN_OUT     ... END_VAR    (* caller variables passed by reference, read and written *)
    VAR            ... END_VAR    (* private internal state *)
    VAR_TEMP       ... END_VAR    (* re-initialized on every execution *)
    (* body: ST, LD, FBD, IL, or SFC *)
END_FUNCTION_BLOCK
```

| Section | Purpose | Notes |
| --- | --- | --- |
| `VAR_INPUT` | Parameters supplied by the caller | Give defaults so call sites stay short |
| `VAR_OUTPUT` | Results and status | Persist between calls, readable as `Inst.Output` |
| `VAR_IN_OUT` | Reference to a caller variable | Requires a real variable, not a literal or expression. Suits structures and arrays |
| `VAR` | Private state and nested instances | Not visible outside the instance in the base standard |
| `VAR_TEMP` | Scratch values | Undefined at the start of each execution unless assigned |
| `CONSTANT` / `RETAIN` qualifiers | Read-only values, retained values | Retention semantics vary by platform |

### Step-by-Step: Creating a Custom Function Block

```mermaid
flowchart TD
    A[1. Define the responsibility: one device or behavior] --> B[2. Design the interface: inputs, outputs, in-outs]
    B --> C[3. Declare internal state and nested instances]
    C --> D[4. Write the body in ST, FBD, LD, or SFC]
    D --> E[5. Test the type in isolation]
    E --> F[6. Instantiate per device in the calling program]
    F --> G[7. Wire inputs and outputs, call every scan]
```

1. **Define the responsibility.** One FB should model one device or one cohesive behavior (a valve, a motor, a debounced input).
2. **Design the interface first.** List what the caller must supply, what it needs back, and what status it should see. Keep hardware addresses out of the interface.
3. **Declare internal state.** Latches, timers, previous values, and nested FB instances go in `VAR`.
4. **Write the body.** Use the language that best fits the logic.
5. **Test the type in isolation** before rolling it out to many instances.
6. **Instantiate** it once per real device.
7. **Wire and call** each instance every scan.

### Worked Example 1: Reusable Motor Controller

**Definition**

```iecst
FUNCTION_BLOCK MotorCtrl
VAR_INPUT
    Start      : BOOL;                (* momentary start request *)
    Stop_Ok    : BOOL := TRUE;        (* TRUE when no stop requested *)
    Overload_Ok: BOOL := TRUE;        (* TRUE when healthy *)
    Run_Fbk    : BOOL;                (* contactor or drive feedback *)
    FbkTime    : TIME := T#3s;        (* allowed time for feedback *)
END_VAR
VAR_OUTPUT
    Run_Cmd    : BOOL;
    Fbk_Fault  : BOOL;
END_VAR
VAR
    FbkTmr     : TON;
END_VAR

(* Seal-in run command, stop dominant, blocked by feedback fault *)
Run_Cmd := (Start OR Run_Cmd) AND Stop_Ok AND Overload_Ok AND NOT Fbk_Fault;

(* Supervise feedback: commanded but no feedback within FbkTime *)
FbkTmr(IN := Run_Cmd AND NOT Run_Fbk, PT := FbkTime);
IF FbkTmr.Q THEN
    Fbk_Fault := TRUE;
END_IF;

(* Fault clears only when the run request has been removed *)
IF NOT Run_Cmd AND NOT Start THEN
    Fbk_Fault := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

The logic in Boolean form:

$$Run\_Cmd = (Start \lor Run\_Cmd) \land Stop\_Ok \land Overload\_Ok \land \lnot Fbk\_Fault$$

**Instantiation**

```iecst
PROGRAM Main
VAR
    Pump1 : MotorCtrl;
    Pump2 : MotorCtrl;
    Fan1  : MotorCtrl;

    Pump1_Start_PB  AT %IX0.0 : BOOL;
    Pump1_Stop_Ok   AT %IX0.1 : BOOL;
    Pump1_Ovl_Ok    AT %IX0.2 : BOOL;
    Pump1_Run_Fbk   AT %IX0.3 : BOOL;
    Pump1_Contactor AT %QX0.0 : BOOL;
END_VAR

Pump1(Start := Pump1_Start_PB,
      Stop_Ok := Pump1_Stop_Ok,
      Overload_Ok := Pump1_Ovl_Ok,
      Run_Fbk := Pump1_Run_Fbk,
      FbkTime := T#2s);

Pump1_Contactor := Pump1.Run_Cmd;
END_PROGRAM
```

`Pump1`, `Pump2`, and `Fan1` each contain their own `FbkTmr`, seal-in state, and fault latch. A feedback fault on `Pump1` does not affect `Pump2`.

**FBD Representation of the Call**

```plaintext
                         Pump1
                    +-------------+
 Pump1_Start_PB ----| Start       |
 Pump1_Stop_Ok  ----| Stop_Ok     |---- Run_Cmd ----- Pump1_Contactor
 Pump1_Ovl_Ok   ----| Overload_Ok |---- Fbk_Fault --- Pump1_Fault
 Pump1_Run_Fbk  ----| Run_Fbk     |
 T#2s           ----| FbkTime     |
|  MotorCtrl  |
                    +-------------+
```

### Instance Model

```mermaid
flowchart LR
    T[FUNCTION_BLOCK type: MotorCtrl] --> I1[Instance: Pump1]
    T --> I2[Instance: Pump2]
    T --> I3[Instance: Fan1]
    I1 --> D1[(Own data: Run_Cmd, Fbk_Fault, FbkTmr)]
    I2 --> D2[(Own data: Run_Cmd, Fbk_Fault, FbkTmr)]
    I3 --> D3[(Own data: Run_Cmd, Fbk_Fault, FbkTmr)]
```

The code of the type is shared, while the data is private to each instance. This is why an instance must never be used for two unrelated purposes.

### Calling Conventions

| Style | Example | Notes |
| --- | --- | --- |
| Formal call (named parameters) | `Pump1(Start := PB, FbkTime := T#2s);` | Preferred. Order-independent and self-documenting |
| Non-formal call (positional) | `Pump1(PB, Stop_Ok, ...)` | Fragile if the interface changes. Support varies by tool |
| Omitted inputs | `Pump1(Start := PB);` | Omitted inputs keep their declared default or their last value, depending on the tool. Behavior varies. [Unverified: confirm how the target tool treats omitted inputs on subsequent calls.] |
| Reading outputs | `x := Pump1.Run_Cmd;` | Outputs are accessed through the instance name |
| Setting inputs without a call | `Pump1.Start := TRUE;` | Permitted by some tools, but the value takes effect only at the next call, and the base standard restricts writing inputs from outside |

A **formal call** executes the FB body once. Outputs reflect the state after that execution.

### Worked Example 2: Custom FB Built in FBD Style (Debounced Input With Edge Output)

**Interface**

```iecst
FUNCTION_BLOCK DebounceEdge
VAR_INPUT
    Raw       : BOOL;
    DebTime   : TIME := T#50ms;
END_VAR
VAR_OUTPUT
    Clean     : BOOL;    (* filtered level *)
    Rising    : BOOL;    (* one-scan pulse on clean rising edge *)
    Falling   : BOOL;    (* one-scan pulse on clean falling edge *)
END_VAR
VAR
    OnDly     : TON;
    OffDly    : TOF;
    RTrig     : R_TRIG;
    FTrig     : F_TRIG;
END_VAR
(* Body drawn in FBD *)
END_FUNCTION_BLOCK
```

**Body drawn as an FBD network**

```plaintext
 Raw ----+---| TON    |-- Q --+
|   | (OnDly)|       |    +------+
|   +--------+       +----| OR   |---- Clean_Level ---+
|   +--------+       |    +------+                    |
         +---| TOF    |-- Q --+                                |
| (OffDly)|                                       |
|
 Clean_Level ---+--------------------------------------- Clean (output)
|   +--------+                                 
                +---| R_TRIG |-- Q ---- Rising (output)
|   +--------+
                +---| F_TRIG |-- Q ---- Falling (output)
                    +--------+
```

An equivalent ST body:

```iecst
OnDly(IN := Raw, PT := DebTime);
OffDly(IN := Raw, PT := DebTime);
Clean := OnDly.Q OR OffDly.Q;

RTrig(CLK := Clean);
FTrig(CLK := Clean);
Rising  := RTrig.Q;
Falling := FTrig.Q;
```

This uses `TON OR TOF` in a simplified form, which is illustrative rather than a complete debouncer, since the exact filter shape needed depends on the signal. [Unverified: verify the filtering behavior against the real signal and task cycle time.]

**Usage as a single block**

```iecst
VAR
    PartSensor   : DebounceEdge;
    PartCounter  : CTU;
END_VAR

PartSensor(Raw := Photoeye_In, DebTime := T#20ms);
PartCounter(CU := PartSensor.Rising, RESET := Reset_PB, PV := 100);
```

The network that would have needed four blocks at every sensor is now one block per sensor.

### Worked Example 3: Function Block With `VAR_IN_OUT` and Nested Instances

`VAR_IN_OUT` passes a reference, which avoids copying structures and allows the FB to modify the caller's data.

```iecst
TYPE
    ST_Recipe : STRUCT
        Setpoint  : REAL;
        HoldTime  : TIME;
        Enabled   : BOOL;
    END_STRUCT;
END_TYPE

FUNCTION_BLOCK HoldStage
VAR_INPUT
    Trigger   : BOOL;
    Actual    : REAL;
    Tol       : REAL := 0.5;
END_VAR
VAR_IN_OUT
    Recipe    : ST_Recipe;
END_VAR
VAR_OUTPUT
    Done      : BOOL;
END_VAR
VAR
    HoldTmr   : TON;
    InBand    : BOOL;
END_VAR

InBand := Recipe.Enabled AND (ABS(Actual - Recipe.Setpoint) <= Tol);
HoldTmr(IN := Trigger AND InBand, PT := Recipe.HoldTime);
Done := HoldTmr.Q;
END_FUNCTION_BLOCK
```

```iecst
VAR
    Reactor1Recipe : ST_Recipe := (Setpoint := 75.0, HoldTime := T#10m, Enabled := TRUE);
    Stage1         : HoldStage;
END_VAR

Stage1(Trigger := Heating_On, Actual := Temp_C, Recipe := Reactor1Recipe);
```

**Key Points**

- The `VAR_IN_OUT` actual parameter must be a declared variable. A literal or expression is not permitted.
- `HoldTmr` is a **nested instance**: it lives inside `Stage1`, so each `HoldStage` instance owns its own timer.
- The FB depends only on its interface, with no direct hardware addressing.

### Instance Storage Locations

| Where Declared | Lifetime | Typical Use |
| --- | --- | --- |
| `VAR` in a Program | Program instance lifetime | Application-level devices |
| `VAR` in another FB | Lifetime of the containing instance | Nested helper blocks |
| `VAR_GLOBAL` | Resource or configuration lifetime | Shared devices accessed via `VAR_EXTERNAL` |
| `VAR RETAIN` / `PERSISTENT` | Survives restart (and downloads for persistent), per platform | Counters and totals |
| Array of FB instances | Same as the containing scope | Many identical devices |

**Arrays of Instances**

```iecst
VAR
    Pumps : ARRAY[1..4] OF MotorCtrl;
    i     : INT;
END_VAR

FOR i := 1 TO 4 DO
    Pumps[i](Start := Start_Cmd[i],
             Stop_Ok := Stop_Ok_In[i],
             Overload_Ok := Ovl_Ok_In[i],
             Run_Fbk := Run_Fbk_In[i]);
    Run_Out[i] := Pumps[i].Run_Cmd;
END_FOR;
```

Each array element is a separate instance with its own state. Array support for FB instances, and FB calls inside loops, vary by vendor. [Unverified: confirm support and any restrictions in the target tool.]

### Interface Design Guidelines

| Guideline | Reason |
| --- | --- |
| Keep hardware addresses out of the FB | Improves portability and testability. Map I/O in the calling program |
| Give inputs safe defaults | Unwired inputs then produce a predictable, safe state |
| Name signals for their TRUE meaning (`Stop_Ok`, `Guard_Closed`) | Keeps expressions readable and supports fail-safe NC wiring |
| Separate command, status, and fault outputs | Clear semantics for callers and HMI |
| Use `VAR_IN_OUT` for large structures or arrays | Avoids copying |
| Keep the interface small and cohesive | Large interfaces indicate an FB doing too much |
| Document units, ranges, and one-scan pulses in comments | Removes ambiguity for users |
| Use enumerations for modes and states | Prevents magic numbers |
| Keep internal variables private | Callers depend only on the interface, so internals can change |
| Avoid writing to inputs inside the body | Restricted by the standard, and confusing for callers |

### Execution and Ordering Considerations

| Situation | Effect |
| --- | --- |
| Instance not called in a scan | State (timers, edge memory, latches) does not update and can go stale |
| Instance called twice per scan | Second call re-runs the body with new inputs, corrupting the first call's timing and edges |
| Consumer of an output placed above the FB call | Consumer sees the previous scan's value (one-scan lag) |
| Input variable written after the FB call | FB sees the previous scan's input |
| FB with `EN` FALSE (in LD or FBD) | Body is skipped and state does not update |
| Multiple tasks calling the same instance | Not supported safely. Give each instance a single owning task |

```mermaid
flowchart TD
    A[Compute or read inputs] --> B[Call FB instance once]
    B --> C[Read instance outputs]
    C --> D[Drive physical outputs]
```

Place the call after the logic that produces its inputs and before the logic that uses its outputs, and call it exactly once per scan.

### Initialization and Retention

- Declared initial values (`Tol : REAL := 0.5;`) apply at cold start.
- Instance-level initialization can override defaults: `Pump1 : MotorCtrl := (FbkTime := T#5s);`. Support varies by tool.
- Do not retain run commands or latched motion outputs, since equipment may restart when power returns. Retain only state that must persist.
- Provide an explicit reset or initialization input where the FB has internal latched state that a restart might leave stale.
- Edge and timer memory inside the FB may need first-scan handling to avoid a false event at startup.

```iecst
VAR RETAIN
    RunHours : UDINT;        (* must survive restart *)
END_VAR
```

[Unverified: initial value handling, retention semantics, and download behavior vary by platform.]

### Testing Custom Function Blocks

| Technique | Description |
| --- | --- |
| Truth-table and scenario tests | Drive inputs through defined sequences and compare outputs scan by scan |
| Test harness program | A small program that instantiates the FB and steps inputs |
| Boundary tests | Presets of zero, very short times, simultaneous set and reset, and both stop and start |
| Multiple-instance test | Instantiate two copies and confirm they do not interfere |
| Restart test | Verify behavior after cold start, warm start, and download |
| Regression suite | Re-run tests whenever the FB or its libraries change |

**Example Scenario Table for `MotorCtrl`**

| Scan | Start | Stop_Ok | Run_Fbk | Run_Cmd | Fbk_Fault | Explanation |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | FALSE | TRUE | FALSE | FALSE | FALSE | Idle |
| 2 | TRUE | TRUE | FALSE | TRUE | FALSE | Started |
| 3 | FALSE | TRUE | TRUE | TRUE | FALSE | Held by seal-in, feedback present |
| 4 | FALSE | FALSE | TRUE | FALSE | FALSE | Stop breaks the seal |
| 5 | TRUE | TRUE | FALSE | TRUE | FALSE | Restarted |
| n (after `FbkTime`) | FALSE | TRUE | FALSE | FALSE | TRUE | Feedback timeout latches the fault and drops the command |

### Packaging and Reuse

| Mechanism | Description | Limitation |
| --- | --- | --- |
| Project library / library manager | Store FB types in a versioned library referenced by projects | Library formats are vendor specific |
| PLCopen XML export | Vendor-neutral exchange of POUs and types | Tool support and completeness vary |
| Copy of source text (ST) | Simple transfer of FB definitions | Requires manual adaptation of declarations and library calls |
| Templates and instance generators | Create many instances consistently | Tool specific |

Version each FB library, record interface changes, and avoid changing the interface of a released FB in a way that breaks existing call sites. Adding an input with a safe default is usually compatible. Removing or retyping a pin is not. [Inference: interface stability matters more over the project lifetime than internal optimization.]

### Object-Oriented Extensions (Edition 3)

Edition 3 of IEC 61131-3 extends FBs with **methods**, **interfaces**, **inheritance** (`EXTENDS`), and access specifiers. Support varies by vendor.

```iecst
FUNCTION_BLOCK BaseValve
VAR_INPUT  Open_Req : BOOL; END_VAR
VAR_OUTPUT Is_Open  : BOOL; END_VAR
END_FUNCTION_BLOCK

FUNCTION_BLOCK ProportionalValve EXTENDS BaseValve
VAR_INPUT  Position : REAL; END_VAR
END_FUNCTION_BLOCK
```

[Unverified: keyword spelling, supported features, and restrictions differ across vendor implementations.]

### Best Practices

- Model one device or behavior per FB, and name it for that device (`MotorCtrl`, `ValveCtrl`).
- Design and document the interface before writing the body.
- Keep FBs **hardware independent**. Map physical I/O only in the top-level program.
- Provide safe input defaults and explicit reset or clear paths for internal latches and faults.
- Instantiate one FB instance per physical device, and never share an instance between unrelated uses.
- Call each instance exactly once per scan, outside skipped regions, with inputs prepared above and outputs consumed below.
- Prefer formal (named-parameter) calls.
- Give each output variable one writer, and derive outputs in one place inside the FB.
- Use nested standard FBs (`TON`, `R_TRIG`, `SR`, `RS`) inside custom FBs, each dedicated to one purpose.
- Test the FB in isolation and with multiple instances before deployment.
- Version libraries and keep interface changes backward compatible.
- Do not implement safety functions in standard custom FBs. Use certified safety components and libraries. [Unverified: required performance levels depend on the machine, region, and standards applied.]

### Common Pitfalls

- Using a **function** where memory is needed, then finding that timers and edge memory reset on every call.
- Declaring one instance and calling it for several devices, so their states interfere.
- Calling an instance twice per scan, or inside a conditional region, so its timers and edges misbehave.
- Embedding direct hardware addresses in the FB, tying it to one machine.
- Passing a literal or expression to a `VAR_IN_OUT` parameter.
- Assuming omitted inputs revert to defaults on every call, when some tools keep the last value.
- Reading outputs above the call and seeing a one-scan lag.
- Leaving internal latches with no reset path, or retaining latched run commands.
- Changing a released FB's interface and breaking existing instances.
- Building very large FBs with many unrelated inputs and outputs.
- Assuming methods, inheritance, arrays of instances, and instance initializers are supported identically on every platform.

**Conclusion**

Custom function blocks turn repeated, stateful logic into reusable, testable components. The workflow is consistent: define one clear responsibility, design a small hardware-independent interface, keep state and nested standard blocks private, write the body in the most suitable language, then instantiate one variable per device and call each instance once per scan. Sound results depend on giving every instance a single purpose, ordering calls so inputs are ready and outputs are consumed afterwards, choosing initialization and retention deliberately, and testing the type in isolation and in multiples before deployment.

**Related Topics**

- Function block diagram fundamentals
- Standard function blocks for logic, timing, and counting
- Program organization units: programs, functions, function blocks
- Variable declarations, scope, and retention qualifiers
- User-defined data types: structures, enumerations, arrays
- Function block libraries, versioning, and PLCopen XML exchange
- Object-oriented extensions: methods, interfaces, inheritance
- State machine design inside function blocks
- Unit testing and simulation for PLC function blocks
- Vendor equivalents (Rockwell Add-On Instructions, Siemens FB with instance data blocks, CODESYS POUs)
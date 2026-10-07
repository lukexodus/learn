## Calling functions and function blocks from structured text


### Overview

In IEC 61131-3, reusable logic is packaged into **Program Organization Units (POUs)**. Structured Text (ST) programs invoke two kinds of callable POUs:

| POU Type | Keyword | Memory Between Calls | Return Mechanism | Typical Use |
| --- | --- | --- | --- | --- |
| Function | `FUNCTION` | None (stateless) | Value assigned to the function name (plus optional extra outputs on some platforms) | Math, conversion, scaling, checksum, string utilities |
| Function Block (FB) | `FUNCTION_BLOCK` | Yes, stored in an *instance* | Outputs read from the instance | Timers, counters, edge detectors, PID, motor and valve control, state machines |

A function is *evaluated* inside an expression. A function block is *instantiated* once as a variable and then *called* repeatedly, and its internal state persists between calls. Getting the call syntax, instance management, parameter passing, and execution frequency right is central to writing correct ST, because most ST bugs in real projects involve misused instances (multiple calls per scan, conditional calls, or shared instances) rather than syntax errors.

**Key Points**

- Functions have no memory. Function blocks keep state in instance variables.
- Each function block *instance* is a separate variable with its own copy of state.
- Call every function block instance exactly once per scan unless a design specifically requires otherwise.
- Prefer formal (named) parameter syntax for readability and resilience to interface changes.
- Details such as function `VAR_OUTPUT` support, method-call syntax, and execution ordering rules vary by vendor. Verify against the target platform's documentation.

### Foundational Concepts

#### Interface and Body

Every POU has an **interface** (the declaration part listing inputs, outputs, and locals) and a **body** (the executable code, in any IEC language). The caller sees only the interface.

| Variable Section | Direction | Notes |
| --- | --- | --- |
| `VAR_INPUT` | Caller to callee | Read-only inside the callee |
| `VAR_OUTPUT` | Callee to caller | Written by the callee |
| `VAR_IN_OUT` | Both (by reference) | Must be connected to a writable variable; no literals or constants |
| `VAR` | Internal | Persistent in FBs; re-initialized per call in functions |
| `VAR_TEMP` | Internal | Exists only during the call |
| `VAR CONSTANT` | Internal | Fixed values |

#### Scan-Cycle Context

Calls execute inside the PLC scan cycle. A function or function block call runs to completion within the scan, which contributes to the total scan time:

$$T_{scan} = T_{input} + \sum_{i} T_{POU_i} + T_{output} + T_{overhead} < T_{watchdog}$$

Timing-dependent function blocks such as `TON` compare the system clock with a stored start time. They therefore progress in real time regardless of scan duration, but they can only *react* (update `Q`) when they are called. Calling a timer less often than the required resolution produces coarse or stale timing.

### Calling Functions

#### Formal Call (Named Parameters)

```iecst
rScaled := F_Scale(
    rIn     := rRaw,
    rInMin  := 0.0,
    rInMax  := 27648.0,
    rOutMin := 0.0,
    rOutMax := 100.0
);
```

- Inputs are bound by name with `:=`.
- Order of parameters does not matter.
- Omitted inputs take their declared default (or type default) values.
- The call is an expression and yields the return value.

#### Informal Call (Positional Parameters)

```iecst
rScaled := F_Scale(rRaw, 0.0, 27648.0, 0.0, 100.0);
```

Positional calls depend on parameter order exactly matching the declaration. A later change to the interface can silently misassign arguments of the same type. Formal calls are safer for anything beyond trivial functions. Mixing formal and informal styles in one call is not permitted by the standard.

#### Standard Functions

```iecst
rRoot  := SQRT(rValue);
rBig   := MAX(rA, rB);
rClamp := LIMIT(MN := 0.0, IN := rValue, MX := 100.0);
rSel   := SEL(G := xUseBackup, IN0 := rPrimary, IN1 := rBackup);
sJoin  := CONCAT('Pump', INT_TO_STRING(iId));
```

Extensible standard functions (`MAX`, `MIN`, `ADD`, `MUL`, `CONCAT`, `AND`, `OR`) accept a variable number of inputs in the standard, though vendor support for more than two inputs in ST varies. [Unverified: verify per platform.]

```iecst
rSum := ADD(rA, rB, rC, rD);     // extensible form (where supported)
rSum := rA + rB + rC + rD;       // operator form, always available
```

#### Defining a Function

```iecst
FUNCTION F_Clamp : REAL
VAR_INPUT
    rValue : REAL;
    rLo    : REAL;
    rHi    : REAL;
END_VAR

IF rValue < rLo THEN
    F_Clamp := rLo;
ELSIF rValue > rHi THEN
    F_Clamp := rHi;
ELSE
    F_Clamp := rValue;
END_IF;

END_FUNCTION
```

The return value is set by assigning to the function's own name. Some platforms also accept `RETURN` to exit early, and the value assigned so far is returned.

#### Functions Are Stateless

Local variables in a function do not keep values between calls. Attempting to use a function as a counter or a latch does not work:

```iecst
FUNCTION F_BadCounter : INT
VAR
    iCount : INT;             // re-initialized on every call
END_VAR
iCount := iCount + 1;         // always yields 1
F_BadCounter := iCount;
END_FUNCTION
```

Use a function block whenever state must persist. Some platforms allow `VAR` with `STATIC`-like behavior in functions as a vendor extension, but it breaks portability and thread-safety expectations, and is discouraged. [Unverified: vendor-specific.]

#### Function Outputs and Side Effects

The standard allows only one return value per function, though many platforms permit additional `VAR_OUTPUT` in functions:

```iecst
// Vendor-extension form (where supported)
xOk := F_TryDivide(rNum := 10.0, rDen := rD, rResult => rQuotient);
```

Functions should be free of side effects: the result depends only on inputs. Functions that write global variables or hardware outputs make expressions order-dependent and hard to test.

### Calling Function Blocks

#### Declaring an Instance

A function block type is a template. To use it, declare a variable of that type (an *instance*):

```iecst
VAR
    tmrStart  : TON;              // standard on-delay timer instance
    trigStart : R_TRIG;           // rising-edge detector instance
    cntParts  : CTU;              // up-counter instance
    fbMotor1  : FB_Motor;         // user-defined function block instance
    fbMotor2  : FB_Motor;         // a separate instance with its own state
END_VAR
```

Each instance holds its own inputs, outputs, and internal variables. `fbMotor1` and `fbMotor2` share code but not data.

```mermaid
flowchart LR
    T[FB type: FB_Motor code and interface] --> I1[Instance fbMotor1 own state]
    T --> I2[Instance fbMotor2 own state]
    T --> I3[Instance fbMotor3 own state]
    I1 --> O1[Outputs of motor 1]
    I2 --> O2[Outputs of motor 2]
    I3 --> O3[Outputs of motor 3]
```

#### Calling an Instance

```iecst
tmrStart(IN := xStartPB, PT := T#3s);

IF tmrStart.Q THEN
    xMotorRun := TRUE;
END_IF;

rElapsedSeconds := TIME_TO_REAL(tmrStart.ET) / 1000.0;
```

- The call executes the FB body once with the supplied inputs.
- Outputs are read after the call as `Instance.Output`.
- Inputs not listed in the call retain their previous values (the instance stores the last assigned input values), which is different from function behavior.

This last point is a frequent source of subtle bugs:

```iecst
tmrX(IN := TRUE, PT := T#5s);      // first call sets PT to 5 s
tmrX(IN := TRUE);                  // PT omitted: keeps 5 s from the previous call
```

Assign all inputs that matter on every call to make behavior explicit.

#### Output Capture With `=>`

```iecst
tmrStart(IN := xStartPB, PT := T#3s, Q => xDelayDone, ET => tElapsed);
trigStart(CLK := xSensor, Q => xSensorRising);
```

`:=` assigns inputs, and `=>` copies outputs to variables at the call. Both formal forms are part of the standard (output binding syntax is an Edition 3 feature on some platforms). Equivalently, read outputs afterward with dot notation.

#### Calling With `VAR_IN_OUT`

`VAR_IN_OUT` parameters pass a reference to a variable, so the callee reads and writes the caller's variable directly. This is efficient for large arrays and structures.

```iecst
FUNCTION_BLOCK FB_Normalize
VAR_IN_OUT
    aData : ARRAY[0..99] OF REAL;
END_VAR
VAR_INPUT
    rFactor : REAL;
END_VAR
VAR
    i : INT;
END_VAR

FOR i := 0 TO 99 DO
    aData[i] := aData[i] * rFactor;
END_FOR;

END_FUNCTION_BLOCK
```

```iecst
VAR
    aSamples : ARRAY[0..99] OF REAL;
    fbNorm   : FB_Normalize;
END_VAR

fbNorm(aData := aSamples, rFactor := 0.01);
```

A `VAR_IN_OUT` argument must be an actual variable (not a literal or expression), and array bounds and types must match the declaration exactly.

#### Accessing Instance Members

Inputs and outputs are accessible through the instance name:

```iecst
tmrStart.PT := T#5s;               // write an input outside the call (allowed on many platforms)
tmrStart(IN := xTrigger);          // call
xDone := tmrStart.Q;               // read output
```

The standard permits reading outputs from outside. Writing inputs from outside the call is permitted by the standard for inputs, but not for outputs, and some platforms restrict it. Internal `VAR` members are private.

### The Standard Function Blocks

| Block | Inputs | Outputs | Function |
| --- | --- | --- | --- |
| `TON` | `IN`, `PT` | `Q`, `ET` | On-delay timer: `Q` goes TRUE after `IN` is TRUE for `PT` |
| `TOF` | `IN`, `PT` | `Q`, `ET` | Off-delay timer |
| `TP` | `IN`, `PT` | `Q`, `ET` | Pulse timer |
| `CTU` | `CU`, `RESET`, `PV` | `Q`, `CV` | Up counter |
| `CTD` | `CD`, `LOAD`, `PV` | `Q`, `CV` | Down counter |
| `CTUD` | `CU`, `CD`, `RESET`, `LOAD`, `PV` | `QU`, `QD`, `CV` | Up/down counter |
| `R_TRIG` | `CLK` | `Q` | Rising edge (one-scan pulse) |
| `F_TRIG` | `CLK` | `Q` | Falling edge (one-scan pulse) |
| `SR` | `S1`, `R` | `Q1` | Set-dominant bistable |
| `RS` | `S`, `R1` | `Q1` | Reset-dominant bistable |

**Example: Combined use**

```iecst
VAR
    tmrDebounce : TON;
    trigPart    : R_TRIG;
    cntParts    : CTU;
    xSensor     : BOOL;
    xResetPB    : BOOL;
END_VAR

tmrDebounce(IN := xSensor, PT := T#50ms);         // debounce
trigPart(CLK := tmrDebounce.Q);                   // one pulse per part
cntParts(CU := trigPart.Q, RESET := xResetPB, PV := 100);

xBatchFull := cntParts.Q;
iCount     := cntParts.CV;
```

Each block is called once per scan, and outputs from earlier blocks feed later ones in program order.

### Execution Order and Data Flow

In ST, execution follows statement order. Outputs read after a call reflect the result of that call in the current scan. Reading an output *before* the call in the same scan yields the value from the previous scan.

```iecst
xA := tmrStart.Q;                          // previous scan's value
tmrStart(IN := xTrig, PT := T#2s);
xB := tmrStart.Q;                          // current scan's value
```

For chained logic, call producer blocks before consumer blocks. Placing calls in dependency order avoids an unintended one-scan delay.

```mermaid
flowchart TD
    A[Scan start] --> B[Call tmrDebounce with sensor input]
    B --> C[Call trigPart using tmrDebounce.Q]
    C --> D[Call cntParts using trigPart.Q]
    D --> E[Use cntParts.Q in later logic]
    E --> F[Scan end: outputs written]
```

### The One-Call-Per-Scan Rule

A function block instance should be called exactly once per scan. Reasons:

- **Timers** compute elapsed time from a stored timestamp, so extra calls in the same scan do not add time, but they can produce redundant or inconsistent output updates.
- **Edge detectors** (`R_TRIG`, `F_TRIG`) compare the current input with the value stored at the previous call. A second call in the same scan sees the *same* input as the previous call, so the second call reports no edge and can hide the pulse from code that runs after it.
- **Counters** count edges on each call. A second call with a changed input can double-count.
- **User-defined blocks** with internal state machines advance one step per call, so repeated calls advance them too far.

```iecst
// Problem: edge visible only to the first consumer
trigA(CLK := xSensor);
IF trigA.Q THEN iCountA := iCountA + 1; END_IF;
// ...elsewhere in the same scan
trigA(CLK := xSensor);                      // second call: Q is now FALSE
IF trigA.Q THEN iCountB := iCountB + 1; END_IF;   // never fires

// Fix: call once, share the output
trigA(CLK := xSensor);
IF trigA.Q THEN
    iCountA := iCountA + 1;
    iCountB := iCountB + 1;
END_IF;
```

### Conditional Calls and Their Hazards

Placing an FB call inside an `IF`, `CASE`, or loop means the instance does not update when the branch is not taken. Its outputs then freeze at their last values.

```iecst
// Problematic
IF xEnable THEN
    tmrRun(IN := xSensor, PT := T#5s);
END_IF;
// When xEnable is FALSE, tmrRun.Q and tmrRun.ET keep their last values (stale)

// Preferred: always call, gate the input
tmrRun(IN := xSensor AND xEnable, PT := T#5s);
```

The preferred form guarantees that the timer resets when disabled and that outputs are current every scan.

A related hazard arises with state machines. If an FB call sits in one state's branch only, its internal state is not reset when the machine leaves that state. Call the block outside the `CASE` and use the state only to gate its input.

```iecst
// Call timers unconditionally, outside the CASE
tmrStep(IN := (eState = E_State.Filling), PT := T#30s);

CASE eState OF
    E_State.Filling:
        IF tmrStep.Q THEN eState := E_State.Fault; END_IF;
    // ...
END_CASE;
```

### Calls Inside Loops and Arrays of Instances

Calling a *single* instance in a loop executes it once per iteration, which violates the one-call-per-scan rule. To process many similar elements, declare an **array of instances** and call each element once:

```iecst
VAR
    aTmr    : ARRAY[0..9] OF TON;
    aSensor : ARRAY[0..9] OF BOOL;
    aDone   : ARRAY[0..9] OF BOOL;
    i       : INT;
END_VAR

FOR i := 0 TO 9 DO
    aTmr[i](IN := aSensor[i], PT := T#5s);
    aDone[i] := aTmr[i].Q;
END_FOR;
```

Each array element is a distinct instance with independent state. Support for calling array-element instances in this form is common (CODESYS, TwinCAT, and others) but not universal. [Unverified: verify compiler support.]

For a larger number of similar devices, an array of a user-defined equipment block is the standard pattern:

```iecst
VAR
    aMotor : ARRAY[1..8] OF FB_Motor;
    aCmd   : ARRAY[1..8] OF ST_MotorCmd;
    aSts   : ARRAY[1..8] OF ST_MotorSts;
    n      : INT;
END_VAR

FOR n := 1 TO 8 DO
    aMotor[n](Cmd := aCmd[n], Sts => aSts[n]);
END_FOR;
```

### User-Defined Function Blocks

#### Definition

```iecst
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    xStart      : BOOL;
    xStop       : BOOL;
    xOverloadOK : BOOL;
    xRunFB      : BOOL;              // run feedback
    tStartCheck : TIME := T#3s;
END_VAR
VAR_OUTPUT
    xContactor  : BOOL;
    xRunning    : BOOL;
    xFault      : BOOL;
END_VAR
VAR
    tmrCheck    : TON;
    trigStart   : R_TRIG;
END_VAR

trigStart(CLK := xStart);
tmrCheck(IN := xContactor AND NOT xRunFB, PT := tStartCheck);

IF xStop OR NOT xOverloadOK OR xFault THEN
    xContactor := FALSE;
ELSIF trigStart.Q THEN
    xContactor := TRUE;
END_IF;

IF tmrCheck.Q THEN
    xFault     := TRUE;
    xContactor := FALSE;
END_IF;

xRunning := xContactor AND xRunFB;

END_FUNCTION_BLOCK
```

Notice the composition: the user-defined block *contains instances* of `TON` and `R_TRIG` and calls each once per invocation of `FB_Motor`. Nested instances inside an FB are stored inside the outer instance.

#### Calling It

```iecst
VAR
    fbPump1 : FB_Motor;
END_VAR

fbPump1(
    xStart      := xPump1StartCmd,
    xStop       := xPump1StopCmd,
    xOverloadOK := xPump1OL,
    xRunFB      := xPump1Aux,
    tStartCheck := T#4s,
    xContactor  => xPump1Out,
    xRunning    => xPump1Running,
    xFault      => xPump1Fault
);
```

#### Initialization and Reset Behavior

Instance variables initialize to their declared initial values at the start of the program (cold start), and retain values across scans thereafter. Behavior on warm restart, download, and online change depends on retention attributes (`RETAIN`, `PERSISTENT`) and vendor implementation. [Unverified: verify per platform.] Provide an explicit reset input or first-scan initialization for blocks whose state must be defined after a restart:

```iecst
FUNCTION_BLOCK FB_Example
VAR_INPUT
    xReset : BOOL;
END_VAR
VAR
    xInit : BOOL := TRUE;
END_VAR

IF xInit OR xReset THEN
    // set state to known values
    xInit := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

### Object-Oriented Extensions: Methods, Properties, and Interfaces

IEC 61131-3 Edition 3 introduced object-oriented features that several platforms (CODESYS, TwinCAT 3, and others) implement, though syntax and support differ.

```iecst
FUNCTION_BLOCK FB_Valve
VAR
    xOpen : BOOL;
END_VAR

METHOD Open
    xOpen := TRUE;
END_METHOD

METHOD Close
    xOpen := FALSE;
END_METHOD

PROPERTY IsOpen : BOOL
    // getter: IsOpen := xOpen;
END_PROPERTY
END_FUNCTION_BLOCK
```

```iecst
VAR
    fbInlet : FB_Valve;
END_VAR

fbInlet.Open();                  // method call
IF fbInlet.IsOpen THEN ... END_IF;
```

Methods add named entry points, so the caller invokes a specific action instead of setting command flags and calling the block. They do not change the instance-per-state principle. Interface types (`INTERFACE`) allow calling different FB types through a common contract. Because these features are extensions or newer-edition features, projects targeting multiple vendors typically restrict themselves to plain function blocks. [Unverified: availability varies by platform and version.]

### Passing Structures, Arrays, and Strings

| Method | Semantics | Cost | Use When |
| --- | --- | --- | --- |
| `VAR_INPUT` | By value (copy) | Copy cost grows with size | Small scalars, small structs |
| `VAR_IN_OUT` | By reference | Constant | Large arrays, structs, buffers |
| `VAR_OUTPUT` | Copied out at the call | Copy cost grows with size | Small results |

```iecst
TYPE ST_Recipe :
STRUCT
    rTempSP  : REAL;
    tHold    : TIME;
    rRatio   : REAL;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_BatchStep
VAR_IN_OUT
    stRecipe : ST_Recipe;        // reference: no copy
END_VAR
// ...
END_FUNCTION_BLOCK
```

Fixed-length string types (`STRING[40]`) passed to `VAR_INPUT` are copied. `VAR_IN_OUT` avoids the copy. String parameter length compatibility rules vary by platform.

### Return Values, Multiple Results, and Error Handling

#### Patterns for Returning More Than One Result

| Pattern | Notes |
| --- | --- |
| Function with extra `VAR_OUTPUT` (vendor extension) | Convenient but not portable |
| Function block with several outputs | Standard and portable; cost is instance declaration |
| Function returning a struct | Where supported; copies the struct on return |
| Function returning status; results via `VAR_IN_OUT` | Portable, efficient for large data |

```iecst
FUNCTION F_ParseValue : BOOL                 // TRUE on success
VAR_INPUT
    sText   : STRING[20];
END_VAR
VAR_IN_OUT
    rResult : REAL;                          // written only on success
END_VAR
// ...
END_FUNCTION
```

#### Error Signalling Conventions

- Return a `BOOL` success flag or a status enumeration.
- Provide `xError` and `iErrorId` outputs on function blocks, with the error state cleared by an explicit reset input.
- Use `ENO`-style semantics in graphical languages: ST has no direct ENO access in the standard, so define explicit status outputs.

```iecst
TYPE E_Status : (Ok, InvalidInput, OutOfRange, Timeout); END_TYPE

FUNCTION_BLOCK FB_Reader
VAR_OUTPUT
    xDone   : BOOL;
    eStatus : E_Status;
END_VAR
```

### Calling Conventions Summary

| Aspect | Function | Function Block |
| --- | --- | --- |
| Declaration | Not needed (call by name) | Instance variable required |
| Call form | `Result := F(a := x)` | `Inst(a := x);` then `Inst.Out` |
| Can appear in an expression | Yes | No (call is a statement) |
| Memory between calls | None | Yes |
| Outputs | Return value (plus extras on some platforms) | Instance outputs, or `=>` at the call |
| Omitted inputs | Take defaults | Keep previous call's values |
| Recursion | Prohibited by the standard | Prohibited by the standard |
| Multiple instances | n/a | Each instance independent |

The standard prohibits recursive calls (a POU calling itself directly or indirectly), which keeps stack usage and execution time statically bounded. Some platforms allow recursion as an extension, but it is unwise in real-time control.

### Worked Example: Pump Station With Functions and Function Blocks

**Requirement:** Two pumps run lead/lag based on wet-well level. Each pump uses a motor function block with start feedback supervision. Level is scaled with a function, and high-level and low-level alarms use timers. Lead/lag alternates after each cycle.

```iecst
PROGRAM PRG_PumpStation
VAR
    // Inputs
    iLevelRaw    AT %IW0 : INT;
    xPump1Aux    AT %IX0.0 : BOOL;
    xPump2Aux    AT %IX0.1 : BOOL;
    xPump1OL     AT %IX0.2 : BOOL;
    xPump2OL     AT %IX0.3 : BOOL;
    xStopCmd     : BOOL;

    // Outputs
    xPump1Out    AT %QX0.0 : BOOL;
    xPump2Out    AT %QX0.1 : BOOL;

    // Process values
    rLevel       : REAL;

    // Instances
    fbPump1      : FB_Motor;
    fbPump2      : FB_Motor;
    tmrHiAlarm   : TON;
    tmrLoAlarm   : TON;
    trigCycle    : F_TRIG;
    xLeadIs1     : BOOL := TRUE;

    // Command flags
    xLeadStart, xLagStart : BOOL;
    xHiAlarm, xLoAlarm    : BOOL;
END_VAR

// 1. Scale (function call inside an expression context)
rLevel := F_Scale(rIn := INT_TO_REAL(iLevelRaw),
                  rInMin := 0.0, rInMax := 27648.0,
                  rOutMin := 0.0, rOutMax := 10.0);       // meters

// 2. Alarm timers: called unconditionally once per scan
tmrHiAlarm(IN := rLevel > 9.0, PT := T#5s);
tmrLoAlarm(IN := rLevel < 0.5, PT := T#5s);
xHiAlarm := tmrHiAlarm.Q;
xLoAlarm := tmrLoAlarm.Q;

// 3. Start demand (with hysteresis via separate on/off levels)
xLeadStart := (rLevel > 6.0) OR (xLeadStart AND rLevel > 2.0);
xLagStart  := (rLevel > 8.0) OR (xLagStart  AND rLevel > 5.0);

// 4. Lead/lag assignment, alternating each cycle
trigCycle(CLK := xLeadStart);                 // falling edge = end of a pumping cycle
IF trigCycle.Q THEN
    xLeadIs1 := NOT xLeadIs1;
END_IF;

// 5. Motor blocks: one call per instance per scan, inputs computed above
fbPump1(
    xStart      := (xLeadIs1 AND xLeadStart) OR (NOT xLeadIs1 AND xLagStart),
    xStop       := xStopCmd OR xLoAlarm,
    xOverloadOK := xPump1OL,
    xRunFB      := xPump1Aux,
    xContactor  => xPump1Out
);

fbPump2(
    xStart      := (NOT xLeadIs1 AND xLeadStart) OR (xLeadIs1 AND xLagStart),
    xStop       := xStopCmd OR xLoAlarm,
    xOverloadOK := xPump2OL,
    xRunFB      := xPump2Aux,
    xContactor  => xPump2Out
);

END_PROGRAM
```

**Output (expected behavior)**

| Condition | Result |
| --- | --- |
| Level rises above 6.0 m | Lead pump requested to start |
| Level above 8.0 m | Lag pump also requested |
| Level falls below 5.0 m | Lag pump request drops |
| Level falls below 2.0 m | Lead pump request drops, and lead/lag roles swap |
| Level above 9.0 m for 5 s | High-level alarm latches on the timer output |
| Pump start without run feedback for the check time | That pump's block sets its fault and drops the contactor |

Design points illustrated:

- `F_Scale` is a stateless function used as an expression.
- Each timer and motor block is a separate instance called exactly once per scan, outside any conditional.
- Timer inputs are gated (here by comparisons), not the calls themselves.
- Inputs to the motor blocks are computed before the calls, so producer logic precedes consumers.
- This is a teaching illustration. A real pump station adds overload lockouts, minimum run/off times, hardwired protection, and level-instrument fault handling.

### SVG: Instance Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 260" width="680" height="260" font-family="Arial, Helvetica, sans-serif" font-size="12">
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold">Function vs Function Block Instances (svg_diagram)</text>
<rect x="20" y="45" width="180" height="90" fill="#e8f0fe" stroke="#1a56db" />
<text x="110" y="65" text-anchor="middle" font-weight="bold">FUNCTION F_Scale</text>
<text x="110" y="85" text-anchor="middle">inputs in, value out</text>
<text x="110" y="103" text-anchor="middle">no stored state</text>
<text x="110" y="121" text-anchor="middle">used inside expressions</text>
<rect x="250" y="45" width="180" height="90" fill="#fef3c7" stroke="#b45309" />
<text x="340" y="65" text-anchor="middle" font-weight="bold">Instance fbPump1</text>
<text x="340" y="85" text-anchor="middle">inputs + outputs</text>
<text x="340" y="103" text-anchor="middle">internal TON, R_TRIG</text>
<text x="340" y="121" text-anchor="middle">own persistent state</text>
<rect x="460" y="45" width="180" height="90" fill="#dcfce7" stroke="#15803d" />
<text x="550" y="65" text-anchor="middle" font-weight="bold">Instance fbPump2</text>
<text x="550" y="85" text-anchor="middle">inputs + outputs</text>
<text x="550" y="103" text-anchor="middle">internal TON, R_TRIG</text>
<text x="550" y="121" text-anchor="middle">own persistent state</text>
<rect x="250" y="175" width="390" height="50" fill="#f3f4f6" stroke="#374151" />
<text x="445" y="197" text-anchor="middle">FUNCTION_BLOCK FB_Motor (shared code, separate data)</text>
<text x="445" y="214" text-anchor="middle" font-size="11">one call per instance per scan</text>
<line x1="340" y1="135" x2="340" y2="175" stroke="#111" marker-end="url(#cf)" />
<line x1="550" y1="135" x2="550" y2="175" stroke="#111" marker-end="url(#cf)" />
</svg>

### Common Errors and Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Calling an FB instance more than once per scan | Missed edges, double counts, over-advanced state machines | Call once, share outputs |
| Calling an FB only inside a conditional | Stale outputs, timers not resetting | Call unconditionally, gate the inputs |
| Sharing one instance among multiple callers or tasks | Cross-talk between users, race conditions | One instance per use |
| Using a function to hold state | State lost each call | Use a function block |
| Omitting FB inputs assuming defaults | Values persist from the previous call | Assign all relevant inputs every call |
| Positional (informal) calls with reordered interface | Silent misassignment | Use formal calls |
| Reading outputs before the call in the same scan | One-scan-old data | Order calls before consumers |
| Passing large arrays by `VAR_INPUT` | Copy overhead, scan-time growth | `VAR_IN_OUT` |
| Passing a literal or expression to `VAR_IN_OUT` | Compile error | Pass a variable |
| Calling a single instance inside a loop | Multiple calls per scan | Array of instances |
| Recursion | Prohibited by the standard, or stack risk | Use iteration |
| Functions with side effects | Order-dependent expressions | Keep functions pure |
| Assuming a function block resets on state change | Old timer/edge state persists | Provide reset inputs or gate inputs |
| Ignoring warm-restart behavior of instance data | Unexpected values after restart | Define initialization and retention explicitly |
| Assuming output binding (`=>`) is available | Compile error on older tools | Read `Instance.Output` after the call |
| Calling a block whose output is used in an earlier network | Feedback delay | Restructure or accept one-scan delay knowingly |

### Best Practices

1. **Use functions for pure computation** and function blocks for anything with memory.
2. **Use formal parameter syntax** for all but the most trivial calls.
3. **Call each instance exactly once per scan, unconditionally**, and gate behavior through inputs.
4. **Assign every important input on every call** to avoid reliance on carried-over values.
5. **Order calls by data dependency** so results are used in the same scan.
6. **Use `VAR_IN_OUT`** for large data, and keep by-value parameters small.
7. **Provide reset and initialization mechanisms** on stateful blocks.
8. **Expose status and error outputs** (`xBusy`, `xDone`, `xError`, `iErrorId`) on reusable blocks.
9. **Use naming conventions** that distinguish types and instances (`FB_Motor`, `fbPump1`; `F_Scale`).
10. **Build libraries** of tested blocks (motor, valve, PID, alarm, scaling) and version them.
11. **Avoid global-variable coupling** inside blocks; pass data through the interface.
12. **Test blocks in isolation** with known input sequences, including edge cases and restart behavior.
13. **Document interface semantics**: units, ranges, timing assumptions, and behavior on fault.
14. **Prefer portable constructs** when code must run across vendors, and isolate vendor extensions (methods, pointers, function outputs) in dedicated modules.
15. **Keep safety functions on certified safety platforms** with certified blocks, rather than relying only on standard-library function blocks.

### Testing and Verification Checklist

| Test | Purpose |
| --- | --- |
| Single call per scan verified by review or cross-reference | Prevents state corruption |
| Enable/disable toggling of gated blocks | Confirms timers and counters reset as intended |
| First-scan and warm-restart behavior | Verifies initialization and retention |
| Multiple instances active simultaneously | Confirms state independence |
| Interface change regression | Catches misassigned positional arguments |
| Edge-detector pulse visibility to all consumers | Ensures shared outputs are used correctly |
| Worst-case scan time with all blocks active | Confirms watchdog margin |

### Conclusion

Calling functions and function blocks is how Structured Text programs assemble larger behavior from reusable units. Functions are stateless expressions best suited to computation, while function blocks hold state in instances and must be declared, then called as statements, once per scan and preferably unconditionally. Reliable code uses formal parameter binding, sets all relevant inputs on every call, orders calls by data flow, passes large data by reference, provides explicit reset and status interfaces, and keeps one instance per user. Many details, including function extra outputs, output-binding syntax, array-of-instance calls, method and interface support, and restart behavior of instance data, are vendor and version dependent, so verify them against the target platform's documentation and confirm behavior by testing.

### Related Topics

- Functions versus function blocks: design guidelines
- Standard function blocks: timers, counters, edge detectors, bistables
- User-defined data types and structured interfaces
- Object-oriented PLC programming: methods, properties, interfaces
- Library management and version control of POUs
- PLC scan cycle, tasks, and execution order
- Conditional statements: `IF` and `CASE`
- Loop constructs: `FOR`, `WHILE`, and `REPEAT`
- State machine design in Structured Text
- Combining function block diagrams with other languages
- Unit testing and simulation of function blocks
- Retentive and persistent variables, and restart behavior
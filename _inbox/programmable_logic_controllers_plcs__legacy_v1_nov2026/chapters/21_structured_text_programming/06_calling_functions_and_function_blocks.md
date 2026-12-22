## Calling Functions and Function Blocks

In IEC 61131-3 Structured Text (ST), reusable logic is packaged into **Program Organization Units (POUs)**. Two of them are meant to be called from other code: **functions** and **function blocks**. A call transfers execution to the POU, passes it data through its interface, and (for a function) returns a result or (for a function block) updates the outputs and internal state of an instance.

The two unit types follow different calling rules:

- A **function** (`FUNCTION`) has no memory. Given the same inputs it produces the same result, and it is called like a mathematical expression.
- A **function block** (`FUNCTION_BLOCK`) has memory. Each **instance** stores its own internal data between calls, so it is declared first and then invoked by name.

Choosing the right unit and calling it correctly is central to writing structured, testable PLC code.

### Purpose and Role

Calls let a program reuse proven logic instead of duplicating it. Typical uses include:

- Math and conversion: `ABS`, `SQRT`, `LIMIT`, `INT_TO_REAL`.
- Time-dependent behavior: on-delay and off-delay timers (`TON`, `TOF`), pulse timers (`TP`).
- Counting and edge detection: `CTU`, `CTD`, `R_TRIG`, `F_TRIG`.
- Equipment abstraction: one function block type that controls any motor, valve, or PID loop, instantiated once per device.
- Utility logic: scaling analog values, checksum calculation, string handling, alarm classification.

### Functions versus Function Blocks

| Criterion | Function (`FUNCTION`) | Function Block (`FUNCTION_BLOCK`) |
| --- | --- | --- |
| Internal memory between calls | None (locals are re-initialized each call) | Yes (per instance) |
| Must be instantiated | No | Yes, declared as a variable of the FB type |
| Return value | One return value, assigned to the function's own name | No return value, results are read from output variables or members |
| Usable inside an expression | Yes | No (invoke as a statement, then read outputs) |
| Typical examples | `ABS`, `LIMIT`, `SQRT`, user scaling routine | `TON`, `CTU`, `R_TRIG`, motor controller, PID |
| Same inputs always give same result | Yes (by design) | Not necessarily, since state may differ |
| Can call other POUs | Functions and, on many platforms, function blocks only through passed-in instances | Functions and other function blocks |

**Key Points**

- A function is called **by name**. A function block is called **through an instance**.
- Because instances hold state, two instances of the same type are completely independent.
- A function that needs memory (a counter, a latch) should be a function block instead.
- Behavior details such as whether functions may have side effects or call function blocks vary by vendor and IDE version. Verify against your platform's documentation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="Arial, sans-serif" font-size="12">
<rect x="0" y="0" width="700" height="300" fill="#ffffff" />
<text x="350" y="22" text-anchor="middle" font-weight="bold" font-size="14" fill="#111111">Function Call versus Function Block Instance Call (svg_diagram)</text>
<rect x="30" y="50" width="300" height="200" rx="8" fill="#f0f9ff" stroke="#1d4ed8" />
<text x="180" y="72" text-anchor="middle" font-weight="bold" fill="#111111">FUNCTION (stateless)</text>
<rect x="50" y="95" width="90" height="50" fill="#dbeafe" stroke="#1d4ed8" />
<text x="95" y="124" text-anchor="middle" fill="#111111">Inputs</text>
<rect x="150" y="95" width="80" height="50" fill="#fde68a" stroke="#b45309" />
<text x="190" y="124" text-anchor="middle" fill="#111111">Logic</text>
<rect x="240" y="95" width="80" height="50" fill="#dcfce7" stroke="#15803d" />
<text x="280" y="124" text-anchor="middle" fill="#111111">Result</text>
<line x1="140" y1="120" x2="148" y2="120" stroke="#333333" marker-end="url(#arrCall)" />
<line x1="230" y1="120" x2="238" y2="120" stroke="#333333" marker-end="url(#arrCall)" />
<text x="180" y="185" text-anchor="middle" fill="#111111">Locals discarded after return</text>
<text x="180" y="205" text-anchor="middle" fill="#111111">rY := SCALE(rX, 0.0, 100.0)</text>
<rect x="370" y="50" width="300" height="200" rx="8" fill="#fdf4ff" stroke="#7e22ce" />
<text x="520" y="72" text-anchor="middle" font-weight="bold" fill="#111111">FUNCTION_BLOCK instance (stateful)</text>
<rect x="390" y="95" width="80" height="50" fill="#dbeafe" stroke="#1d4ed8" />
<text x="430" y="124" text-anchor="middle" fill="#111111">Inputs</text>
<rect x="480" y="95" width="90" height="90" fill="#fde68a" stroke="#b45309" />
<text x="525" y="124" text-anchor="middle" fill="#111111">Logic</text>
<text x="525" y="142" text-anchor="middle" fill="#111111">+ stored</text>
<text x="525" y="158" text-anchor="middle" fill="#111111">state</text>
<rect x="580" y="95" width="80" height="50" fill="#dcfce7" stroke="#15803d" />
<text x="620" y="124" text-anchor="middle" fill="#111111">Outputs</text>
<line x1="470" y1="120" x2="478" y2="120" stroke="#333333" marker-end="url(#arrCall)" />
<line x1="570" y1="120" x2="578" y2="120" stroke="#333333" marker-end="url(#arrCall)" />
<text x="520" y="205" text-anchor="middle" fill="#111111">State persists between scans</text>
<text x="520" y="225" text-anchor="middle" fill="#111111">fbDelay(IN := xCmd, PT := T#2S)</text>
<text x="350" y="280" text-anchor="middle" fill="#111111">A function is evaluated like an expression; a function block is declared once, then invoked every scan</text>
</svg>

### Calling Functions

#### Basic Call Syntax

A function call is an expression. It can appear on the right side of an assignment, inside a condition, or as an argument to another call.

```iecst
<variable> := <FunctionName>(<arguments>);
```

**Example**

```iecst
VAR
    rValue   : REAL := -12.5;
    rAbs     : REAL;
    rRoot    : REAL;
    iLimited : INT;
END_VAR

rAbs     := ABS(rValue);                  (* 12.5 *)
rRoot    := SQRT(rAbs);                   (* approx. 3.5355 *)
iLimited := LIMIT(0, 150, 100);           (* LIMIT(MN, IN, MX) -> 100 *)
```

**Output**

| Statement | Result |
| --- | --- |
| `ABS(-12.5)` | 12.5 |
| `SQRT(12.5)` | approximately 3.5355 |
| `LIMIT(0, 150, 100)` | 100, because the input 150 is clamped to the maximum 100 |

The standard `LIMIT` function takes its arguments in the order minimum, input, maximum. Argument order matters, and a mistake here compiles silently when all three have the same type.

#### Formal and Non-Formal Argument Passing

IEC 61131-3 defines two styles for passing arguments.

| Style | Syntax | Characteristics |
| --- | --- | --- |
| **Non-formal** (positional) | `Fn(a, b, c)` | Arguments are matched to parameters by position. Short, but order errors are easy to make. |
| **Formal** (named) | `Fn(IN := a, MX := c, MN := b)` | Arguments are matched by name, so order is irrelevant. Self-documenting. |

**Example**

```iecst
(* Equivalent calls to the same function *)
iResult := LIMIT(0, iRaw, 100);                    (* non-formal *)
iResult := LIMIT(MN := 0, IN := iRaw, MX := 100);  (* formal *)
iResult := LIMIT(IN := iRaw, MX := 100, MN := 0);  (* formal, any order *)
```

**Key Points**

- Do not mix the two styles within one call.
- Formal calls are preferred for functions with more than two or three parameters, because they survive reordering and are easier to review.
- Some platforms require formal calls for particular units. Check your target.

#### Defining and Calling a User Function

**Example**

```iecst
FUNCTION F_ScaleAnalog : REAL
VAR_INPUT
    iRaw     : INT;      (* raw counts, e.g. 0..27648 *)
    iRawMin  : INT;
    iRawMax  : INT;
    rEngMin  : REAL;
    rEngMax  : REAL;
END_VAR
VAR
    rSpan    : REAL;
END_VAR

rSpan := INT_TO_REAL(iRawMax - iRawMin);
IF rSpan = 0.0 THEN
    F_ScaleAnalog := rEngMin;          (* guard against divide by zero *)
ELSE
    F_ScaleAnalog := rEngMin +
        (INT_TO_REAL(iRaw - iRawMin) / rSpan) * (rEngMax - rEngMin);
END_IF;
END_FUNCTION
```

Calling it:

```iecst
rTankLevel := F_ScaleAnalog(
    iRaw    := iAI_Level,
    iRawMin := 0,
    iRawMax := 27648,
    rEngMin := 0.0,
    rEngMax := 5000.0       (* litres *)
);
```

**Output**

| `iAI_Level` | `rTankLevel` |
| --- | --- |
| 0 | 0.0 |
| 13824 | 2500.0 |
| 27648 | 5000.0 |

The result is delivered by assigning to the function's own name (`F_ScaleAnalog :=`). Some IDEs also accept a `RETURN` statement to end execution early.

#### Functions with Multiple Outputs

A function has exactly one return value. To return more, declare `VAR_OUTPUT` parameters. Many platforms allow this, and the caller binds output parameters with the `=>` operator in a formal call.

```iecst
FUNCTION F_MinMax : BOOL
VAR_INPUT
    rA, rB : REAL;
END_VAR
VAR_OUTPUT
    rMin, rMax : REAL;
END_VAR

IF rA < rB THEN
    rMin := rA;  rMax := rB;
ELSE
    rMin := rB;  rMax := rA;
END_IF;
F_MinMax := TRUE;
END_FUNCTION
```

```iecst
xOk := F_MinMax(rA := rT1, rB := rT2, rMin => rLow, rMax => rHigh);
```

Support for output binding in function calls varies by platform. A function block is often the cleaner choice when several results are needed.

#### EN and ENO

IEC 61131-3 defines the optional `EN` (enable) input and `ENO` (enable output) output, which are mainly meaningful in graphical languages. In ST, many platforms do not expose them for calls. Do not rely on `EN`/`ENO` in ST unless your IDE documents it.

#### Calling Functions in Conditions and Expressions

```iecst
IF ABS(rSetpoint - rActual) > rDeadband THEN
    xCorrecting := TRUE;
END_IF;

rClamped := MAX(rMinLimit, MIN(rMaxLimit, rDemand));   (* nested calls *)
```

Nested calls are evaluated from the inside out. Excessive nesting hurts readability, so assign intermediate results to named variables when a line becomes dense.

### Calling Function Blocks

#### Declare an Instance, Then Invoke It

A function block type is a template. To use it, declare a variable of that type (the **instance**) in the `VAR` section. Then invoke the instance by name in the program body.

```iecst
VAR
    tonStartDelay : TON;     (* instance of the standard on-delay timer *)
END_VAR

tonStartDelay(IN := xStartCmd, PT := T#3S);    (* invocation, a statement *)
xMotorRun := tonStartDelay.Q;                  (* read an output member *)
```

An invocation is a **statement**, not an expression. Output values are read afterward through **dot notation**: `instance.output`.

```mermaid
flowchart TD
    A["Declare instance: tonStartDelay : TON"] --> B["Scan N begins"]
    B --> C["Invoke: tonStartDelay(IN := xStartCmd, PT := T#3S)"]
    C --> D["Instance updates internal state (elapsed time ET, output Q)"]
    D --> E["Read outputs: tonStartDelay.Q and tonStartDelay.ET"]
    E --> F["Scan N ends"]
    F --> B
```

#### Standard Function Blocks: A Worked Example

**Example**

```iecst
PROGRAM PRG_Conveyor
VAR
    xStartPB       : BOOL;      (* start push button *)
    xRunCmd        : BOOL;
    xMotorContactor: BOOL;
    xPartSensor    : BOOL;
    iPartCount     : INT;

    tonStartDelay  : TON;       (* on-delay timer *)
    trigPart       : R_TRIG;    (* rising-edge detector *)
    ctuParts       : CTU;       (* up counter *)
END_VAR

(* 1. Start delay: motor contactor pulls in 3 s after the run command *)
tonStartDelay(IN := xRunCmd, PT := T#3S);
xMotorContactor := tonStartDelay.Q;

(* 2. Detect a part arriving: one-scan pulse on each rising edge *)
trigPart(CLK := xPartSensor);

(* 3. Count parts, reset by the start push button *)
ctuParts(CU := trigPart.Q, RESET := xStartPB, PV := 100);
iPartCount := ctuParts.CV;
```

**Output**

| Event | `trigPart.Q` | `ctuParts.CV` (current value) | `xMotorContactor` |
| --- | --- | --- | --- |
| `xRunCmd` goes TRUE at t = 0 s | FALSE | 0 | FALSE |
| t = 3 s elapsed, command still TRUE | FALSE | 0 | TRUE |
| `xPartSensor` goes TRUE (first part) | TRUE for one scan | 1 | TRUE |
| `xPartSensor` stays TRUE | FALSE | 1 | TRUE |
| `xPartSensor` FALSE then TRUE (second part) | TRUE for one scan | 2 | TRUE |

The counter increments on the edge, not on the level, because `R_TRIG` converts the sensor signal into a single-scan pulse.

#### Input Binding: `:=` and Output Binding: `=>`

Within an invocation, `:=` assigns a value **to an input** of the block, and `=>` copies an **output** of the block to a variable.

```iecst
tonStartDelay(
    IN := xRunCmd,
    PT := T#3S,
    Q  => xDelayDone,      (* output assigned to a variable at call time *)
    ET => tElapsed
);
```

This is equivalent to calling with inputs only and reading `.Q` and `.ET` afterward. Output binding with `=>` is part of IEC 61131-3 Edition 3 and supported by many modern IDEs, but support varies by platform and version.

#### Defining and Calling a User Function Block

**Example**

```iecst
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    xEnable    : BOOL;
    xStart     : BOOL;
    xStop      : BOOL;
    xFeedback  : BOOL;                 (* contactor auxiliary contact *)
    tStartTime : TIME := T#5S;         (* time allowed to confirm running *)
END_VAR
VAR_OUTPUT
    xRun       : BOOL;                 (* command to contactor *)
    xFault     : BOOL;
END_VAR
VAR
    xLatch     : BOOL;
    tonConfirm : TON;                  (* internal instance, a nested call *)
END_VAR

(* Seal-in logic with priority to stop *)
xLatch := (xStart OR xLatch) AND NOT xStop AND xEnable AND NOT xFault;

(* Supervise feedback after command *)
tonConfirm(IN := xLatch AND NOT xFeedback, PT := tStartTime);

IF tonConfirm.Q THEN
    xFault := TRUE;
END_IF;
IF NOT xEnable THEN
    xFault := FALSE;                   (* reset by disabling *)
END_IF;

xRun := xLatch AND NOT xFault;
END_FUNCTION_BLOCK
```

Declaring and calling two independent instances:

```iecst
PROGRAM PRG_Plant
VAR
    fbPump1 : FB_Motor;
    fbPump2 : FB_Motor;
END_VAR

fbPump1(xEnable := TRUE, xStart := xPB_Start1, xStop := xPB_Stop1,
        xFeedback := xDI_Aux1, tStartTime := T#4S);
fbPump2(xEnable := TRUE, xStart := xPB_Start2, xStop := xPB_Stop2,
        xFeedback := xDI_Aux2);                 (* default tStartTime of 5 s *)

xDO_Pump1 := fbPump1.xRun;
xDO_Pump2 := fbPump2.xRun;
xAlarmAny := fbPump1.xFault OR fbPump2.xFault;
```

**Output**

`fbPump1` and `fbPump2` hold separate latches, timers, and fault flags. A fault on pump 1 does not affect pump 2, even though both come from one type definition.

**Key Points**

- Unassigned inputs in an invocation keep their **previous** value (or the declared default on first use). They are not reset to zero. Assign every input you depend on, on every call, unless holding the last value is intended.
- Inputs not supplied at all use the default declared in `VAR_INPUT` for the first call.
- A function block can contain instances of other function blocks (as `tonConfirm` does), which keeps responsibilities small and reusable.

#### Instance Lifetime and Retention

Where an instance is declared determines its persistence:

| Declaration location | Behavior |
| --- | --- |
| `VAR` in a `PROGRAM` or function block | Instance state persists across scans |
| `VAR_GLOBAL` | Instance is shared and persists as long as the controller runs |
| `VAR` in a `FUNCTION` | Instance is re-initialized on every call, so timers and counters do not work |
| `VAR RETAIN` / `VAR PERSISTENT` | State can survive power cycles (platform-dependent) |

Declaring a `TON` inside a plain function is a classic mistake: the elapsed time restarts at zero on every call, so the timer never reaches its preset.

### Calling Rules and Scan-Cycle Behavior

A function block instance updates its state **only when it is invoked**. This has important consequences in a cyclic PLC.

```mermaid
flowchart TD
    A["Scan starts"] --> B{"Is the invocation statement executed this scan?"}
    B -- "Yes" --> C["Instance reads inputs, updates state, sets outputs"]
    B -- "No" --> D["Instance state frozen; outputs keep last values"]
    C --> E["Outputs readable via instance.output"]
    D --> E
    E --> F["Scan ends"]
```

**Key Points**

- Call time-dependent blocks (`TON`, `TOF`, `TP`, `R_TRIG`, `F_TRIG`, `CTU`, `PID`) **every scan**, unconditionally. Do not place the invocation inside an `IF` or a non-active `CASE` branch.
- If an invocation is skipped, a timer's `IN` is never seen as `FALSE`, so it may never reset. An edge detector misses transitions. A counter misses pulses.
- Reading `instance.Q` only reflects the result of the **last executed invocation**. The value from before the call is one scan old.
- Execution order matters. An output read **before** the invocation in the same scan is one scan stale.

**Example: stale read vs. fresh read**

```iecst
(* Stale: reads the previous scan's value, then updates the timer *)
xDone := tonDelay.Q;
tonDelay(IN := xEnable, PT := T#1S);

(* Fresh: updates the timer, then reads the result *)
tonDelay(IN := xEnable, PT := T#1S);
xDone := tonDelay.Q;
```

**Anti-pattern**

```iecst
(* WRONG: the timer is only called while xRequest is TRUE *)
IF xRequest THEN
    tonHold(IN := TRUE, PT := T#10S);
END_IF;
xReady := tonHold.Q;
```

When `xRequest` becomes `FALSE`, `tonHold` is no longer invoked, so its `Q` and elapsed time freeze at their last values. Call it unconditionally and drive `IN` from the condition:

```iecst
tonHold(IN := xRequest, PT := T#10S);
xReady := tonHold.Q;
```

### Parameter Passing and Variable Classes

The interface sections of a POU determine how data flows across the call boundary.

| Section | Direction | Notes |
| --- | --- | --- |
| `VAR_INPUT` | Caller to callee | Passed by value. The callee may not modify the caller's variable through it. |
| `VAR_OUTPUT` | Callee to caller | Read by the caller via `=>` or `instance.name`. |
| `VAR_IN_OUT` | Both | Passed by **reference**. The callee reads and writes the caller's variable. The caller must supply a variable (not a constant or expression). |
| `VAR` | Internal | Local. Persistent in a function block, temporary in a function. |
| `VAR_TEMP` | Internal | Re-initialized on every call. |
| `VAR_EXTERNAL` / `VAR_GLOBAL` | Shared | Access to global data (use sparingly). |

**Example: `VAR_IN_OUT` for large data**

Passing a large array by value would copy it on every call. `VAR_IN_OUT` avoids that copy, and it also lets the callee modify the caller's data.

```iecst
FUNCTION_BLOCK FB_Average
VAR_INPUT
    iCount : INT;                          (* number of valid samples *)
END_VAR
VAR_IN_OUT
    arrData : ARRAY[1..100] OF REAL;       (* passed by reference *)
END_VAR
VAR_OUTPUT
    rAvg : REAL;
END_VAR
VAR
    i    : INT;
    rSum : REAL;
END_VAR

rSum := 0.0;
FOR i := 1 TO iCount DO
    rSum := rSum + arrData[i];
END_FOR;
IF iCount > 0 THEN
    rAvg := rSum / INT_TO_REAL(iCount);
ELSE
    rAvg := 0.0;
END_IF;
END_FUNCTION_BLOCK
```

```iecst
VAR
    arrSamples : ARRAY[1..100] OF REAL;
    fbAvg      : FB_Average;
END_VAR

fbAvg(iCount := 10, arrData := arrSamples);
rMean := fbAvg.rAvg;
```

**Key Points**

- `VAR_IN_OUT` arguments must match the declared type exactly, including array bounds.
- Many platforms reject constants and literals as `VAR_IN_OUT` arguments.
- Parameter-passing details (copy-in/copy-out vs. true reference, and aliasing behavior) vary by platform. [Inference] Avoid designs that depend on whether two `VAR_IN_OUT` parameters alias the same variable.

### Calling from Other Units

| Caller | May call functions | May call function block instances |
| --- | --- | --- |
| `PROGRAM` | Yes | Yes (its own instances or global ones) |
| `FUNCTION_BLOCK` | Yes | Yes (its own instances, nested) |
| `FUNCTION` | Yes | Restricted: many platforms do not allow instantiating or calling FBs inside functions, except through instances passed in as `VAR_IN_OUT` |

A function must not call itself directly or indirectly unless the platform explicitly supports recursion. Recursion makes scan time unpredictable and can exhaust the stack, so many controllers disallow it.

### Methods and Actions (Object-Oriented Extensions)

IEC 61131-3 Edition 3 adds **methods** to function blocks. A method is a function-like routine that belongs to an instance and can read and write that instance's internal data. It is called with dot notation:

```iecst
fbPump1.Reset();                        (* method call, no arguments *)
xOk := fbPump1.SetSpeed(rTarget := 45.0);   (* method returning a value *)
```

Some platforms also provide **actions**, which are additional code bodies attached to a program or function block and called as `fbInstance.ActionName();`. Availability and syntax differ across vendors. Rockwell, Siemens, CODESYS, and Beckhoff handle these features differently, so check your platform's documentation before using them.

### Arrays of Function Block Instances

Instances can be arrayed and serviced in a loop, so one block of code manages many devices.

**Example**

```iecst
VAR CONSTANT
    C_PUMPS : INT := 4;
END_VAR
VAR
    arrPump  : ARRAY[1..C_PUMPS] OF FB_Motor;
    arrStart : ARRAY[1..C_PUMPS] OF BOOL;
    arrStop  : ARRAY[1..C_PUMPS] OF BOOL;
    arrAux   : ARRAY[1..C_PUMPS] OF BOOL;
    arrRun   : ARRAY[1..C_PUMPS] OF BOOL;
    i        : INT;
END_VAR

FOR i := 1 TO C_PUMPS DO
    arrPump[i](xEnable   := TRUE,
               xStart    := arrStart[i],
               xStop     := arrStop[i],
               xFeedback := arrAux[i]);
    arrRun[i] := arrPump[i].xRun;
END_FOR;
```

Every instance is invoked once per scan inside the loop. Do not use `EXIT` before the final instance has been called unless skipping the rest is intended, because skipped instances stop updating.

### Platform Notes

| Platform / Environment | Notes (verify against your version's documentation) |
| --- | --- |
| CODESYS and CODESYS-based runtimes | Full support for functions, function blocks, methods, and properties. Formal and non-formal calls. `=>` output binding is supported in recent versions. Pointers and references available for flexible interfaces. |
| Beckhoff TwinCAT 3 | CODESYS-style syntax with object-oriented extensions (methods, interfaces, inheritance). Function blocks are instantiated in `VAR` sections and invoked with dot access to members. |
| Siemens TIA Portal (SCL) | Function blocks (FB) are called with an **instance data block**, either a single instance DB or a multi-instance declared inside another FB. Functions (FC) are called by name. Variables are referenced with `#` for locals. Output binding uses `=>`. Instance DB creation is partly handled by the IDE. |
| Rockwell Studio 5000 (Logix) | Uses **Add-On Instructions (AOIs)** and routines rather than IEC `FUNCTION_BLOCK` types in the standard sense. AOIs are invoked with a tag as the instance, and the standard `TON`/`CTU` instructions are driven by timer or counter tags. ST invocations use the instruction syntax of the platform, for example `TONR(Tag);`. Calls to subroutines use `JSR`. |
| Other vendors (Omron, Mitsubishi, Schneider, etc.) | Core IEC syntax is usually supported. Support for methods, output binding, and strict type checking differs. |

[Inference] Some compilers inline small functions to speed up execution, but whether this occurs depends on the toolchain and optimization settings. Code correctness should never rely on it.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Calling a timer or counter only inside an `IF` or `CASE` branch | Timer freezes, edges and pulses are missed | Invoke unconditionally every scan and drive `IN`/`CU`/`CLK` from the condition |
| Reading `instance.Q` before the invocation in the same scan | One-scan-old result | Invoke first, then read outputs |
| Declaring a timer or counter inside a `FUNCTION` | Instance is re-initialized per call, so it never reaches the preset | Use a `FUNCTION_BLOCK`, or declare the instance in the caller and pass it in |
| Sharing one instance between several logic paths | Paths interfere through shared state | Declare one instance per use |
| Assuming unassigned inputs reset to zero | Old values persist between calls | Assign every needed input on every call |
| Mixing formal and non-formal arguments in one call | Compile error | Choose one style per call |
| Wrong argument order in a non-formal call | Silent logic error when the types match, for example `LIMIT` | Use formal (named) calls |
| Using the `:=` operator for an output | Compile error or unintended behavior | Use `=>` for outputs, `:=` for inputs |
| Passing a literal to `VAR_IN_OUT` | Compile error | Use a variable of the exact type |
| Type mismatch in arguments | Compile error, or an implicit conversion with value loss | Convert explicitly (`INT_TO_REAL`, `DINT_TO_INT`) |
| Calling a function for its side effects only | Unpredictable behavior, since functions are meant to be side-effect free | Use a function block, or document and isolate the side effect |
| Recursive calls | Stack overflow, unbounded scan time, or a compile error | Replace with iteration (`FOR`, `WHILE`) |
| Global variables modified inside many instances | Hard-to-trace interactions | Pass data through the interface instead |
| Large structures passed by value | Extra copying and scan-time cost | Pass them with `VAR_IN_OUT` |
| Hidden dependence on call order | Results change when code is rearranged | Keep dependencies explicit and place invocations in intentional order |

### Best Practices

1. Choose `FUNCTION` for stateless calculations and `FUNCTION_BLOCK` for anything that needs memory, timing, or edge detection.
2. Use formal (named) calls when a unit has more than two or three parameters.
3. Declare each function block instance once, with a descriptive prefix such as `fb`, `ton`, `ctu`, or `trig`.
4. Invoke instances unconditionally and in a deliberate order, then read their outputs immediately.
5. Assign all required inputs on every call so behavior does not depend on stale values.
6. Keep interfaces small and typed precisely. Use enumerations and structures to group related parameters.
7. Handle edge cases inside the unit, such as divide-by-zero guards and range checks, and signal them through an output rather than failing silently.
8. Use `VAR_IN_OUT` for large arrays and structures. Use `VAR_INPUT` for everything else.
9. Prefer one writer per variable. Avoid letting several units write the same global.
10. Limit nesting depth of calls to what remains readable and keep worst-case execution time predictable.
11. Document each unit's inputs, outputs, units of measure, and behavior at startup.
12. Keep emergency stop and other safety functions in safety-rated hardware or certified safety function blocks, not in standard ST units.

### Testing and Debugging

- **Unit testing:** Exercise a function with boundary, nominal, and invalid inputs. Because a function has no state, each case is independent.
- **Instance testing:** For a function block, test sequences over several scans, including initial state, repeated calls with unchanged inputs, and recovery from fault states.
- **Online monitoring:** Watch instance members (`tonDelay.ET`, `fbPump1.xFault`) in the IDE to confirm the state evolves as designed.
- **Call-order checks:** Confirm outputs are read after invocations in the same scan.
- **Reset behavior:** Verify what happens on a cold start, warm start, and retained-data restore.
- **Behavior caveat:** Breakpoints and single-stepping inside called units can distort timing on a running controller and may trigger watchdog faults. Use them only offline or in simulation, as behavior varies by platform.

**Conclusion**

Functions and function blocks are the two reusable building blocks that Structured Text programs call. A function is a stateless expression, called by name. A function block is a stateful object, declared as an instance and invoked every scan. Correct code depends on matching each unit to its purpose, passing arguments in a clear (preferably named) style, invoking timers and edge detectors unconditionally, reading outputs after the call, and keeping each instance dedicated to one job.

**Related Topics**

- Writing user-defined functions and function blocks (interfaces, `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT`)
- Standard function library: arithmetic, comparison, conversion, string, and time functions
- Standard function blocks: timers (`TON`, `TOF`, `TP`), counters (`CTU`, `CTD`, `CTUD`), edge detectors (`R_TRIG`, `F_TRIG`), bistables (`SR`, `RS`)
- Instance data, multi-instance function blocks, and instance data blocks
- Methods, properties, interfaces, and inheritance in object-oriented IEC 61131-3
- Add-On Instructions (Rockwell) and library packaging in other platforms
- Data type conversion and implicit versus explicit type casting
- Structures and arrays as parameters
- Scan cycle, task configuration, and execution order of POUs
- PID control function blocks and loop tuning
- Library creation, versioning, and reuse across projects
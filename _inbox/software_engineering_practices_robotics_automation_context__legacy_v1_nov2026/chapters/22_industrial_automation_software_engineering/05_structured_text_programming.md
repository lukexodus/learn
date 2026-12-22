## Structured Text Programming


### Overview

**Structured Text (ST)** is the high-level, text-based programming language of the IEC 61131-3 standard for industrial controllers. Its syntax resembles Pascal: statements end with semicolons, assignments use `:=`, and control flow uses keyword-delimited blocks such as `IF ... END_IF` and `FOR ... END_FOR`. ST executes on the same PLC runtime as the graphical languages, so it inherits the **scan-cycle execution model**: the controller repeatedly samples inputs, runs the program, and writes outputs. A refresher: a PLC task executes its programs cyclically or periodically, and each execution runs to completion before the next one begins, which means ST code cannot wait for an input to change inside a single execution.

ST is the preferred language for algorithms, data handling, state machines, reusable libraries, and any logic where expressions, loops, arrays, and structured types make code shorter and clearer than ladder or function block diagrams. It is also the language that works best with text-based version control, code review, and automated testing.

**Key Points**

- ST is **strongly typed**, case-insensitive, and statement-oriented, with a compact set of control structures.
- Code lives in **Program Organization Units (POUs)**: `PROGRAM`, `FUNCTION_BLOCK`, and `FUNCTION`, each with a declaration section followed by a body of statements.
- Because of the scan model, loops must be **bounded**, long computations must be **spread across scans**, and waiting is expressed as **state machines**, not blocking code.
- Third-edition features (object-oriented extensions, references, namespaces, `CONTINUE`) are available on many but not all platforms. Verify against the target vendor's documentation.

### Anatomy of a POU (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 360" role="img" font-family="Helvetica, Arial, sans-serif">
<title>Structured Text POU Anatomy (svg_diagram)</title>
<rect x="0" y="0" width="880" height="360" fill="#f7f7f7" />
<text x="440" y="28" font-size="17" font-weight="bold" text-anchor="middle" fill="#222222">Structured Text POU Anatomy (svg_diagram)</text>
<rect x="20" y="50" width="520" height="250" rx="6" fill="#ffffff" stroke="#444444" />
<rect x="30" y="66" width="500" height="28" fill="#f8d6a8" />
<rect x="30" y="98" width="500" height="94" fill="#a9d2f0" />
<rect x="30" y="196" width="500" height="60" fill="#bfe3b4" />
<rect x="30" y="260" width="500" height="28" fill="#f8d6a8" />
<g font-family="Courier New, monospace" font-size="14" fill="#222222">
<text x="42" y="86">FUNCTION_BLOCK FB_Pump</text>
<text x="42" y="118">VAR_INPUT Enable : BOOL; END_VAR</text>
<text x="42" y="148">VAR_OUTPUT Run : BOOL; END_VAR</text>
<text x="42" y="178">VAR tOn : TON; END_VAR</text>
<text x="42" y="218">tOn(IN := Enable, PT := T#2s);</text>
<text x="42" y="244">Run := tOn.Q;</text>
<text x="42" y="280">END_FUNCTION_BLOCK</text>
</g>
<g stroke="#555555" stroke-width="1.5">
<line x1="540" y1="80" x2="590" y2="80" />
<line x1="540" y1="145" x2="590" y2="145" />
<line x1="540" y1="226" x2="590" y2="226" />
<line x1="540" y1="274" x2="590" y2="274" />
</g>
<g font-size="13" fill="#222222">
<text x="600" y="76" font-weight="bold">POU header</text>
<text x="600" y="93">kind and name of the unit</text>
<text x="600" y="132" font-weight="bold">Declaration section</text>
<text x="600" y="149">typed variables grouped by scope</text>
<text x="600" y="166">(inputs, outputs, locals, instances)</text>
<text x="600" y="214" font-weight="bold">Body</text>
<text x="600" y="231">executable statements run each call</text>
<text x="600" y="270" font-weight="bold">POU footer</text>
<text x="600" y="287">closing keyword</text>
</g>
<text x="440" y="334" font-size="12" text-anchor="middle" fill="#222222">The same layout applies to PROGRAM, FUNCTION, and FUNCTION_BLOCK</text>
</svg>

### Lexical Elements and Literals

| Element | Rule or Example |
| --- | --- |
| Case sensitivity | Keywords and identifiers are not case-sensitive in the standard |
| Comments | `(* block *)` and `// line` (line comments added in the third edition) |
| Statement terminator | `;` |
| Assignment | `:=` |
| Comparison | `=`, `<>`, `<`, `>`, `<=`, `>=` |
| Integer literals | `255`, `16#FF`, `2#1111_1111`, `8#377` |
| Real literals | `3.14`, `1.0E-3` |
| Typed literals | `INT#-5`, `REAL#3.14`, `BYTE#16#A5` |
| Time literals | `T#1d2h3m4s500ms`, `T#-10s` |
| Date/time literals | `D#2026-10-03`, `TOD#14:30:00`, `DT#2026-10-03-14:30:00` |
| Strings | `'single byte'` (STRING), `"wide"` (WSTRING) |

### Data Types

| Category | Types |
| --- | --- |
| Boolean | `BOOL` |
| Signed integers | `SINT`, `INT`, `DINT`, `LINT` |
| Unsigned integers | `USINT`, `UINT`, `UDINT`, `ULINT` |
| Bit strings | `BYTE`, `WORD`, `DWORD`, `LWORD` |
| Floating point | `REAL` (32-bit), `LREAL` (64-bit) |
| Time and date | `TIME`, `LTIME`, `DATE`, `TOD`, `DT` |
| Text | `CHAR`, `WCHAR`, `STRING`, `WSTRING` |
| Derived | `ARRAY`, `STRUCT`, enumerations, subranges, aliases |

Bit-string types (`BYTE`, `WORD`, ...) are for bit manipulation, while the integer types are for arithmetic. Strictly conforming code does arithmetic on integer and real types only, though many vendors also accept arithmetic on bit strings.

#### Derived Types

```iecst
TYPE
    E_Mode : (Manual := 0, Auto := 1, Maintenance := 2);

    T_Percent : INT (0..100);                 // subrange

    T_Sample : STRUCT
        Value     : REAL;
        Valid     : BOOL;
        Timestamp : DT;
    END_STRUCT;

    T_SampleBuffer : ARRAY[0..9] OF T_Sample;
END_TYPE
```

#### Initialization Syntax

```iecst
VAR
    Gains     : ARRAY[1..3] OF REAL := [1.0, 0.5, 0.1];
    Axis      : T_Axis := (Position := 0.0, Velocity := 0.0, Enabled := FALSE);
    Limits    : ARRAY[0..1, 0..2] OF INT := [[0, 10, 20], [5, 15, 25]];  // 2-D array
    Mode      : E_Mode := E_Mode#Auto;
    Retained  : DINT := 0;
END_VAR
```

### Variable Declarations

| Block | Purpose |
| --- | --- |
| `VAR` | Local variables; persistent in programs and FB instances, re-initialized on each call in functions |
| `VAR_INPUT` | Values passed in (by value) |
| `VAR_OUTPUT` | Values returned |
| `VAR_IN_OUT` | Passed by reference; the caller's variable is read and modified |
| `VAR_TEMP` | Temporary variables, re-initialized on each call |
| `VAR_GLOBAL` / `VAR_EXTERNAL` | Shared data and references to it |

Qualifiers: `CONSTANT`, `RETAIN`, `NON_RETAIN`. Direct hardware addresses use `AT %IX0.0` style syntax; confining them to one I/O mapping layer keeps the rest of the code symbolic and portable.

### Expressions and Operators

| Level (high to low) | Operators |
| --- | --- |
| 1 | Parentheses `( )` |
| 2 | Function and method calls |
| 3 | Exponentiation `**` |
| 4 | Negation `-`, `NOT` |
| 5 | `*`, `/`, `MOD` |
| 6 | `+`, `-` |
| 7 | `<`, `>`, `<=`, `>=` |
| 8 | `=`, `<>` |
| 9 | `AND`, `&` |
| 10 | `XOR` |
| 11 | `OR` |

Practical consequences:

- Write explicit parentheses when mixing `AND` and `OR`: `A AND B OR C` means `(A AND B) OR C`, but readers should not have to remember that.
- Integer division truncates toward zero, and `MOD` follows the standard's definition for the sign of the result. Check the vendor's behavior for negative operands.
- Comparison operators return `BOOL`, so assignments such as `Running := (State = E_Mode#Auto);` are idiomatic.
- Whether Boolean operators short-circuit is **implementation dependent**. Never rely on `IF Ptr <> NULL AND Ptr^ > 0` being safe; nest the checks instead.

#### Type Conversion

Implicit conversion is limited to widening (for example `INT` to `DINT`, `REAL` to `LREAL`). Everything else is explicit:

```iecst
Ratio   := INT_TO_REAL(Count) / INT_TO_REAL(Total);
Ticks   := REAL_TO_DINT(Speed * 10.0);       // rounding rule applies
Low16   := DWORD_TO_WORD(Raw32);             // upper bits discarded
```

For floating-point values never test exact equality after computation; use a tolerance $\varepsilon$:

$$|a - b| < \varepsilon$$

A 32-bit `REAL` carries roughly seven significant decimal digits, so choose $\varepsilon$ from the application's resolution.

### Statements

#### Assignment and Calls

```iecst
Total := Subtotal + Tax;                      // assignment
Delay(IN := Start, PT := T#5s);               // function block call (formal parameters)
Level := FC_Scale(Raw := AI0, RawMin := 0, RawMax := 27648,
                  EuMin := 0.0, EuMax := 100.0);
```

Formal calls name each parameter, so order is irrelevant and the code documents itself. The third edition also lets a call assign outputs directly with `=>`:

```iecst
Delay(IN := Start, PT := T#5s, Q => PumpReady, ET => Elapsed);
```

#### Selection

```iecst
IF Temperature > 80.0 THEN
    CoolingOn := TRUE;
ELSIF Temperature < 70.0 THEN
    CoolingOn := FALSE;
END_IF;

CASE Mode OF
    0:        HandleManual();
    1, 2:     HandleAuto();
    10..19:   HandleService();
ELSE
    HandleUnknown();
END_CASE;
```

`CASE` selectors must be integer or enumerated values, and labels may be single values, lists, or ranges. Always provide an `ELSE` branch that moves to a safe state.

#### Iteration

```iecst
FOR i := 0 TO 9 BY 1 DO
    Sum := Sum + Samples[i];
END_FOR;

WHILE (Index < Count) AND NOT Found DO
    IF Table[Index] = Target THEN
        Found := TRUE;
    ELSE
        Index := Index + 1;
    END_IF;
END_WHILE;

REPEAT
    Attempts := Attempts + 1;
UNTIL Attempts >= 3
END_REPEAT;

FOR i := 0 TO 99 DO
    IF Items[i].Skip THEN CONTINUE; END_IF;   // skip to next iteration (3rd edition)
    IF Items[i].Done THEN EXIT; END_IF;       // leave the loop
END_FOR;
```

Rules specific to PLC code:

- Do not modify the `FOR` control variable inside the loop body.
- Every loop must have a **provable upper bound** on its iterations.
- A loop cannot wait for an external event, because inputs are updated only between task executions.

The execution time of a bounded loop is its iteration count times the body cost. If a scan has time budget $T_{budget}$ for a loop whose body takes $t_{body}$, the largest safe chunk per scan is:

$$N_{chunk} = \left\lfloor \frac{T_{budget}}{t_{body}} \right\rfloor$$

#### Early Exit

`RETURN` leaves the current POU immediately. Guard clauses at the top of a block (check enable, validate arguments, then `RETURN`) keep the main path flat and readable.

### Functions, Function Blocks, and Programs

| POU | State between calls | Typical use |
| --- | --- | --- |
| `FUNCTION` | None (re-initialized each call) | Pure computations: scaling, conversions, math helpers |
| `FUNCTION_BLOCK` | Yes, per instance | Equipment control, timers, filters, controllers, state machines |
| `PROGRAM` | Yes, single instance bound to a task | Top-level orchestration of a machine or area |

A function returns a value by assigning to its own name:

```iecst
FUNCTION FC_Clamp : REAL
VAR_INPUT
    Value : REAL;
    Lo    : REAL;
    Hi    : REAL;
END_VAR

IF Value < Lo THEN
    FC_Clamp := Lo;
ELSIF Value > Hi THEN
    FC_Clamp := Hi;
ELSE
    FC_Clamp := Value;
END_IF;
END_FUNCTION
```

Functions must be free of side effects. Anything that needs memory between scans (previous values, timers, latched flags) belongs in a function block.

### Example: Equipment Function Block (Pump with Feedback Supervision)

```iecst
FUNCTION_BLOCK FB_Pump
VAR_INPUT
    CmdStart   : BOOL;
    CmdStop    : BOOL;
    StopOK     : BOOL;              // TRUE when the stop circuit is healthy
    RunFb      : BOOL;              // contactor auxiliary feedback
    ResetFault : BOOL;
    FbTimeout  : TIME := T#3S;
END_VAR
VAR_OUTPUT
    Contactor  : BOOL;
    Fault      : BOOL;
END_VAR
VAR
    RunCmd     : BOOL;
    StartEdge  : R_TRIG;
    ResetEdge  : R_TRIG;
    FbTmr      : TON;
END_VAR

StartEdge(CLK := CmdStart);
ResetEdge(CLK := ResetFault);

// Fault handling (FbTmr.Q reflects the previous evaluation of the timer)
IF FbTmr.Q THEN
    Fault := TRUE;
ELSIF ResetEdge.Q THEN
    Fault := FALSE;
END_IF;

// Run command: starts on an edge, so a held start signal cannot cause an automatic restart
RunCmd := (StartEdge.Q OR RunCmd) AND NOT CmdStop AND StopOK AND NOT Fault;

// Supervision: commanded to run but no feedback within the timeout
FbTmr(IN := RunCmd AND NOT RunFb, PT := FbTimeout);

Contactor := RunCmd;
END_FUNCTION_BLOCK
```

Design points demonstrated: single-writer outputs, edge-triggered start, fail-safe stop polarity (`StopOK` is TRUE when healthy, so a broken wire stops the pump), a supervision timer, and a latched fault that requires an explicit reset.

### Example: Data Handling with Arrays and Structures

```iecst
FUNCTION FC_AverageValid : REAL
VAR_INPUT
    Samples : ARRAY[0..9] OF REAL;
    Valid   : ARRAY[0..9] OF BOOL;
END_VAR
VAR
    i     : INT;
    sum   : REAL;
    count : INT;
END_VAR

sum := 0.0;
count := 0;

FOR i := 0 TO 9 DO
    IF Valid[i] THEN
        sum := sum + Samples[i];
        count := count + 1;
    END_IF;
END_FOR;

IF count > 0 THEN
    FC_AverageValid := sum / INT_TO_REAL(count);
ELSE
    FC_AverageValid := 0.0;      // define the "no valid data" result explicitly
END_IF;
END_FUNCTION
```

For large arrays pass them as `VAR_IN_OUT` to avoid copying on each call, and always validate indices computed at run time:

```iecst
IF (Index >= 0) AND (Index <= 9) THEN
    Value := Samples[Index];
ELSE
    ErrorCode := 2;              // out of range
END_IF;
```

Some runtimes trap out-of-range array accesses and others silently read adjacent memory. Check the target's behavior and do not rely on it.

### Example: Circular Buffer Moving Average

```iecst
FUNCTION_BLOCK FB_MovingAverage
VAR_INPUT
    Value : REAL;
    Reset : BOOL;
END_VAR
VAR_OUTPUT
    Avg   : REAL;
END_VAR
VAR
    Buf   : ARRAY[0..7] OF REAL;
    Idx   : INT := 0;
    Count : INT := 0;
    Sum   : REAL;
    i     : INT;
END_VAR

IF Reset THEN
    Idx := 0;
    Count := 0;
END_IF;

Buf[Idx] := Value;
Idx := (Idx + 1) MOD 8;
IF Count < 8 THEN
    Count := Count + 1;
END_IF;

// Recompute the sum each call: bounded loop, no accumulated floating-point drift
Sum := 0.0;
FOR i := 0 TO Count - 1 DO
    Sum := Sum + Buf[i];
END_FOR;

Avg := Sum / INT_TO_REAL(Count);
END_FUNCTION_BLOCK
```

### Example: Discrete PID Controller

The ideal PID law with derivative on the filtered measurement (avoiding "derivative kick" on setpoint changes) and integral clamping for anti-windup. With error $e[k] = SP[k] - PV[k]$ and sample time $T_s$:

$$u[k] = K_p\,e[k] + I[k] - K_p\,T_d\,\frac{y_f[k] - y_f[k-1]}{T_s}$$



$$I[k] = I[k-1] + K_p\,\frac{T_s}{T_i}\,e[k]$$



$$y_f[k] = y_f[k-1] + \alpha\,\bigl(PV[k] - y_f[k-1]\bigr), \qquad \alpha = \frac{T_s}{T_f + T_s}$$

```iecst
FUNCTION_BLOCK FB_PID
VAR_INPUT
    Enable    : BOOL;
    Manual    : BOOL;
    ManualOut : REAL;
    SP        : REAL;
    PV        : REAL;
    Kp        : REAL := 1.0;
    Ti        : REAL := 10.0;     // seconds; 0.0 disables the integral term
    Td        : REAL := 0.0;      // seconds
    Tf        : REAL := 1.0;      // derivative filter time constant, seconds
    OutMin    : REAL := 0.0;
    OutMax    : REAL := 100.0;
    Ts        : REAL;             // sample time in seconds (equal to the task period)
END_VAR
VAR_OUTPUT
    Out       : REAL;
    Saturated : BOOL;
END_VAR
VAR
    I           : REAL;
    PvFilt      : REAL;
    PvFiltPrev  : REAL;
    Initialized : BOOL;
    e, p, d, u  : REAL;
    alpha       : REAL;
END_VAR

// Guard clauses
IF Ts <= 0.0 THEN
    RETURN;                        // invalid configuration: hold the last output
END_IF;

IF NOT Enable THEN
    Initialized := FALSE;
    Out := OutMin;                 // defined disabled output (configure to suit the process)
    Saturated := FALSE;
    RETURN;
END_IF;

e := SP - PV;
p := Kp * e;

// First scan after enabling: initialize filter and integral for a bumpless start
IF NOT Initialized THEN
    PvFilt := PV;
    I := LIMIT(OutMin, Out, OutMax) - p;
    Initialized := TRUE;
END_IF;

// Filtered measurement and derivative term
IF Tf > 0.0 THEN
    alpha := Ts / (Tf + Ts);
ELSE
    alpha := 1.0;
END_IF;
PvFiltPrev := PvFilt;
PvFilt := PvFilt + alpha * (PV - PvFilt);
d := -Kp * Td * (PvFilt - PvFiltPrev) / Ts;

Saturated := FALSE;

IF Manual THEN
    u := LIMIT(OutMin, ManualOut, OutMax);
    I := u - p - d;                // integral tracks so that switching to auto causes no output jump
ELSE
    IF Ti > 0.0 THEN
        I := I + Kp * Ts / Ti * e;
    END_IF;
    u := p + I + d;

    // Output clamp with integral correction (anti-windup)
    IF u > OutMax THEN
        u := OutMax;
        Saturated := TRUE;
        I := u - p - d;
    ELSIF u < OutMin THEN
        u := OutMin;
        Saturated := TRUE;
        I := u - p - d;
    END_IF;
END_IF;

Out := u;
END_FUNCTION_BLOCK
```

This is an illustrative implementation. Production controllers usually add features such as setpoint ramping, output rate limits, tracking inputs, gain scheduling, and fault handling, and the instance must be called from a **periodic task** whose period equals `Ts` so the discrete-time constants are valid. Prefer the vendor's certified PID library where one exists.

### Example: State Machine with Entry Detection and Timeout

State machines are the standard replacement for blocking code in ST. This gripper block drives a double-acting valve, supervises motion with a timeout, and enters a fault state if the end-position sensor does not arrive in time.

```iecst
TYPE E_GripState :
(
    Opening := 10,
    Open    := 20,
    Closing := 30,
    Closed  := 40,
    Faulted := 90
);
END_TYPE

FUNCTION_BLOCK FB_Gripper
VAR_INPUT
    CmdClose    : BOOL;
    CmdOpen     : BOOL;
    SensOpen    : BOOL;
    SensClosed  : BOOL;
    ResetFault  : BOOL;
    MoveTimeout : TIME := T#2S;
END_VAR
VAR_OUTPUT
    ValveClose  : BOOL;
    ValveOpen   : BOOL;
    FaultActive : BOOL;
    State       : E_GripState := E_GripState#Opening;   // drive to a known position at startup
END_VAR
VAR
    PrevState   : E_GripState;
    Entry       : BOOL;
    Moving      : BOOL;
    MoveTmr     : TON;
    ResetEdge   : R_TRIG;
END_VAR

ResetEdge(CLK := ResetFault);

// Detect the first scan in a new state, so the timer restarts even for direct state-to-state moves
Entry := (State <> PrevState);
PrevState := State;

Moving := (State = E_GripState#Opening) OR (State = E_GripState#Closing);
MoveTmr(IN := Moving AND NOT Entry, PT := MoveTimeout);

CASE State OF
    E_GripState#Opening:
        IF SensOpen THEN
            State := E_GripState#Open;
        ELSIF MoveTmr.Q THEN
            State := E_GripState#Faulted;
        END_IF;

    E_GripState#Open:
        IF CmdClose AND NOT CmdOpen THEN
            State := E_GripState#Closing;
        END_IF;

    E_GripState#Closing:
        IF SensClosed THEN
            State := E_GripState#Closed;
        ELSIF MoveTmr.Q THEN
            State := E_GripState#Faulted;
        END_IF;

    E_GripState#Closed:
        IF CmdOpen THEN
            State := E_GripState#Opening;
        END_IF;

    E_GripState#Faulted:
        IF ResetEdge.Q THEN
            State := E_GripState#Opening;
        END_IF;
ELSE
    State := E_GripState#Faulted;          // illegal state value: fail to a defined state
END_CASE;

// Outputs derived from state in exactly one place
ValveClose  := (State = E_GripState#Closing) OR (State = E_GripState#Closed);
ValveOpen   := (State = E_GripState#Opening) OR (State = E_GripState#Open);
FaultActive := (State = E_GripState#Faulted);
END_FUNCTION_BLOCK
```

```mermaid
stateDiagram-v2
    [*] --> Opening
    Opening --> Open: SensOpen
    Opening --> Faulted: move timeout
    Open --> Closing: CmdClose and not CmdOpen
    Closing --> Closed: SensClosed
    Closing --> Faulted: move timeout
    Closed --> Opening: CmdOpen
    Faulted --> Opening: ResetFault edge
```

Enumerator qualification syntax (`E_GripState#Opening`) is part of the standard, but some environments accept unqualified names or use different qualification. Match the target IDE.

### Spreading Long Work Across Scans

A loop that processes a large data set in one scan can exceed the scan budget and trip the watchdog. The remedy is to process a bounded **chunk per call** and keep progress in the instance state.

```iecst
FUNCTION_BLOCK FB_ChunkedChecksum
VAR_INPUT
    Start        : BOOL;
    ItemsPerScan : INT := 50;
END_VAR
VAR_IN_OUT
    Data         : ARRAY[0..999] OF USINT;
END_VAR
VAR_OUTPUT
    Busy         : BOOL;
    Done         : BOOL;
    Checksum     : UDINT;
END_VAR
VAR
    StartEdge : R_TRIG;
    Idx       : INT;
    n         : INT;
    limit     : INT;
END_VAR

StartEdge(CLK := Start);
Done := FALSE;

IF StartEdge.Q AND NOT Busy THEN
    Busy := TRUE;
    Idx := 0;
    Checksum := 0;
END_IF;

IF Busy THEN
    limit := MAX(ItemsPerScan, 1);           // guard against a non-positive chunk size
    n := 0;
    WHILE Busy AND (n < limit) DO            // bounded by the chunk size
        Checksum := Checksum + USINT_TO_UDINT(Data[Idx]);
        Idx := Idx + 1;
        n := n + 1;
        IF Idx > 999 THEN
            Busy := FALSE;
            Done := TRUE;
        END_IF;
    END_WHILE;
END_IF;
END_FUNCTION_BLOCK
```

The caller sees `Busy` until the computation completes and `Done` for exactly one scan. The same pattern works for recipe loading, log formatting, sorting, and CRC computation.

### Bit Manipulation, Strings, and Time

#### Bit Operations on Bit Strings

```iecst
VAR
    StatusWord : WORD;
END_VAR

// Test bit 3
IF (StatusWord AND 16#0008) <> 16#0000 THEN
    AlarmActive := TRUE;
END_IF;

// Set bit 3
StatusWord := StatusWord OR 16#0008;

// Clear bit 3
StatusWord := StatusWord AND 16#FFF7;

// Shift and rotate
Shifted := SHL(StatusWord, 2);
Rotated := ROR(StatusWord, 1);
```

Many platforms also allow partial access such as `StatusWord.3` (the third edition defines a partial-access syntax of the form `StatusWord.%X3`). Support and spelling vary by vendor.

#### Strings

```iecst
VAR
    sLine : STRING[40];                     // maximum length declared explicitly
END_VAR

sLine := CONCAT('Batch ', DINT_TO_STRING(BatchNo));
Length := LEN(sLine);
Pos    := FIND(sLine, 'Batch');
```

Strings have a fixed maximum length, and results longer than that are truncated or rejected depending on the platform. Many toolchains default to 80 characters if no length is declared. Number-to-string formatting (decimals, locale) is implementation dependent. Use strings sparingly in fast tasks because their operations are comparatively slow.

#### Time Values

```iecst
Deadline := T#1s500ms + T#250ms;
IF FbTmr.ET >= T#1s THEN
    HalfwayReached := TRUE;
END_IF;
```

Conversions between `TIME` and numeric types (such as `TIME_TO_DINT`) are implementation dependent in unit and range, typically milliseconds. Verify before using them in calculations.

### Pointers and References

The third edition introduces typed references; many platforms also offer vendor-specific pointers.

```iecst
VAR
    speed    : REAL := 12.5;
    speedRef : REF_TO REAL;
END_VAR

speedRef := REF(speed);
IF speedRef <> NULL THEN
    speedRef^ := speedRef^ * 2.0;           // dereference with ^
END_IF;
```

CODESYS-based and TwinCAT environments use constructs such as `POINTER TO`, `ADR()`, and `REFERENCE TO` in addition to or instead of the standard syntax. Pointer use complicates verification and is restricted by many coding standards, especially in safety-related code. Prefer `VAR_IN_OUT` parameters, which give reference semantics with type safety.

### Error Handling Patterns

PLC code has no exceptions. Robust ST code uses explicit validation and status reporting.

```iecst
TYPE E_Status : (Ok := 0, InvalidArg := 1, OutOfRange := 2, DivZero := 3);
END_TYPE

FUNCTION FC_SafeDivide : E_Status
VAR_INPUT
    Num : REAL;
    Den : REAL;
END_VAR
VAR_OUTPUT
    Result : REAL;
END_VAR

Result := 0.0;
IF ABS(Den) < 1.0E-9 THEN
    FC_SafeDivide := E_Status#DivZero;
    RETURN;
END_IF;

Result := Num / Den;
FC_SafeDivide := E_Status#Ok;
END_FUNCTION

// Usage
Status := FC_SafeDivide(Num := Flow, Den := Area, Result => Velocity);
IF Status <> E_Status#Ok THEN
    VelocityValid := FALSE;
END_IF;
```

Recommended practices:

- **Guard clauses** for invalid parameters at the top of each POU.
- **Validity flags** alongside values (as in the sample structure above) so consumers can distinguish "zero" from "no data".
- **Saturating or clamped arithmetic** (`LIMIT`, `MIN`, `MAX`) where overflow is possible.
- **Status or diagnostic outputs** on every nontrivial function block, with defined meaning for each code.
- **Defined safe values** on invalid input rather than leaving outputs unchanged by accident.

### Program Architecture

```mermaid
flowchart TD
    subgraph Task["Cyclic Task"]
        A["PRG_Main"] --> B["Input mapping: hardware signals to named variables"]
        B --> C["Equipment layer: FB_Pump, FB_Gripper, FB_PID instances"]
        C --> D["Sequence layer: state machines call equipment commands"]
        D --> E["Alarm and diagnostics layer"]
        E --> F["Output mapping: named variables to hardware signals"]
    end
    G["Physical inputs"] --> B
    F --> H["Physical outputs"]
    I["HMI / SCADA / OPC UA"] <--> D
```

A layered structure keeps responsibilities separate: input mapping is the only code that touches hardware addresses, equipment blocks encapsulate device logic, sequence blocks coordinate equipment, and output mapping is the only code that writes to hardware.

### Coding Conventions

| Topic | Recommendation |
| --- | --- |
| Naming | Consistent prefixes by kind (for example `FB_` function blocks, `FC_` functions, `E_` enumerations, `T_` structures), descriptive names, no abbreviations that need a glossary |
| Constants | Declare with `CONSTANT`; avoid magic numbers and unexplained literals |
| Single writer | Each variable, and especially each output, is assigned in exactly one place |
| Function blocks | Prefer instances with clear interfaces over global variables |
| Control flow | Always provide `ELSE` on `CASE`; keep nesting shallow; use guard clauses |
| Loops | Bounded, small, and commented with the bound |
| Conversions | Explicit and range-checked |
| Comments | Explain intent and units, not syntax; document assumptions (polarity, units, timing) |
| Formatting | One statement per line, consistent indentation, line length limits |
| Structure | Short POUs with a single responsibility; split when a block grows past a screen or two |
| Libraries | Version them and test them independently of any machine project |

The **PLCopen coding guidelines** provide a widely used baseline for rules such as these, and static-analysis tools in many IDEs can enforce them automatically.

### Testing Structured Text

ST code is text, so it can be unit-tested with scan-by-scan harnesses and reviewed with standard tools.

```iecst
PROGRAM Test_Clamp
VAR
    Step   : INT := 0;
    Failed : BOOL := FALSE;
    Done   : BOOL := FALSE;
    Passed : BOOL := FALSE;
END_VAR

CASE Step OF
    0:  Failed := Failed OR (FC_Clamp(Value := 5.0,  Lo := 0.0, Hi := 10.0) <> 5.0);
        Step := 1;
    1:  Failed := Failed OR (FC_Clamp(Value := -3.0, Lo := 0.0, Hi := 10.0) <> 0.0);
        Step := 2;
    2:  Failed := Failed OR (FC_Clamp(Value := 12.0, Lo := 0.0, Hi := 10.0) <> 10.0);
        Step := 3;
    3:  Passed := NOT Failed;
        Done := TRUE;
END_CASE;
END_PROGRAM
```

Testing practices:

- **Unit tests** for functions and function blocks, with edge cases (limits, empty or invalid data, state transitions, timeouts, restart behavior). Exact floating-point comparisons are safe here only because the clamp returns its inputs unchanged; use tolerances for computed values.
- **Simulation** on a soft PLC or vendor simulator to step the scan cycle, bearing in mind that timing results from simulators are not representative of real hardware.
- **Fault injection**: invalid inputs, sensor loss, timeout paths, and power-cycle behavior.
- **Static analysis and code review** against the team's coding standard.
- **Scan-time budgeting**: measure worst-case execution time of each periodic task on target hardware with all functions exercised.
- Where supported, use dedicated frameworks (for example the test managers of CODESYS-based tools or open-source libraries such as TcUnit for TwinCAT) [availability and capabilities depend on the toolchain].

### Vendor Dialects

| Platform (typical) | Structured Text characteristics |
| --- | --- |
| CODESYS-based, Beckhoff TwinCAT 3 | Closest to the standard; broad third-edition support including object-oriented features; vendor extensions such as `POINTER TO`, `ADR`, attributes and pragmas |
| Siemens TIA Portal (SCL) | Pascal-like language with the same core control structures; local variables referenced with a `#` prefix and global tags quoted; function blocks use instance data blocks; some standard IEC features differ in naming and behavior |
| Rockwell Studio 5000 (Logix) | Structured Text routines with tag-based memory; reusable logic is typically packaged as Add-On Instructions; syntax and available features differ from the standard in places |
| Other vendors | Usually offer a conforming core with vendor libraries and variations in types, strings, and conversions |

This is a general summary only; features differ by product family and software version, so confirm against current vendor documentation. To keep code portable, isolate vendor-specific calls and types behind interfaces, and keep core algorithms in standard-conforming ST.

### Common Pitfalls

- **Blocking loops** that wait for inputs, which can never terminate and trip the watchdog.
- **Unbounded or data-dependent loop counts** that inflate worst-case scan time.
- **Calling function block instances conditionally**, so timers and edge detectors miss updates.
- **Multiple writers** to the same output or state variable, producing last-write-wins behavior.
- **Level signals used as events** (counting or triggering every scan instead of using edge detection).
- **Exact `REAL` equality** after calculation.
- **Integer overflow and truncation** in arithmetic and conversions.
- **Unchecked array indices** and division by values that can be zero.
- **Missing `ELSE` in `CASE`**, leaving illegal states unhandled.
- **Reading stale data** by evaluating a consumer before its producer within the same scan unintentionally.
- **Using the wrong task period** for control algorithms, so discrete-time constants (such as `Ts`) no longer match actual execution.
- **Uninitialized or incorrectly retained variables** after restart.
- **Heavy string or floating-point work in fast tasks.**
- **Assuming identical vendor behavior** for strings, conversions, overflow, short-circuit evaluation, and enumerator syntax.

### Design Checklist

1. Choose ST for algorithms, data handling, and state machines, and call it from other languages where graphical logic is more readable.
2. Define POU interfaces (inputs, outputs, status) before writing bodies.
3. Keep functions pure and put all state in function block instances.
4. Bound every loop and measure worst-case execution time on target hardware.
5. Model waiting and sequencing as state machines with timeouts and a defined fault state.
6. Assign each output and state variable in one place.
7. Use edge detection for events, and guard divisions, indices, and conversions.
8. Define startup, restart, retention, and safe-state behavior explicitly.
9. Apply a written coding standard and automate checks where possible.
10. Test with scan-by-scan scenarios, fault injection, and review before commissioning.

**Conclusion**

Structured Text gives industrial automation engineers a compact, expressive, text-based language for the logic that graphical languages express awkwardly: algorithms, data structures, parameterized equipment control, and state machines. Its effectiveness depends on respecting the PLC execution model: bounded loops, state-based sequencing instead of blocking waits, single-writer outputs, explicit edge detection, and defined behavior for faults and restarts. Combined with modular function block design, disciplined conventions, and systematic testing, ST yields maintainable, reusable control software that works across the layers of an automation system.

**Related Topics**

- Function Block Diagram and Ladder Diagram programming alongside ST
- Sequential Function Chart and state machine frameworks (for example PackML)
- IEC 61131-3 object-oriented programming (classes, interfaces, inheritance)
- PLCopen coding guidelines and static analysis for PLC code
- PLCopen Motion Control function blocks in ST
- PID tuning, discretization methods, and advanced control in PLCs
- PLC scan cycle, task scheduling, and worst-case execution time analysis
- Unit testing, simulation, and virtual commissioning for PLC software
- Library design and versioning for reusable PLC code
- Vendor dialects: Siemens SCL, Rockwell ST, and CODESYS/TwinCAT extensions
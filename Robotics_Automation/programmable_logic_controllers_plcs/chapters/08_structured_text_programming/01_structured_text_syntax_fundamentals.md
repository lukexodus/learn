## Structured text syntax fundamentals


### Overview

Structured Text (ST) is a high-level, textual programming language defined in IEC 61131-3. Its syntax is derived from Pascal and Ada. It is block-structured, strongly typed, and case-insensitive, and it is designed for algorithmic logic, mathematics, data manipulation, and complex decision making that is cumbersome to express in graphical languages such as Ladder Diagram (LD) or Function Block Diagram (FBD).

ST is used in the body of any Program Organization Unit (POU): programs, function blocks, and functions. It is also used for transition conditions and actions in Sequential Function Chart (SFC). Vendor implementations vary: Siemens calls its dialect SCL (Structured Control Language), Rockwell uses "Structured Text" with some non-standard extensions, and CODESYS-based and Beckhoff TwinCAT platforms follow the standard closely with additions such as object-oriented features. Always confirm behavior against the target platform's documentation.

**Key Points**

- Statements end with a semicolon `;`.
- Keywords, identifiers, and variable names are case-insensitive (`IF`, `if`, and `If` are equivalent).
- Whitespace and line breaks are insignificant except inside string literals.
- Assignment uses `:=`; comparison for equality uses `=`.
- Code is organized into declaration sections followed by an executable body.

### Program Structure

An ST POU consists of a header, a declaration part, and a body.

```iecst
PROGRAM PRG_Example
VAR
    Counter   : INT := 0;
    Enabled   : BOOL;
    Setpoint  : REAL := 25.0;
END_VAR

// Body (executable statements)
IF Enabled THEN
    Counter := Counter + 1;
END_IF;

END_PROGRAM
```

#### POU Types and Their Keywords

| POU Type | Opening Keyword | Closing Keyword | State Retained |
| --- | --- | --- | --- |
| Program | `PROGRAM` | `END_PROGRAM` | Yes |
| Function Block | `FUNCTION_BLOCK` | `END_FUNCTION_BLOCK` | Yes (per instance) |
| Function | `FUNCTION name : TYPE` | `END_FUNCTION` | No |

**Example: Function with a return value**

```iecst
FUNCTION Clamp : REAL
VAR_INPUT
    Value : REAL;
    Lo    : REAL;
    Hi    : REAL;
END_VAR

IF Value < Lo THEN
    Clamp := Lo;
ELSIF Value > Hi THEN
    Clamp := Hi;
ELSE
    Clamp := Value;
END_IF;

END_FUNCTION
```

In a function, the return value is assigned to the function's own name. Some platforms also allow a `RETURN` statement to exit early.

### Lexical Elements

#### Comments

```iecst
(* Traditional IEC block comment,
   can span multiple lines *)

// Single-line comment (widely supported; part of the standard since Edition 3)

/* C-style block comment (vendor extension on some platforms) */
```

[Unverified: comment style support, including nesting rules, varies by platform and version.]

#### Identifiers

- Begin with a letter or underscore, followed by letters, digits, or underscores.
- Must not be a reserved keyword.
- Consecutive underscores and trailing underscores are prohibited by the standard, though some tools allow them.

```iecst
MotorSpeed      // valid
_temp1          // valid (leading underscore)
Tank_Level_PV   // valid
2ndValve        // invalid (starts with digit)
```

#### Literals

| Type | Examples | Notes |
| --- | --- | --- |
| Integer (decimal) | `42`, `-7`, `1_000_000` | Underscores are permitted as separators |
| Integer (binary) | `2#1010_0101` | Base prefix `2#` |
| Integer (octal) | `8#755` | Base prefix `8#` |
| Integer (hex) | `16#FF`, `16#DEAD_BEEF` | Base prefix `16#` |
| Real | `3.14`, `-0.5`, `1.5E3`, `2.0e-4` | Decimal point required for real literal |
| Boolean | `TRUE`, `FALSE` | May also be written `BOOL#1`, `BOOL#0` |
| String | `'Hello'` | Single quotes; `$` is the escape character |
| Wide string | `"Hello"` | Double quotes (WSTRING) |
| Time | `T#5s`, `T#1h30m`, `TIME#250ms` | Duration |
| Date | `D#2026-09-29` | `DATE#` also valid |
| Time of day | `TOD#14:30:00` |  |
| Date and time | `DT#2026-09-29-14:30:00` |  |
| Typed literal | `INT#100`, `REAL#3.0` | Explicit type prefix |

**String escapes** use `$`: `$N` (newline), `$R` (carriage return), `$T` (tab), `$$` (literal dollar), `$'` (literal single quote).

### Data Types

#### Elementary Types

| Category | Types | Typical Size |
| --- | --- | --- |
| Boolean | `BOOL` | 1 bit (often stored as 8 bits) |
| Bit strings | `BYTE`, `WORD`, `DWORD`, `LWORD` | 8, 16, 32, 64 bits |
| Signed integers | `SINT`, `INT`, `DINT`, `LINT` | 8, 16, 32, 64 bits |
| Unsigned integers | `USINT`, `UINT`, `UDINT`, `ULINT` | 8, 16, 32, 64 bits |
| Floating point | `REAL`, `LREAL` | 32, 64 bits (IEEE 754) |
| Time and date | `TIME`, `DATE`, `TIME_OF_DAY` (`TOD`), `DATE_AND_TIME` (`DT`) | Platform dependent |
| Character | `STRING`, `WSTRING` | Variable/declared length |

Integer ranges follow from bit width. For a signed $n$-bit integer:

$$-2^{n-1} \le x \le 2^{n-1} - 1$$

For example, `INT` (16-bit) spans $-32768$ to $32767$, and `UINT` spans $0$ to $65535$.

#### Derived Types

```iecst
TYPE
    // Enumeration
    E_State : (Idle, Running, Fault, Stopped);

    // Subrange
    T_Percent : INT (0..100);

    // Array
    T_Samples : ARRAY[0..9] OF REAL;

    // Structure
    ST_Motor :
    STRUCT
        Start   : BOOL;
        Running : BOOL;
        Speed   : REAL;
        Hours   : UDINT;
    END_STRUCT;
END_TYPE
```

**Key Points**

- ST is strongly typed: mixing types without conversion is generally a compile-time error.
- Enumerated values improve readability compared with magic numbers.
- Structures group related data and are ideal for equipment and recipe records.

### Variable Declarations

#### Declaration Sections

| Section | Scope and Purpose |
| --- | --- |
| `VAR ... END_VAR` | Local variables (persist in programs and FBs; re-initialized on each call in functions) |
| `VAR_INPUT` | Values passed into the POU |
| `VAR_OUTPUT` | Values returned from the POU |
| `VAR_IN_OUT` | Passed by reference; both read and written |
| `VAR_GLOBAL` | Visible across the project |
| `VAR_EXTERNAL` | Refers to a global declared elsewhere |
| `VAR_TEMP` | Temporary variables that exist only for the call |
| `VAR CONSTANT` | Constants; assignment is prohibited |
| `VAR RETAIN` | Retained through power cycles |
| `VAR PERSISTENT` | Retained through program download or reset (vendor/edition dependent) |

```iecst
FUNCTION_BLOCK FB_Demo
VAR_INPUT
    Enable  : BOOL;
    Target  : REAL;
END_VAR
VAR_OUTPUT
    Active  : BOOL;
    Result  : REAL;
END_VAR
VAR_IN_OUT
    Data    : ARRAY[0..9] OF REAL;
END_VAR
VAR
    Step    : INT := 0;
    Timer   : TON;
END_VAR
VAR CONSTANT
    MaxCount : INT := 100;
END_VAR
VAR RETAIN
    RunHours : UDINT;
END_VAR

// body...

END_FUNCTION_BLOCK
```

#### Initialization

Variables can carry initial values using `:=` in the declaration.

```iecst
VAR
    Speed     : REAL := 1500.0;
    Names     : ARRAY[1..3] OF STRING[20] := ['Pump1', 'Pump2', 'Pump3'];
    Motor     : ST_Motor := (Start := FALSE, Speed := 0.0);
END_VAR
```

Uninitialized variables typically default to zero or `FALSE`, though this is platform dependent, and relying on it is discouraged. [Unverified: default initialization behavior varies by vendor and memory area.]

#### Direct Addressing

```iecst
VAR
    StartPB AT %IX0.0 : BOOL;     // digital input
    Motor   AT %QX0.1 : BOOL;     // digital output
    TankLvl AT %IW10  : INT;      // analog input word
END_VAR
```

The prefixes are `%I` (input), `%Q` (output), `%M` (memory); the size letters are `X` (bit), `B` (byte), `W` (word), `D` (double word), `L` (long word). Using symbolic names mapped to addresses in one place is recommended over scattering raw addresses through logic.

### Operators

#### Operator Precedence (Highest to Lowest)

| Priority | Operator | Description |
| --- | --- | --- |
| 1 (highest) | `( )` | Parenthesization |
| 2 | `function(args)` | Function/FB call evaluation |
| 3 | `**` | Exponentiation |
| 4 | `-` `NOT` | Unary negation, Boolean/bitwise complement |
| 5 | `*` `/` `MOD` | Multiply, divide, modulo |
| 6 | `+` `-` | Add, subtract |
| 7 | `<` `>` `<=` `>=` | Relational |
| 8 | `=` `<>` | Equality, inequality |
| 9 | `AND` `&` | Boolean/bitwise AND |
| 10 | `XOR` | Exclusive OR |
| 11 (lowest) | `OR` | Boolean/bitwise OR |

Operators of equal priority evaluate left to right. Use parentheses liberally to make intent explicit.

**Example**

```iecst
Result := (A + B) * C - D / 2;
Alarm  := (Temp > HiLimit) AND NOT Bypass OR EmergencyStop;
```

The second line is evaluated as `((Temp > HiLimit) AND (NOT Bypass)) OR EmergencyStop`. Parentheses would make this clearer to readers.

#### Arithmetic

```iecst
X := 7 + 3;         // 10
X := 7 - 3;         // 4
X := 7 * 3;         // 21
Y := 7.0 / 2.0;     // 3.5 (REAL division)
Z := 7 / 2;         // 3   (integer division truncates toward zero)
R := 7 MOD 3;       // 1
P := 2.0 ** 3.0;    // 8.0 (exponentiation, REAL operands)
```

Integer division truncates. For a floating result from integer variables, convert first:

```iecst
Avg := INT_TO_REAL(Sum) / INT_TO_REAL(Count);
```

Division by zero: integer division by zero typically raises a runtime fault or exception on many platforms, and real division yields infinity or NaN per IEEE 754. Guard denominators explicitly.

```iecst
IF Count <> 0 THEN
    Avg := INT_TO_REAL(Sum) / INT_TO_REAL(Count);
ELSE
    Avg := 0.0;
END_IF;
```

#### Boolean and Bitwise

`AND`, `OR`, `XOR`, and `NOT` operate on `BOOL` as logical operators and on `BYTE`/`WORD`/`DWORD`/`LWORD` as bitwise operators.

```iecst
Flags := Flags OR 16#0001;       // set bit 0
Flags := Flags AND 16#FFFE;      // clear bit 0
Masked := Status AND 16#00FF;    // isolate low byte
```

Shift and rotate are provided as standard functions:

| Function | Purpose |
| --- | --- |
| `SHL(IN, N)` | Shift left N bits |
| `SHR(IN, N)` | Shift right N bits |
| `ROL(IN, N)` | Rotate left |
| `ROR(IN, N)` | Rotate right |

#### Short-Circuit Evaluation

The standard does not guarantee short-circuit evaluation of `AND`/`OR`. Some compilers evaluate all operands, so an expression such as `(Index < 10) AND (Arr[Index] > 0)` may still access `Arr[Index]` when `Index` is out of range. Use nested `IF` statements when operand safety matters. [Unverified: short-circuit behavior varies by compiler.]

```iecst
IF Index >= 0 AND Index <= 9 THEN
    IF Arr[Index] > 0 THEN
        // safe access
    END_IF;
END_IF;
```

### Assignment Statement

```iecst
Variable := Expression;
```

- The left side must be a writable variable (not a constant or input to a function).
- Types must match or be explicitly converted.
- Assignments are executed in order, and the value is available to subsequent statements immediately within the same scan.

```iecst
A := 10;
B := A * 2;        // B = 20
A := B + 5;        // A = 25
```

### Type Conversion

ST requires explicit conversion between many types. The standard defines conversion functions of the form `<SOURCE>_TO_<TARGET>`.

```iecst
RealVal := INT_TO_REAL(IntVal);
IntVal  := REAL_TO_INT(RealVal);      // rounds to nearest (platform-defined tie behavior)
IntVal  := TRUNC(RealVal);            // truncates toward zero (returns integer type per platform)
Str     := INT_TO_STRING(IntVal);
Wd      := BYTE_TO_WORD(ByteVal);
```

**Key Points**

- Narrowing conversions (for example, `DINT` to `INT`) can lose data; range-check before converting.
- `REAL_TO_INT` uses rounding; `TRUNC` truncates. The difference matters for scaled analog values.
- Implicit widening conversions (for example, `SINT` to `INT`) are allowed on many platforms but not all.

### Control Statements

#### IF / ELSIF / ELSE

```iecst
IF Temp > 100.0 THEN
    Alarm := TRUE;
ELSIF Temp > 80.0 THEN
    Warning := TRUE;
ELSE
    Alarm := FALSE;
    Warning := FALSE;
END_IF;
```

The condition must be a `BOOL` expression. `ELSIF` (one word) chains conditions; `ELSE` is optional.

#### CASE

```iecst
CASE State OF
    0:      // Idle
        Motor := FALSE;
        IF StartCmd THEN State := 10; END_IF;

    10:     // Starting
        Motor := TRUE;
        IF Running THEN State := 20; END_IF;

    20..29: // Running subrange
        Motor := TRUE;

    30, 31: // Multiple discrete values
        Motor := FALSE;

    ELSE
        State := 0;    // default branch
END_CASE;
```

- The selector must be an integer or enumerated type.
- Cases can be single values, comma-separated lists, or subranges (`a..b`).
- There is no fall-through between cases (unlike C's `switch`).
- Enumerations make state machines more readable:

```iecst
CASE eState OF
    E_State.Idle:    // ...
    E_State.Running: // ...
    E_State.Fault:   // ...
END_CASE;
```

#### FOR

```iecst
FOR i := 0 TO 9 BY 1 DO
    Total := Total + Samples[i];
END_FOR;
```

- `BY` is optional (default 1); it may be negative for a down-count.
- The loop variable must be an integer type.
- Avoid modifying the loop variable inside the body.
- Bounds are evaluated at loop start per the standard, but some platforms differ.

```iecst
FOR i := 9 TO 0 BY -1 DO
    Buffer[i+1] := Buffer[i];   // shift toward higher index
END_FOR;
```

#### WHILE

```iecst
WHILE Index < 10 AND NOT Found DO
    IF Table[Index] = Target THEN
        Found := TRUE;
    ELSE
        Index := Index + 1;
    END_IF;
END_WHILE;
```

The condition is tested before each iteration. If the condition never becomes false, the loop never ends.

#### REPEAT

```iecst
REPEAT
    Count := Count + 1;
UNTIL Count >= 10
END_REPEAT;
```

The body always executes at least once; the condition is tested after each iteration, and the loop ends when it becomes `TRUE`.

#### EXIT, CONTINUE, and RETURN

| Statement | Effect |
| --- | --- |
| `EXIT;` | Leaves the innermost loop |
| `CONTINUE;` | Skips to the next iteration (Edition 3 / vendor support varies) |
| `RETURN;` | Leaves the POU immediately |

```iecst
FOR i := 0 TO 99 DO
    IF Data[i] < 0 THEN
        EXIT;
    END_IF;
END_FOR;
```

**Important Scan-Time Warning**

A PLC executes ST inside the scan cycle. A long or unbounded loop delays all other logic and can trip the watchdog timer, causing a controller fault. Keep loops bounded and short. If a large data set must be processed, spread work across several scans using an index that advances a fixed amount per scan.

$$T_{scan} = T_{input} + T_{logic} + T_{output} + T_{overhead}, \quad T_{scan} < T_{watchdog}$$

### Calling Functions and Function Blocks

#### Calling a Function

```iecst
// Formal call (named parameters)
Scaled := ScaleLinear(Raw := AI_Raw, RawMin := 0.0, RawMax := 27648.0,
                      EngMin := 0.0, EngMax := 100.0);

// Informal call (positional parameters)
Scaled := ScaleLinear(AI_Raw, 0.0, 27648.0, 0.0, 100.0);

// Standard function
Larger := MAX(A, B);
Root   := SQRT(Value);
```

Formal (named) calls are more robust to interface changes and are recommended.

#### Calling a Function Block Instance

```iecst
VAR
    StartDelay : TON;
    Edge       : R_TRIG;
END_VAR

// Call the instance each scan with inputs assigned; read outputs afterward
StartDelay(IN := StartPB, PT := T#3s);
IF StartDelay.Q THEN
    Motor := TRUE;
END_IF;

// Output assignment operator (=>) in the call
Edge(CLK := Sensor, Q => SensorRising);
```

**Key Points**

- Each function block instance holds its own state.
- Call each instance exactly once per scan. Multiple calls advance timers and edge detectors incorrectly.
- Outputs can be read as `Instance.Output` after the call.
- `:=` assigns inputs; `=>` captures outputs in the call.

### Standard Function Blocks Commonly Used From ST

| Block | Purpose |
| --- | --- |
| `TON` | On-delay timer |
| `TOF` | Off-delay timer |
| `TP` | Pulse timer |
| `CTU` / `CTD` / `CTUD` | Counters (up, down, up/down) |
| `R_TRIG` / `F_TRIG` | Rising/falling edge detectors |
| `RS` / `SR` | Reset-dominant / set-dominant bistables |

**Example: Timer with counter**

```iecst
VAR
    Tmr  : TON;
    Cnt  : CTU;
    Edge : R_TRIG;
END_VAR

Tmr(IN := SensorActive, PT := T#2s);
Edge(CLK := Tmr.Q);
Cnt(CU := Edge.Q, RESET := ResetPB, PV := 10);

BatchFull := Cnt.Q;
CurrentCount := Cnt.CV;
```

### Arrays, Structures, and Strings

#### Arrays

```iecst
VAR
    Temps  : ARRAY[0..7] OF REAL;
    Matrix : ARRAY[0..2, 0..2] OF INT;
    Sum    : REAL;
    i      : INT;
END_VAR

FOR i := 0 TO 7 DO
    Sum := Sum + Temps[i];
END_FOR;

Matrix[1, 2] := 5;
```

Array indexes are checked at compile time for constants, but runtime checking varies by platform. Out-of-range runtime indexes can corrupt memory or fault the CPU, so validate indexes.

#### Structures

```iecst
VAR
    Pump1 : ST_Motor;
END_VAR

Pump1.Start := TRUE;
Pump1.Speed := 1450.0;
IF Pump1.Running THEN
    Pump1.Hours := Pump1.Hours + 1;
END_IF;
```

#### Strings

```iecst
VAR
    Msg  : STRING[40];
    Name : STRING := 'Pump';
    Len  : INT;
END_VAR

Msg := CONCAT(Name, '_01');       // 'Pump_01'
Len := LEN(Msg);                  // 7
Msg := INSERT(Msg, 'A', 4);
Pos := FIND(Msg, '_');
Sub := MID(Msg, 3, 1);            // 3 characters starting at position 1
Msg := REPLACE(Msg, 'X', 1, 3);
Msg := LEFT(Msg, 3);
Msg := RIGHT(Msg, 2);
```

String functions (`LEN`, `LEFT`, `RIGHT`, `MID`, `CONCAT`, `INSERT`, `DELETE`, `REPLACE`, `FIND`) are standard, but the maximum string length, memory cost, and function availability vary. Fixed-length declarations such as `STRING[40]` help control memory usage.

### Pointers, References, and Advanced Features (Vendor and Edition Dependent)

| Feature | Notes |
| --- | --- |
| `POINTER TO`, `ADR()`, `^` | CODESYS-style pointers; risky with regard to memory safety |
| `REFERENCE TO` | Safer alias to a variable |
| Methods, properties, interfaces | Object-oriented extensions (IEC 61131-3 Edition 3, implemented on CODESYS/TwinCAT and others) |
| `__NEW`, `__DELETE` | Dynamic memory (vendor specific; often discouraged in real-time code) |

Portable, safety-critical, or long-lived projects typically avoid pointer arithmetic and dynamic memory. [Unverified: support and syntax differ significantly between vendors.]

### Coding Conventions

#### Naming

| Item | Convention (example) |
| --- | --- |
| Programs and FBs | `PRG_Main`, `FB_MotorControl` |
| Functions | `F_ScaleLinear` or `ScaleLinear` |
| Booleans | Prefix `x` or `b`: `xRunning` |
| Integers | Prefix `i`, `n`, or `di`: `iCounter` |
| Reals | Prefix `r`: `rTemperature` |
| Timers | Prefix `t` or `tmr`: `tmrDelay` |
| Constants | Uppercase: `MAX_SPEED` |
| Enumerations | Prefix `E_`: `E_State` |
| Structures | Prefix `ST_`: `ST_Motor` |

Conventions vary between organizations; consistency within a project matters more than the specific scheme.

#### Layout

```iecst
// Good: one statement per line, consistent indentation, comments explaining intent
IF (Level > HiLevel) AND NOT Bypass THEN
    // High level: close inlet valve and start alarm
    InletValve := FALSE;
    HiAlarm    := TRUE;
END_IF;
```

### Worked Example: Motor Start/Stop With Fault Handling

**Requirement:** Start a motor with a start pushbutton, stop it with a stop pushbutton or a fault, delay start-up confirmation by 3 seconds, and detect a failure to reach running feedback.

```iecst
PROGRAM PRG_MotorControl
VAR
    // Inputs
    xStartPB   AT %IX0.0 : BOOL;
    xStopPB    AT %IX0.1 : BOOL;    // normally closed field wiring assumed
    xRunFB     AT %IX0.2 : BOOL;    // motor contactor auxiliary feedback
    xOverload  AT %IX0.3 : BOOL;    // TRUE = healthy

    // Outputs
    xMotorCmd  AT %QX0.0 : BOOL;
    xFaultLamp AT %QX0.1 : BOOL;

    // Internal
    eState     : E_MotorState;
    tmrStart   : TON;
    xLatchRun  : BOOL;
    xFault     : BOOL;
    trigStart  : R_TRIG;
END_VAR

trigStart(CLK := xStartPB);

CASE eState OF
    E_MotorState.Idle:
        xMotorCmd := FALSE;
        tmrStart(IN := FALSE, PT := T#3s);
        IF trigStart.Q AND xStopPB AND xOverload AND NOT xFault THEN
            eState := E_MotorState.Starting;
        END_IF;

    E_MotorState.Starting:
        xMotorCmd := TRUE;
        tmrStart(IN := TRUE, PT := T#3s);
        IF NOT xStopPB OR NOT xOverload THEN
            eState := E_MotorState.Idle;
        ELSIF xRunFB THEN
            eState := E_MotorState.Running;
        ELSIF tmrStart.Q THEN          // feedback never arrived
            xFault := TRUE;
            eState := E_MotorState.Fault;
        END_IF;

    E_MotorState.Running:
        xMotorCmd := TRUE;
        IF NOT xStopPB OR NOT xOverload OR NOT xRunFB THEN
            eState := E_MotorState.Idle;
        END_IF;

    E_MotorState.Fault:
        xMotorCmd  := FALSE;
        xFaultLamp := TRUE;
        IF xStopPB AND xOverload AND trigStart.Q THEN   // acknowledge and reset
            xFault     := FALSE;
            xFaultLamp := FALSE;
            eState     := E_MotorState.Idle;
        END_IF;
END_CASE;

END_PROGRAM
```

With the supporting type:

```iecst
TYPE E_MotorState : (Idle, Starting, Running, Fault); END_TYPE
```

**Output (expected behavior)**

| Condition | eState | xMotorCmd | xFaultLamp |
| --- | --- | --- | --- |
| Power-up | Idle | FALSE | FALSE |
| Start pressed, all healthy | Starting | TRUE | FALSE |
| Feedback received within 3 s | Running | TRUE | FALSE |
| No feedback after 3 s | Fault | FALSE | TRUE |
| Stop pressed while running | Idle | FALSE | FALSE |
| Reset (stop released, start pressed) | Idle | FALSE | FALSE |

The example is a teaching illustration. Real motor circuits require hardwired emergency stops and safety functions independent of the PLC program.

### Execution Flow Diagram

```mermaid
flowchart TD
    A[Scan Start: Read Inputs] --> B[Execute ST Statements Top to Bottom]
    B --> C{IF / CASE Branch}
    C -->|Condition TRUE| D[Execute Branch Body]
    C -->|Condition FALSE| E[Skip or ELSE Branch]
    D --> F[Loop Statements: FOR / WHILE / REPEAT]
    E --> F
    F --> G[Call FB Instances and Functions]
    G --> H[Write Outputs]
    H --> I{Scan Time under Watchdog?}
    I -->|Yes| A
    I -->|No| J[Watchdog Fault]
```

### SVG: Anatomy of an ST POU

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 300" width="560" height="300" font-family="Consolas, Menlo, monospace" font-size="12">
<text x="280" y="20" text-anchor="middle" font-size="14" font-weight="bold" font-family="Arial, Helvetica, sans-serif">Anatomy of an ST Function Block (svg_diagram)</text>
<rect x="20" y="35" width="330" height="245" fill="#f9fafb" stroke="#374151" />
<rect x="20" y="35" width="330" height="26" fill="#e8f0fe" stroke="#1a56db" />
<text x="30" y="53">FUNCTION_BLOCK FB_Demo</text>
<rect x="20" y="61" width="330" height="100" fill="#fef3c7" stroke="#b45309" />
<text x="30" y="80">VAR_INPUT Enable : BOOL; END_VAR</text>
<text x="30" y="100">VAR_OUTPUT Active : BOOL; END_VAR</text>
<text x="30" y="120">VAR Step : INT; END_VAR</text>
<text x="30" y="140">VAR Tmr : TON; END_VAR</text>
<rect x="20" y="161" width="330" height="94" fill="#dcfce7" stroke="#15803d" />
<text x="30" y="181">IF Enable THEN</text>
<text x="46" y="200">Step := Step + 1;</text>
<text x="46" y="219">Active := TRUE;</text>
<text x="30" y="238">END_IF;</text>
<rect x="20" y="255" width="330" height="25" fill="#e8f0fe" stroke="#1a56db" />
<text x="30" y="272">END_FUNCTION_BLOCK</text>
<line x1="350" y1="48" x2="400" y2="48" stroke="#111" />
<text x="405" y="52" font-family="Arial, Helvetica, sans-serif">Header / footer</text>
<line x1="350" y1="110" x2="400" y2="110" stroke="#111" />
<text x="405" y="114" font-family="Arial, Helvetica, sans-serif">Declaration part</text>
<line x1="350" y1="208" x2="400" y2="208" stroke="#111" />
<text x="405" y="212" font-family="Arial, Helvetica, sans-serif">Executable body</text>
</svg>

### Common Errors and Pitfalls

| Mistake | Effect | Remedy |
| --- | --- | --- |
| Using `=` for assignment | Compile error or unintended comparison | Use `:=` for assignment |
| Missing `;` after `END_IF`, `END_FOR`, etc. | Syntax error | Terminate every statement, including block terminators |
| Integer division where a real result is expected | Truncated result | Convert operands to `REAL` first |
| Unbounded `WHILE` loop | Watchdog fault | Bound iterations; process incrementally |
| Calling an FB instance multiple times per scan | Timers and edge detectors misbehave | One call per instance per scan |
| Array index out of range | Memory corruption or CPU fault | Validate the index before access |
| Comparing `REAL` values with `=` | Rounding errors give false negatives | Compare with a tolerance: `ABS(A - B) < Eps` |
| Relying on default initial values | Behavior differs on cold vs. warm restart | Initialize explicitly |
| Assigning to a `VAR_INPUT` of a function | Compile error | Copy the input to a local variable |
| Reusing output variables as scratch space | Glitchy outputs on physical hardware | Compute in locals; write outputs once |
| Missing `ELSE` in `CASE` | Undefined behavior for unexpected values | Add a default branch |

**Floating-point comparison example**

```iecst
IF ABS(Measured - Target) < 0.01 THEN
    AtSetpoint := TRUE;
END_IF;
```

### Best Practices

1. **Write for the reader.** Choose descriptive names and comment intent, not mechanics.
2. **Keep POUs small and single-purpose.** Move reusable logic into functions and function blocks.
3. **Prefer `CASE` with enumerations** for state machines.
4. **Use formal (named) calls** for function blocks and functions.
5. **Bound all loops** and consider scan-time impact.
6. **Validate inputs**: check ranges, divide-by-zero risks, and array indexes.
7. **Assign outputs in one place** to avoid conflicting writes.
8. **Avoid magic numbers**: use constants and enumerations.
9. **Use explicit type conversions** and comment lossy ones.
10. **Test on a simulator** before deploying on live equipment.

### Conclusion

Structured Text provides a compact, expressive syntax for PLC logic that benefits from strong typing, block structure, and familiar control statements. Mastery of the fundamentals, meaning program structure, declarations and data types, operators and precedence, assignment and conversion, control flow, and calls to functions and function blocks, provides the foundation for more advanced ST work such as state machines, data processing, and reusable libraries. Because ST executes inside the deterministic PLC scan cycle, disciplined loop bounding, explicit initialization, and careful type handling are as important as syntax knowledge.

### Related Topics

- Variables, data types, and scope in Structured Text
- Control flow statements in depth (`IF`, `CASE`, `FOR`, `WHILE`, `REPEAT`)
- Functions vs. function blocks in Structured Text
- State machine design in Structured Text
- Arrays, structures, and user-defined data types
- String and date/time handling
- Structured Text vs. Ladder Logic and FBD: choosing the right language
- Object-oriented extensions: methods, properties, and interfaces
- Structured Text coding standards (PLCopen guidelines)
- Debugging and testing Structured Text programs
## Syntax, Comments, and Formatting


### Overview

**Structured Text (ST)** is the high-level textual language defined in IEC 61131-3 for programming PLCs. Its syntax resembles Pascal: statements end with semicolons, blocks are closed with explicit `END_` keywords, and assignment uses `:=`. This topic covers the lexical rules (the characters and tokens that make up a program), the statement grammar, the comment forms, and the formatting conventions that make ST code readable and maintainable.

An ST source file is built from these elements:

- **Keywords**: reserved words such as `IF`, `THEN`, `FOR`, `END_IF`, `VAR`. They cannot be used as identifiers.
- **Identifiers**: names for variables, functions, function blocks, and types.
- **Literals**: constant values (numeric, string, time, boolean).
- **Operators**: symbols or words that combine operands (`+`, `AND`, `<=`, `:=`).
- **Delimiters**: separators such as `;`, `,`, `(`, `)`, `[`, `]`.
- **Comments**: non-executable text for humans.
- **Whitespace**: spaces, tabs, and line breaks, which separate tokens but carry no meaning beyond that.

**Key Points**

- ST is **case-insensitive** for keywords and identifiers in the IEC standard (`IF`, `if`, and `If` are equivalent). Some vendor tools enforce or warn about case, so keep a consistent style.
- Every statement ends with a semicolon `;`. A missing semicolon is the most common compile error.
- Assignment is `:=`. Equality comparison is a single `=`. These are different operators.
- Comments use `(* ... *)` as the standard form. Many runtimes also accept `//` line comments and `/* ... */` block comments as extensions.
- Block-structured statements terminate with matching keywords: `END_IF`, `END_FOR`, `END_WHILE`, `END_REPEAT`, `END_CASE`.
- Formatting (indentation, naming, spacing) does not change program behavior, but it strongly affects readability, review, and defect rates.
- Vendor dialects differ (Siemens SCL, Rockwell ST, CODESYS ST, Beckhoff TwinCAT ST, Omron, Mitsubishi). Treat the examples as IEC-style and verify exact syntax in your platform's manual.

### Where ST Is Used

| Context | Typical use of ST |
| --- | --- |
| Algorithms and calculations | Scaling, filtering, PID helpers, statistics |
| Data handling | Loops over arrays, string parsing, recipe management |
| State machines | `CASE` statements for sequence control |
| Reusable function blocks | Motor, valve, and device control blocks |
| Communication logic | Frame building, checksum computation |
| Mixed-language projects | ST routines called from ladder or function block diagram |

### Program Organization Units and Skeleton

ST code lives inside **Program Organization Units (POUs)**: `PROGRAM`, `FUNCTION_BLOCK`, and `FUNCTION`. Each unit has a declaration section (variables) followed by a body (statements).

```mermaid
flowchart TD
    A["POU: PROGRAM, FUNCTION_BLOCK, or FUNCTION"] --> B["Declaration section"]
    A --> C["Body: statements"]
    B --> B1["VAR_INPUT, VAR_OUTPUT, VAR_IN_OUT"]
    B --> B2["VAR local, VAR CONSTANT, VAR RETAIN"]
    C --> C1["Assignments"]
    C --> C2["IF, CASE selections"]
    C --> C3["FOR, WHILE, REPEAT iterations"]
    C --> C4["Function and function block calls"]
    C --> C5["RETURN, EXIT, CONTINUE"]
```

**Example**

```iecst
(* Motor start/stop control with simple latching *)
PROGRAM PRG_MotorControl
VAR
    StartPB   : BOOL;     // start pushbutton, normally open
    StopPB    : BOOL;     // stop pushbutton, normally closed
    Overload  : BOOL;     // thermal overload, TRUE = tripped
    MotorRun  : BOOL;     // output to contactor
END_VAR

MotorRun := (StartPB OR MotorRun) AND StopPB AND NOT Overload;

END_PROGRAM
```

The declaration section is the text between `VAR` and `END_VAR`. The body is everything after it. The body is evaluated once per task scan, so `MotorRun` on the right-hand side is the value from the previous scan, which creates the latching behavior.

### Lexical Elements

#### Whitespace and Line Structure

Spaces, tabs, carriage returns, and line feeds separate tokens. Multiple spaces are equivalent to one. A statement can span several lines, and several statements can share one line, but one statement per line is the recommended practice.

```iecst
Result := Alpha
        + Beta
        + Gamma;          // one statement over three lines
```

Whitespace is not allowed inside a keyword, an identifier, or a multi-character operator. For example, `:=` cannot be written as `: =`, and `<=` cannot be written as `< =`.

#### Identifiers

An **identifier** is a name made of letters, digits, and underscores.

| Rule (IEC 61131-3) | Detail |
| --- | --- |
| First character | A letter or an underscore |
| Following characters | Letters, digits, underscores |
| Consecutive underscores | Not permitted in the standard (`Motor__Run` is invalid) |
| Trailing underscore | Not permitted in the standard |
| Case | Not significant (`MotorRun` and `MOTORRUN` are the same identifier) |
| Reserved words | Cannot be used as identifiers |
| Length | Implementation-defined |

Vendor tools often relax some of these rules (for example, allowing double underscores) or add others (for example, restricting special characters). Check your platform.

```iecst
Valid:    Motor1, _temp, Tank_Level, PumpSpeedSP
Invalid:  1Motor (starts with digit), Tank-Level (hyphen), Motor__Run (double underscore), IF (keyword)
```

#### Keywords

Keywords are reserved. The following are the main ST keywords defined by the standard (the full list also includes data type names, standard function names, and configuration keywords).

| Category | Keywords |
| --- | --- |
| Declarations | `PROGRAM`, `END_PROGRAM`, `FUNCTION`, `END_FUNCTION`, `FUNCTION_BLOCK`, `END_FUNCTION_BLOCK`, `VAR`, `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT`, `VAR_TEMP`, `VAR_EXTERNAL`, `VAR_GLOBAL`, `CONSTANT`, `RETAIN`, `END_VAR`, `TYPE`, `END_TYPE`, `STRUCT`, `END_STRUCT`, `ARRAY`, `OF` |
| Selection | `IF`, `THEN`, `ELSIF`, `ELSE`, `END_IF`, `CASE`, `END_CASE` |
| Iteration | `FOR`, `TO`, `BY`, `DO`, `END_FOR`, `WHILE`, `END_WHILE`, `REPEAT`, `UNTIL`, `END_REPEAT`, `EXIT`, `CONTINUE` |
| Control | `RETURN` |
| Operators | `AND`, `OR`, `XOR`, `NOT`, `MOD`, `AND_THEN`, `OR_ELSE` (the last two are in newer editions of the standard) |
| Literal keywords | `TRUE`, `FALSE`, `T#`, `TIME#`, `D#`, `DATE#`, `TOD#`, `DT#` |

`CONTINUE` and `AND_THEN`/`OR_ELSE` appear in later editions of the standard and are not available on every platform [Inference: availability depends on the vendor's supported edition].

#### Literals

| Literal type | Syntax | Examples |
| --- | --- | --- |
| Boolean | `TRUE`, `FALSE`, `BOOL#1`, `BOOL#0` | `TRUE` |
| Decimal integer | digits, optional sign | `42`, `-17`, `1_000_000` |
| Based integer | `2#` binary, `8#` octal, `16#` hexadecimal | `2#1010_1100`, `16#FF`, `8#777` |
| Real | digits with decimal point and optional exponent | `3.14`, `-0.5`, `1.0E3`, `2.5e-4` |
| Typed literal | `TYPE#value` | `INT#100`, `REAL#1.5`, `BYTE#16#7F` |
| String | single quotes | `'Hello'`, `'Line1$NLine2'` |
| Wide string | double quotes | `"Temperature"` |
| Duration | `T#` or `TIME#` | `T#5s`, `T#1h30m`, `TIME#250ms`, `T#-2s` |
| Date | `D#` or `DATE#` | `D#2026-11-06` |
| Time of day | `TOD#` | `TOD#14:30:00` |
| Date and time | `DT#` | `DT#2026-11-06-14:30:00` |

Underscores in numeric literals improve readability (`1_000_000`), and they have no effect on the value. A real literal needs a decimal point (`1.0`), because `1` is an integer literal.

**String escape sequences** use the dollar sign as the escape character in IEC strings:

| Escape | Meaning |
| --- | --- |
| `$$` | A literal dollar sign |
| `$'` | A literal single quote |
| `$L` or `$l` | Line feed |
| `$N` or `$n` | New line (platform-dependent, usually CR+LF or LF) |
| `$P` or `$p` | Form feed (page) |
| `$R` or `$r` | Carriage return |
| `$T` or `$t` | Tab |
| `$hh` | Character with the given two-digit hex code, for example `$41` is `A` |

```iecst
Message := 'Pump A: $'ON$' at 10$$$R$L';
```

### Comments

Comments document intent, and the compiler ignores them.

| Form | Syntax | Standard? | Notes |
| --- | --- | --- | --- |
| Block comment | `(* text *)` | Yes, IEC 61131-3 | Can span multiple lines |
| Line comment | `// text` | Yes, since the third edition | Ends at the end of the line |
| C-style block | `/* text */` | Common vendor extension | Not available on every platform |

**Example**

```iecst
(* ---------------------------------------------------------
   Tank level control
   Author : J. Smith
   Date   : 2026-11-06
   Purpose: Keep tank level between low and high setpoints.
   --------------------------------------------------------- *)

IF Level < LowSP THEN        // start filling below the low setpoint
    FillValve := TRUE;
ELSIF Level > HighSP THEN    // stop filling above the high setpoint
    FillValve := FALSE;
END_IF
```

#### Nesting and Commenting Out Code

Whether block comments nest depends on the platform and its comment syntax. The standard permits nesting of `(* ... *)` in later editions, but many tools do not support it.

```iecst
(* Outer comment
   (* inner comment *)     <-- may terminate the outer comment early on some platforms
   still inside? *)
```

To disable a block of code that already contains comments, a safe approach is to prefix each line with `//`, or to use the editor's built-in comment-out command, which usually handles this correctly. Some environments also offer conditional compilation directives, but these are vendor-specific.

#### Pragmas

A **pragma** is a compiler directive written between braces, such as `{attribute 'qualified_only'}` in CODESYS or `{ S7_Optimized_Access := 'TRUE' }` in TIA Portal. Pragmas are not part of the core ST grammar and they are not comments, so the syntax and effects are vendor-specific.

#### Useful Comment Practices

| Do | Avoid |
| --- | --- |
| Explain **why** the code does something | Restating **what** obvious code does (`i := i + 1; // add one to i`) |
| Document units, ranges, and scaling | Leaving outdated comments after a code change |
| Put a header comment on each POU | Comment banners that are longer than the code they describe |
| Mark known limitations and assumptions | Using comments as a substitute for clear names |
| Record the reason for a workaround | Commenting out large dead code blocks and leaving them in |

### Operators and Precedence

Operators evaluate in a defined order. The table lists IEC 61131-3 precedence from highest to lowest.

| Priority | Operator | Description |
| --- | --- | --- |
| 1 (highest) | `( )` | Parenthesized expression |
| 2 | `Function(args)` | Function call or FB invocation |
| 3 | `**` | Exponentiation |
| 4 | `-`, `NOT` | Unary negation, Boolean complement |
| 5 | `*`, `/`, `MOD` | Multiply, divide, modulo |
| 6 | `+`, `-` | Add, subtract |
| 7 | `<`, `>`, `<=`, `>=` | Relational comparison |
| 8 | `=`, `<>` | Equality, inequality |
| 9 | `AND`, `&` | Boolean AND |
| 10 | `XOR` | Boolean exclusive OR |
| 11 (lowest) | `OR` | Boolean OR |

Because `AND` has higher precedence than `OR`, the following two lines are different:

```iecst
A := X OR Y AND Z;        // evaluated as X OR (Y AND Z)
B := (X OR Y) AND Z;      // different result
```

Use parentheses whenever precedence is not obvious to a reader, even if the parentheses are technically redundant.

**Example: precedence in arithmetic**

$$2 + 3 \cdot 4 = 14 \quad \text{but} \quad (2 + 3) \cdot 4 = 20$$

```iecst
R1 := 2 + 3 * 4;          // 14
R2 := (2 + 3) * 4;        // 20
R3 := 2 ** 3 ** 2;        // associativity of ** is implementation-defined in some tools; use parentheses
```

Operators of equal priority evaluate left to right. `**` and unary operators may differ across implementations, so parenthesize explicitly.

#### Assignment versus Comparison

| Symbol | Meaning | Example |
| --- | --- | --- |
| `:=` | Assign the value of the right side to the left side | `Count := Count + 1;` |
| `=` | Compare for equality, returning BOOL | `IF Count = 10 THEN` |
| `<>` | Compare for inequality | `IF State <> 0 THEN` |
| `=>` | Output assignment in function block call parameters | `FB(Out => Result);` |

Writing `IF Count := 10 THEN` is a syntax error in ST, which prevents the accidental-assignment bug common in C-style languages.

### Statements

#### Assignment

```iecst
Speed := 1500;
Total := A + B * C;
Flag  := (Temp > 80.0) AND NOT Alarm;
Arr[3] := 7;
Rec.Name := 'Pump1';
```

The left side must be a variable, an array element, or a structure member. Both sides must have compatible types. Implicit widening conversions (for example `INT` to `DINT`) are allowed on many platforms, but narrowing conversions generally need an explicit conversion function such as `DINT_TO_INT`.

#### Function Block Invocation

```iecst
MyTimer(IN := StartCmd, PT := T#5s);       // call with input assignments
Done := MyTimer.Q;                          // read the output after the call
Elapsed := MyTimer.ET;
```

Outputs can also be captured inside the call with `=>`:

```iecst
MyTimer(IN := StartCmd, PT := T#5s, Q => Done, ET => Elapsed);
```

#### Function Calls

```iecst
Y := SQRT(X);
Z := MAX(IN1 := A, IN2 := B);        // named (formal) parameters
W := LIMIT(MN := 0, IN := X, MX := 100);
```

Calls can use **formal** parameters (`Name := Value`) or **positional** (non-formal) arguments. Do not mix the two styles in one call. Formal calls are preferred, because they remain readable and survive parameter reordering.

#### IF Selection

```iecst
IF Temp > HighLimit THEN
    Alarm := TRUE;
ELSIF Temp < LowLimit THEN
    Warning := TRUE;
ELSE
    Alarm := FALSE;
    Warning := FALSE;
END_IF
```

`ELSIF` is spelled without a second `E` after `S`. The keyword `ELSEIF` is not valid in the IEC standard.

#### CASE Selection

```iecst
CASE State OF
    0:      Output := 0;                    // idle
    1, 2:   Output := 50;                   // multiple values, one branch
    3..5:   Output := 100;                  // range of values
ELSE
    Output := 0;                            // default branch
END_CASE
```

The selector must be an integer or enumerated type. Case labels must be constants and must not overlap.

#### FOR Loop

```iecst
Sum := 0;
FOR i := 0 TO 9 BY 1 DO
    Sum := Sum + Data[i];
END_FOR
```

`BY` is optional and defaults to 1. The counter variable must be an integer type, and it should not be modified inside the loop. After the loop ends normally, the value of `i` is implementation-defined [Inference: some runtimes leave it at the final value plus one, and others leave it undefined].

#### WHILE and REPEAT Loops

```iecst
WHILE Level < Target DO
    Level := Level + Step;
END_WHILE

REPEAT
    Attempts := Attempts + 1;
UNTIL (Attempts >= 3) OR Ready
END_REPEAT
```

`WHILE` tests the condition before each pass, so the body may run zero times. `REPEAT` tests after each pass, so the body runs at least once. Loops execute within a single scan, so an unbounded loop can trigger a **watchdog fault**. Always guarantee termination within a bounded number of iterations.

#### EXIT, CONTINUE, and RETURN

| Statement | Effect |
| --- | --- |
| `EXIT` | Terminate the innermost loop immediately |
| `CONTINUE` | Skip to the next iteration of the innermost loop (not available on every platform) |
| `RETURN` | Leave the current POU immediately |

#### Empty Statement

A lone `;` is a valid empty statement. It is rarely intentional, and an accidental one can hide errors:

```iecst
IF Ready THEN;          // empty statement: the real body is missing
    Start := TRUE;      // this line always runs
END_IF
```

Here the semicolon after `THEN` turns the `IF` body into an empty statement on tolerant compilers, which changes the logic. Many compilers reject or warn about this pattern.

### Syntax Structure Summary

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img">
<title>Structured Text Statement Forms (svg_diagram)</title>
<rect x="0" y="0" width="720" height="330" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-family="Arial" font-size="16" font-weight="bold" fill="#111111">Structured Text Statement Forms (svg_diagram)</text>
<rect x="20" y="44" width="330" height="120" fill="#cde7ff" stroke="#333333" />
<text x="185" y="64" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold" fill="#111111">Selection</text>
<text x="34" y="86" font-family="Courier New" font-size="12" fill="#111111">IF cond THEN</text>
<text x="34" y="102" font-family="Courier New" font-size="12" fill="#111111"> stmts;</text>
<text x="34" y="118" font-family="Courier New" font-size="12" fill="#111111">ELSIF cond THEN stmts;</text>
<text x="34" y="134" font-family="Courier New" font-size="12" fill="#111111">ELSE stmts;</text>
<text x="34" y="150" font-family="Courier New" font-size="12" fill="#111111">END_IF</text>
<rect x="370" y="44" width="330" height="120" fill="#d9f2d0" stroke="#333333" />
<text x="535" y="64" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold" fill="#111111">Multi-branch</text>
<text x="384" y="86" font-family="Courier New" font-size="12" fill="#111111">CASE sel OF</text>
<text x="384" y="102" font-family="Courier New" font-size="12" fill="#111111"> 1: stmts;</text>
<text x="384" y="118" font-family="Courier New" font-size="12" fill="#111111"> 2, 3..5: stmts;</text>
<text x="384" y="134" font-family="Courier New" font-size="12" fill="#111111">ELSE stmts;</text>
<text x="384" y="150" font-family="Courier New" font-size="12" fill="#111111">END_CASE</text>
<rect x="20" y="180" width="330" height="130" fill="#ffe3b3" stroke="#333333" />
<text x="185" y="200" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold" fill="#111111">Counted loop</text>
<text x="34" y="224" font-family="Courier New" font-size="12" fill="#111111">FOR i := a TO b BY s DO</text>
<text x="34" y="240" font-family="Courier New" font-size="12" fill="#111111"> stmts;</text>
<text x="34" y="256" font-family="Courier New" font-size="12" fill="#111111">END_FOR</text>
<text x="34" y="284" font-family="Arial" font-size="11" fill="#111111">Body may run zero times if a &gt; b (s &gt; 0).</text>
<rect x="370" y="180" width="330" height="130" fill="#f2f2f2" stroke="#333333" />
<text x="535" y="200" text-anchor="middle" font-family="Arial" font-size="13" font-weight="bold" fill="#111111">Conditional loops</text>
<text x="384" y="224" font-family="Courier New" font-size="12" fill="#111111">WHILE cond DO stmts; END_WHILE</text>
<text x="384" y="244" font-family="Courier New" font-size="12" fill="#111111">REPEAT stmts; UNTIL cond</text>
<text x="384" y="260" font-family="Courier New" font-size="12" fill="#111111">END_REPEAT</text>
<text x="384" y="284" font-family="Arial" font-size="11" fill="#111111">WHILE tests first. REPEAT tests last.</text>
</svg>

### Declarations Syntax

Declarations appear in `VAR ... END_VAR` blocks. Each declaration has the form `Name : Type [:= InitialValue];`.

```iecst
VAR
    Counter    : INT := 0;
    Setpoint   : REAL := 75.5;
    Enabled    : BOOL := TRUE;
    Name       : STRING[20] := 'Pump1';
    Delay      : TIME := T#2s;
    Samples    : ARRAY[0..9] OF REAL;
    Matrix     : ARRAY[1..3, 1..3] OF INT;
    Flags      : ARRAY[0..7] OF BOOL := [TRUE, FALSE, TRUE, FALSE, FALSE, FALSE, FALSE, FALSE];
    A, B, C    : DINT;                        // several variables of one type
END_VAR
```

| Block | Scope and role |
| --- | --- |
| `VAR` | Local to the POU, persists between calls in programs and function blocks |
| `VAR_INPUT` | Input parameters, passed by value |
| `VAR_OUTPUT` | Output parameters |
| `VAR_IN_OUT` | Parameters passed by reference, read and written by the callee |
| `VAR_TEMP` | Temporary variables, reinitialized on each call |
| `VAR_GLOBAL` | Visible across POUs |
| `VAR CONSTANT` | Read-only values |
| `VAR RETAIN` | Values held through power cycles (platform-dependent behavior) |

In a `FUNCTION`, local `VAR` variables are normally re-initialized on every call, because functions have no memory between calls.

**User-defined types:**

```iecst
TYPE E_State :
(
    Idle := 0,
    Starting,
    Running,
    Stopping,
    Faulted
);
END_TYPE

TYPE ST_Motor :
STRUCT
    Speed   : REAL;
    Running : BOOL;
    Hours   : UDINT;
END_STRUCT
END_TYPE
```

### Formatting Conventions

Formatting is a team convention rather than a language rule. A consistent convention should be written down and enforced by review or a formatter.

#### Indentation and Layout

| Guideline | Recommendation |
| --- | --- |
| Indent width | 4 spaces per level (or 2). Use spaces rather than tabs for consistent rendering |
| Block bodies | Indent every statement inside `IF`, `CASE`, `FOR`, `WHILE`, `REPEAT` |
| One statement per line | Easier to read, debug, and diff |
| Line length | Keep lines under about 100 characters, and break long expressions at operators |
| Blank lines | Separate logical sections with one blank line |
| Alignment | Align `:=` in runs of related assignments, and align types in declarations |
| Keywords | Upper case, to distinguish them from identifiers |
| Closing keywords | Align `END_IF`, `END_FOR`, and so on with the opening keyword |

**Poorly formatted:**

```iecst
IF a>b THEN x:=1;y:=2; ELSIF a<b THEN x:=3; ELSE x:=0; END_IF
```

**Well formatted:**

```iecst
IF A > B THEN
    X := 1;
    Y := 2;
ELSIF A < B THEN
    X := 3;
ELSE
    X := 0;
END_IF
```

#### Spacing

| Element | Convention | Example |
| --- | --- | --- |
| Around `:=` and binary operators | One space each side | `Total := A + B;` |
| After commas | One space | `FUNC(A, B, C)` |
| Parentheses | No space just inside | `(A + B) * C` |
| Array brackets | No space inside | `Data[i + 1]` |
| Semicolons | No space before | `Done := TRUE;` |
| Function calls | No space before the parenthesis | `SQRT(X)` |

#### Long Expressions

Break the line before an operator and indent the continuation:

```iecst
IsSafeToStart := DoorClosed
             AND EStopHealthy
             AND NOT OverloadTripped
             AND (PressureOK OR BypassActive);
```

For long Boolean expressions, splitting into named intermediate variables makes each part testable and easier to read:

```iecst
GuardsOK    := DoorClosed AND EStopHealthy;
ProcessOK   := PressureOK OR BypassActive;
IsSafeToStart := GuardsOK AND ProcessOK AND NOT OverloadTripped;
```

### Naming Conventions

The standard does not mandate names. Common conventions:

| Item | Convention | Example |
| --- | --- | --- |
| Variables | PascalCase or camelCase, descriptive | `TankLevel`, `pumpSpeed` |
| Constants | UPPER_SNAKE_CASE | `MAX_SPEED`, `ARRAY_SIZE` |
| Function blocks | Prefix `FB_` | `FB_Motor` |
| Functions | Prefix `F_` or `FC_` | `F_ScaleLinear` |
| Programs | Prefix `PRG_` | `PRG_Main` |
| Structures | Prefix `ST_` | `ST_Recipe` |
| Enumerations | Prefix `E_` | `E_State` |
| Booleans | Question form or state | `IsRunning`, `HasFault`, `bEnable` |
| Data type prefixes (Hungarian style, optional) | `b`, `i`, `di`, `r`, `s`, `t` | `bStart`, `iCount`, `rLevel` |
| Inputs, outputs | Optional `i_`, `q_`, or `io_` prefixes | `i_Start`, `q_Run` |

Use descriptive names with units where relevant (`FlowRate_Lpm`, `Timeout_ms`). Avoid single-letter names except for loop counters, avoid abbreviations that are not project-standard, and avoid names that differ only by case, because the language is case-insensitive.

### Complete Annotated Example

**Example**

```iecst
(* =============================================================
   FB_TankLevel
   Description : Level controller with hysteresis and alarms.
   Inputs      : Level (percent), Enable
   Outputs     : FillValve, HighAlarm, LowAlarm
   Revision    : 1.0   2026-11-06   Initial version
   ============================================================= *)
FUNCTION_BLOCK FB_TankLevel
VAR_INPUT
    Level       : REAL;                 // measured level, 0.0 to 100.0 %
    Enable      : BOOL;                 // allow automatic filling
END_VAR
VAR_OUTPUT
    FillValve   : BOOL;                 // TRUE = open
    HighAlarm   : BOOL;
    LowAlarm    : BOOL;
END_VAR
VAR CONSTANT
    START_FILL  : REAL := 30.0;         // open valve below this level
    STOP_FILL   : REAL := 80.0;         // close valve above this level
    HIGH_LIMIT  : REAL := 95.0;
    LOW_LIMIT   : REAL := 10.0;
END_VAR

(* --- Fill control with hysteresis --- *)
IF NOT Enable THEN
    FillValve := FALSE;
ELSIF Level <= START_FILL THEN
    FillValve := TRUE;
ELSIF Level >= STOP_FILL THEN
    FillValve := FALSE;
END_IF
// Between START_FILL and STOP_FILL, FillValve keeps its previous value.

(* --- Alarms --- *)
HighAlarm := Level >= HIGH_LIMIT;
LowAlarm  := Level <= LOW_LIMIT;

END_FUNCTION_BLOCK
```

**Output**

| Level (%) | Enable | Previous FillValve | New FillValve |
| --- | --- | --- | --- |
| 25.0 | TRUE | FALSE | TRUE |
| 50.0 | TRUE | TRUE | TRUE (hysteresis holds) |
| 85.0 | TRUE | TRUE | FALSE |
| 50.0 | TRUE | FALSE | FALSE (hysteresis holds) |
| 25.0 | FALSE | TRUE | FALSE |

The valve state between the two thresholds depends on the previous value, which is retained because function block variables persist between calls.

### Vendor Dialect Notes

| Platform | Notable syntax differences (verify in the vendor manual) |
| --- | --- |
| CODESYS / Beckhoff TwinCAT 3 | Full IEC ST with object-oriented extensions (`METHOD`, `INTERFACE`, `PROPERTY`), `//` and `/* */` comments, pragmas in braces |
| Siemens TIA Portal SCL | Variables referenced from the tag table are written in double quotes (`"Motor_Run"`), local variables are prefixed with `#`, and `//` and `(* *)` comments are supported. Case-insensitive |
| Rockwell Studio 5000 ST | Uses `:=`, `//`, `(* *)`, `/* */`; adds vendor instructions such as `TONR` and `ABS` forms. Tags are accessed by name, and bit access uses `.n` |
| Omron Sysmac Studio | IEC-based ST with `//` comments and Omron-specific function blocks |
| Mitsubishi GX Works3 | IEC ST with vendor-specific instructions and labels |

Code that depends on a vendor feature (for example, `CONTINUE`, pointer syntax, or `S7_Optimized_Access` pragmas) is not portable. Confine such code to isolated wrapper blocks.

### Common Syntax Errors

| Error | Example | Cause and fix |
| --- | --- | --- |
| Missing semicolon | `X := 1` | Add `;` at the end of every statement |
| `=` used for assignment | `X = 5;` | Use `:=` |
| `:=` used in a condition | `IF X := 5 THEN` | Use `=` |
| Missing `THEN` or `DO` | `IF X > 5` | Add the required keyword |
| Missing `END_` keyword | `IF ... ELSE ...` without `END_IF` | Close every block |
| `ELSEIF` or `ELSE IF` misuse | `ELSEIF X > 5 THEN` | Use `ELSIF` (note that `ELSE IF` starts a nested `IF` and needs its own `END_IF`) |
| Semicolon after `THEN` | `IF X THEN;` | Remove it, because it creates an empty statement |
| Unclosed comment | `(* note` | Close with `*)` |
| Integer used as a real | `Y := 1 / 2;` with REAL `Y` | Integer division gives 0. Use `1.0 / 2.0` |
| Type mismatch | `INTVar := RealVar;` | Convert explicitly, for example `REAL_TO_INT(RealVar)` |
| Wrong string quotes | `S := "text";` for a `STRING` | Use single quotes. Double quotes denote `WSTRING` |
| Duplicate declaration | Two variables with names differing only by case | Rename |
| Keyword as identifier | `VAR Done, End : BOOL;` where a name collides with a keyword | Choose another name |
| Assigning to an input | Writing to a `VAR_INPUT` inside a function block | Use a local copy |
| Missing `OF` in `CASE` | `CASE X` | Write `CASE X OF` |

### Design Considerations and Best Practices

1. **Adopt and document a style guide.** Cover naming, indentation, comment style, and file header format. Apply it uniformly.
2. **Write one statement per line.** Smaller diffs and simpler debugging.
3. **Always use `END_` keywords and indentation consistently.** Mismatched blocks are a frequent cause of logic errors.
4. **Parenthesize mixed Boolean and arithmetic expressions.** This removes dependence on memorized precedence rules.
5. **Comment intent, not mechanics.** Place the comment above or beside the code it explains, and update comments with the code.
6. **Use named constants instead of magic numbers.** `MAX_SPEED` is clearer than `1750`.
7. **Prefer formal parameter names in calls.** They survive interface changes.
8. **Use `CASE` instead of long `ELSIF` chains** when branching on one integer or enumeration.
9. **Keep POUs short and single-purpose.** Long routines are hard to review. Split them into functions or function blocks.
10. **Bound all loops.** Guarantee termination and keep iteration counts compatible with the scan-time budget.
11. **Use enumerations for states.** `State = E_State.Running` documents itself, unlike `State = 2`.
12. **Initialize variables explicitly.** Do not rely on default initialization when behavior depends on the starting value.
13. **Avoid platform-specific syntax in shared code** unless it is isolated and documented.
14. **Use consistent case for keywords and identifiers** even though the language is case-insensitive.
15. **Keep ST out of safety functions unless the safety environment allows it.** Safety-rated logic follows the vendor's certified language subset and rules.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Compiler error pointing at the line after the real mistake | Missing semicolon or `END_` keyword earlier | Check the preceding statement |
| "Identifier not declared" | Typo, scope problem, or case-insensitive name clash | Check the declaration and spelling |
| `IF` body always executes | Stray semicolon after `THEN` | Remove the semicolon |
| Boolean logic evaluates unexpectedly | Operator precedence | Add parentheses |
| Integer division returns 0 | Both operands integer | Convert to `REAL` before dividing |
| Comment swallows following code | Unterminated `(*` | Add `*)`, or check for nested comment handling |
| Loop causes watchdog fault | Unbounded `WHILE` or loop index never reaching limit | Add an iteration limit and an `EXIT` |
| String contains literal `$` sequences | Escape characters not intended | Use `$$` for a dollar sign |
| Value differs between ST and ladder | Evaluation order or scan timing | Check where the variable is written in the scan |
| Code works on one platform, fails on another | Vendor extension or dialect difference | Consult the vendor manual and isolate the extension |

### Commissioning and Review Checklist

1. Compile with warnings enabled, and resolve every warning or document why it remains.
2. Confirm that each POU has a header comment with purpose, inputs, outputs, and revision.
3. Check that all variables have descriptions, units, and initial values where relevant.
4. Confirm that all blocks are closed and consistently indented.
5. Review every comparison for `=` versus `:=` correctness.
6. Verify precedence in all mixed Boolean and arithmetic expressions.
7. Verify that all loops are bounded and that worst-case scan time is acceptable.
8. Test every `CASE` and `IF` branch, including the `ELSE` branch.
9. Remove commented-out dead code and stale comments.
10. Verify that no vendor-specific syntax exists in code that is meant to be portable.

### Practice Exercise

**Problem:** The following code has several syntax and formatting problems. Identify them and rewrite the code so that it follows IEC 61131-3 syntax and good formatting practice.

```iecst
IF temp>100 THEN; alarm=TRUE
ELSEIF temp<10 THEN alarm:=FALSE; END_IF
FOR i:=1 TO 5 DO total:=total+Data[i] END_FOR
```

**Solution outline:**

1. `THEN;` creates an empty statement. Remove the semicolon.
2. `alarm=TRUE` uses a comparison operator for assignment and lacks a semicolon. Use `alarm := TRUE;`.
3. `ELSEIF` is invalid. Use `ELSIF`.
4. `total:=total+Data[i]` lacks a semicolon before `END_FOR`.
5. Operators lack spacing, and several statements share one line.
6. Add comments for units and intent.

**Corrected code**

```iecst
(* Temperature alarm and data summation *)
IF Temp > 100.0 THEN
    Alarm := TRUE;
ELSIF Temp < 10.0 THEN
    Alarm := FALSE;
END_IF

Total := 0;                          // clear before accumulating
FOR i := 1 TO 5 DO
    Total := Total + Data[i];
END_FOR
```

**Output**

If `Temp = 120.0`, `Alarm` becomes TRUE. If `Data[1..5] = 2, 4, 6, 8, 10`, then `Total = 30`.

Note that the original code did not initialize `Total`, so repeated scans would continue to add to the previous total. The corrected version clears it first. The original also leaves `Alarm` unchanged when the temperature is between 10 and 100, which provides hysteresis. Whether that is desired depends on the application, and it should be documented.

**Conclusion**

Structured Text syntax is compact but strict: semicolon-terminated statements, `:=` for assignment, `END_` keywords for every block, and a defined operator precedence. Comments in `(* *)` or `//` form document intent without affecting execution, and formatting conventions such as consistent indentation, spacing, naming prefixes, and one statement per line make code reviewable and maintainable. Since vendors add dialect-specific features and relax or tighten parts of the standard, programmers should write to the IEC core, isolate platform-specific constructs, and verify exact behavior in the controller's documentation.

**Related Topics**

- Variable declarations, data types, and scope
- Operators and expressions in Structured Text
- Control flow: IF, CASE, and loop statements
- Functions and function blocks
- User-defined types, structures, enumerations, and arrays
- String handling and escape sequences
- Time, date, and duration literals
- Coding standards and naming conventions (PLCopen guidelines)
- Static analysis and code review for PLC projects
- Scan time, watchdog, and bounded loops
- Vendor-specific ST dialects (CODESYS, TIA Portal SCL, Studio 5000)
- Calling ST from ladder diagram and function block diagram
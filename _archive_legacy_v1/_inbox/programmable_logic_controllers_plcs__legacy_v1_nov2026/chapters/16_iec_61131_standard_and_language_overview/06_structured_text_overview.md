## Structured Text Overview


### Purpose and Scope

**Structured Text (ST)** is the high-level, textual programming language defined in IEC 61131-3. Its syntax resembles Pascal: it uses assignment statements, conditional constructs, loops, function calls, and strongly typed variables. ST is well suited to tasks that are awkward in graphical languages, such as arithmetic-heavy algorithms, string handling, array processing, data structure manipulation, and complex decision logic.

ST is not limited to one kind of task. A single ST body can implement interlocks, state machines, PID calculations, communication parsing, recipe handling, or the action and transition logic of a Sequential Function Chart (SFC). Its main trade-off is that it offers less visual insight during online debugging than Ladder Diagram (LD), although most development environments provide variable monitoring and breakpoints for ST.

Typical uses include:

- Mathematical and scaling calculations
- Array, loop, and table-driven processing
- String and date/time manipulation
- State machines using `CASE`
- Reusable function and function block libraries
- Data handling for HMI, SCADA, MES, and database interfaces
- Complex conditional logic that would produce large ladder networks

### Position within IEC 61131-3

| Language | Type | Notes |
| --- | --- | --- |
| Ladder Diagram (LD) | Graphical | Relay-style logic |
| Function Block Diagram (FBD) | Graphical | Data-flow logic |
| **Structured Text (ST)** | Textual | Pascal-like high-level language |
| Instruction List (IL) | Textual | Assembly-like; deprecated in the third edition |
| Sequential Function Chart (SFC) | Graphical / textual | Sequencing element; actions and transitions may be written in ST |

ST can be used as the body of any **Program Organization Unit (POU)**: a Program, a Function, or a Function Block. Methods and actions in object-oriented extensions can also be written in ST. Exact dialect, available data types, and extensions vary by vendor.

### Program Structure

An ST POU consists of a **declaration section** followed by a **body**.

```iecst
PROGRAM Example
VAR_INPUT
    Enable : BOOL;
END_VAR
VAR_OUTPUT
    Running : BOOL;
END_VAR
VAR
    Counter : INT := 0;
END_VAR

// Body: executable statements
IF Enable THEN
    Counter := Counter + 1;
END_IF;
Running := Enable AND (Counter > 0);
END_PROGRAM
```

Key structural rules:

- Statements end with a semicolon (`;`).
- Keywords are not case sensitive in the standard (for example, `if`, `If`, and `IF` are equivalent). Many projects use uppercase keywords as a convention.
- Comments use `(* ... *)` in the standard. Most tools also accept `//` for single-line comments and `/* ... */` for block comments. Support for the latter two is common in the third edition and in commercial tools.
- Whitespace and line breaks are not significant except inside string literals.

### Lexical Elements

| Element | Examples | Notes |
| --- | --- | --- |
| Identifiers | `Motor_1`, `TankLevel` | Letters, digits, underscores; cannot start with a digit |
| Integer literals | `42`, `-7`, `16#FF`, `2#1010`, `8#17` | Based literals use `base#value` |
| Real literals | `3.14`, `1.0E-3` | Decimal point required |
| Boolean literals | `TRUE`, `FALSE` |  |
| Typed literals | `INT#5`, `REAL#2.5`, `BYTE#16#A5` | Explicit type prefix |
| String literals | `'Hello'` | Single quotes for STRING; double quotes for WSTRING |
| Time literals | `T#5s`, `T#1h30m`, `TIME#250ms` | Duration |
| Date literals | `D#2025-01-31` |  |
| Time of day | `TOD#14:30:00` |  |
| Date and time | `DT#2025-01-31-14:30:00` |  |

### Data Types and Declarations

#### Elementary Data Types

| Category | Types |
| --- | --- |
| Boolean | `BOOL` |
| Signed integers | `SINT`, `INT`, `DINT`, `LINT` |
| Unsigned integers | `USINT`, `UINT`, `UDINT`, `ULINT` |
| Floating point | `REAL`, `LREAL` |
| Bit strings | `BYTE`, `WORD`, `DWORD`, `LWORD` |
| Time | `TIME`, `DATE`, `TIME_OF_DAY` (`TOD`), `DATE_AND_TIME` (`DT`) |
| Character | `STRING`, `WSTRING`, `CHAR`, `WCHAR` |

Availability of 64-bit types, `CHAR`, and `WCHAR` varies by platform and edition.

#### Derived Data Types

```iecst
TYPE
    TankState : (Idle, Filling, Heating, Draining);   // Enumeration

    Level_t : INT (0..1000);                          // Subrange

    Recipe_t : STRUCT                                 // Structure
        Name      : STRING[20];
        Setpoint  : REAL;
        HoldTime  : TIME;
    END_STRUCT;

    Samples_t : ARRAY[1..10] OF REAL;                 // Array
END_TYPE
```

#### Variable Declaration Sections

| Section | Purpose |
| --- | --- |
| `VAR_INPUT` | Values passed into the POU |
| `VAR_OUTPUT` | Values returned by the POU |
| `VAR_IN_OUT` | Values passed by reference (read and write) |
| `VAR` | Local variables (retained across scans in Programs and Function Blocks) |
| `VAR_TEMP` | Temporary variables, reinitialized on each call |
| `VAR_GLOBAL` | Variables visible across the configuration, resource, or program scope |
| `VAR_EXTERNAL` | Reference to a global variable |
| `VAR CONSTANT` | Read-only values |
| `VAR RETAIN` / `VAR NON_RETAIN` | Retention behavior across power cycles |

Qualifiers such as `RETAIN` and `PERSISTENT` have vendor-specific behavior, so consult platform documentation.

### Operators and Expressions

Operators are evaluated in a defined precedence order. Parentheses override precedence.

| Precedence (high to low) | Operator | Description |
| --- | --- | --- |
| 1 | `( )` | Parenthesized expression |
| 2 | `Function(args)` | Function call |
| 3 | `**` | Exponentiation |
| 4 | `-`, `NOT` | Unary negation, Boolean complement |
| 5 | `*`, `/`, `MOD` | Multiply, divide, modulo |
| 6 | `+`, `-` | Add, subtract |
| 7 | `<`, `>`, `<=`, `>=` | Relational comparison |
| 8 | `=`, `<>` | Equality, inequality |
| 9 | `AND`, `&` | Boolean AND |
| 10 | `XOR` | Boolean exclusive OR |
| 11 | `OR` | Boolean OR |

**Key point**: operators of equal precedence are evaluated left to right. Because `AND` binds tighter than `OR`, an expression like `A OR B AND C` is evaluated as `A OR (B AND C)`. Use parentheses to make the intent explicit.

The assignment operator is `:=`. Equality comparison uses a single `=`. Confusing the two is a frequent beginner error.

```iecst
Result := (A + B) * C;              // arithmetic
Alarm  := (Temp > 90.0) OR Fault;   // Boolean expression
Idx    := Idx MOD 10;               // modulo
Power  := Base ** 2;                // exponentiation
```

### Statements

#### Assignment

```iecst
Motor_Run := Start_PB AND NOT Stop_PB;
Total     := Total + Increment;
```

The left side is a variable and the right side is an expression of a compatible type. Mixed-type expressions generally require explicit conversion.

#### IF Statement

```iecst
IF Temperature > 100.0 THEN
    Heater := FALSE;
    Alarm  := TRUE;
ELSIF Temperature < 80.0 THEN
    Heater := TRUE;
ELSE
    Alarm := FALSE;
END_IF;
```

Branches are tested in order, and only the first TRUE branch executes.

#### CASE Statement

```iecst
CASE State OF
    0:        // Idle
        Valve := FALSE;
    1, 2:     // Multiple values share a branch
        Valve := TRUE;
    10..19:   // Range of values
        Pump := TRUE;
ELSE
    Fault := TRUE;
END_CASE;
```

`CASE` selects a branch by an integer or enumerated selector. It is the most common construct for state machines.

#### FOR Loop

```iecst
Sum := 0;
FOR i := 1 TO 10 BY 1 DO
    Sum := Sum + Samples[i];
END_FOR;
```

`BY` is optional and defaults to 1. The loop variable should not be modified inside the loop body.

#### WHILE and REPEAT Loops

```iecst
WHILE Remaining > 0 DO
    Remaining := Remaining - 1;
END_WHILE;

REPEAT
    Attempts := Attempts + 1;
UNTIL Success OR (Attempts >= 3)
END_REPEAT;
```

`WHILE` tests its condition before each iteration. `REPEAT` tests after, so its body runs at least once.

#### EXIT, CONTINUE, and RETURN

| Statement | Effect |
| --- | --- |
| `EXIT` | Leaves the innermost loop |
| `CONTINUE` | Skips to the next iteration of the innermost loop (third edition) |
| `RETURN` | Exits the current POU immediately |

**Warning on loops**: PLC scan cycles are time-bounded. A loop with an unbounded or very long iteration count can extend scan time beyond the watchdog limit and cause a CPU fault. Always bound loop iterations and avoid loops that wait on a physical input to change, because inputs are normally updated only between scans.

### Calling Functions and Function Blocks

#### Functions

Functions have no persistent internal state and return a value. They can be called with formal (named) or informal (positional) parameters.

```iecst
Scaled := Scale(Raw := RawValue, InMin := 0.0, InMax := 27648.0,
                OutMin := 0.0, OutMax := 100.0);   // formal call

Larger := MAX(A, B);                               // standard function, informal call
```

#### Function Blocks

Function blocks keep internal state, so each use requires a declared **instance**.

```iecst
VAR
    StartDelay : TON;
    Edge       : R_TRIG;
END_VAR

Edge(CLK := Start_PB);
StartDelay(IN := Edge.Q, PT := T#3s);

IF StartDelay.Q THEN
    Motor_Run := TRUE;
END_IF;
```

Output values are read from the instance (`Instance.Output`). The `:=` operator assigns inputs, and the `=>` operator may be used in a call to capture an output (for example, `Timer(IN := X, PT := T#1s, Q => Done)`) where the platform supports it.

### Standard Functions and Function Blocks

| Category | Examples |
| --- | --- |
| Type conversion | `INT_TO_REAL`, `REAL_TO_INT`, `BOOL_TO_INT`, `TIME_TO_DINT` |
| Numeric | `ABS`, `SQRT`, `LN`, `LOG`, `EXP`, `SIN`, `COS`, `TAN`, `ATAN` |
| Arithmetic | `ADD`, `SUB`, `MUL`, `DIV`, `MOD`, `EXPT` |
| Selection | `SEL`, `MAX`, `MIN`, `LIMIT`, `MUX` |
| Comparison | `GT`, `GE`, `EQ`, `LE`, `LT`, `NE` |
| Bit string | `SHL`, `SHR`, `ROL`, `ROR`, `AND`, `OR`, `XOR`, `NOT` |
| String | `LEN`, `LEFT`, `RIGHT`, `MID`, `CONCAT`, `INSERT`, `DELETE`, `REPLACE`, `FIND` |
| Timers | `TON`, `TOF`, `TP` |
| Counters | `CTU`, `CTD`, `CTUD` |
| Edge detection | `R_TRIG`, `F_TRIG` |
| Bistable | `SR`, `RS` |

### Execution Model

An ST body executes sequentially, top to bottom, once per call of its POU. For a cyclic Program, this means once per task execution.

```mermaid
flowchart TD
    A["Task triggers (cyclic or event)"] --> B["Read inputs into image"]
    B --> C["Execute Program body: ST statements top to bottom"]
    C --> D["Called Functions and Function Block instances execute inline"]
    D --> E["Write output image to outputs"]
    E --> F["Wait for next task trigger"]
    F --> A
```

Important consequences:

1. **Order matters.** A later statement can overwrite the result of an earlier one. If two statements assign the same output, the last assignment executed wins.
2. **Variables retain values between scans.** Local variables in a Program or Function Block persist, so a flag set in one scan is still set in the next unless cleared.
3. **Function block instances must be called every scan** (unless intentionally gated), because timers, counters, and edge detectors update their internal state only when called.
4. **Input and output images** are normally frozen during the scan on most platforms, so a loop that polls an input will not see it change. Behavior may vary by vendor and by use of immediate I/O instructions.

### Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect x="0" y="0" width="640" height="380" fill="#ffffff" />
<text x="20" y="28" font-size="16" font-weight="bold" fill="#222">ST POU Anatomy (svg_diagram)</text>
<rect x="40" y="50" width="260" height="90" fill="#e8f0fe" stroke="#222" stroke-width="2" />
<text x="170" y="75" text-anchor="middle" font-weight="bold" fill="#222">Declaration Section</text>
<text x="170" y="97" text-anchor="middle" fill="#222">VAR_INPUT / VAR_OUTPUT</text>
<text x="170" y="115" text-anchor="middle" fill="#222">VAR / VAR_TEMP / VAR CONSTANT</text>
<rect x="40" y="170" width="260" height="170" fill="#fff4d6" stroke="#222" stroke-width="2" />
<text x="170" y="195" text-anchor="middle" font-weight="bold" fill="#222">Body Section</text>
<text x="170" y="220" text-anchor="middle" fill="#222">Assignments :=</text>
<text x="170" y="240" text-anchor="middle" fill="#222">IF / CASE selection</text>
<text x="170" y="260" text-anchor="middle" fill="#222">FOR / WHILE / REPEAT loops</text>
<text x="170" y="280" text-anchor="middle" fill="#222">Function calls</text>
<text x="170" y="300" text-anchor="middle" fill="#222">Function block instance calls</text>
<line x1="170" y1="140" x2="170" y2="170" stroke="#222" stroke-width="2" marker-end="url(#arrst)" />
<rect x="400" y="50" width="200" height="60" fill="#e6f4ea" stroke="#222" stroke-width="2" />
<text x="500" y="75" text-anchor="middle" fill="#222">Input Image</text>
<text x="500" y="95" text-anchor="middle" fill="#222">(sampled before body)</text>
<rect x="400" y="170" width="200" height="60" fill="#e6f4ea" stroke="#222" stroke-width="2" />
<text x="500" y="195" text-anchor="middle" fill="#222">Retained Local State</text>
<text x="500" y="215" text-anchor="middle" fill="#222">(VAR, FB instances)</text>
<rect x="400" y="290" width="200" height="60" fill="#e6f4ea" stroke="#222" stroke-width="2" />
<text x="500" y="315" text-anchor="middle" fill="#222">Output Image</text>
<text x="500" y="335" text-anchor="middle" fill="#222">(written after body)</text>
<line x1="400" y1="80" x2="300" y2="230" stroke="#222" stroke-width="2" marker-end="url(#arrst)" />
<line x1="400" y1="200" x2="300" y2="200" stroke="#222" stroke-width="2" marker-end="url(#arrst)" />
<line x1="300" y1="310" x2="400" y2="320" stroke="#222" stroke-width="2" marker-end="url(#arrst)" />
</svg>

### Worked Examples

**Example**

#### Example 1: Analog Scaling Function

Converts a raw analog input count to engineering units. The function guards against a zero input span.

```iecst
FUNCTION ScaleLinear : REAL
VAR_INPUT
    Raw    : REAL;
    InMin  : REAL;
    InMax  : REAL;
    OutMin : REAL;
    OutMax : REAL;
END_VAR
VAR
    Span : REAL;
END_VAR

Span := InMax - InMin;
IF Span = 0.0 THEN
    ScaleLinear := OutMin;          // avoid division by zero
ELSE
    ScaleLinear := OutMin + (Raw - InMin) * (OutMax - OutMin) / Span;
END_IF;
END_FUNCTION
```

The underlying equation is:

$$y = y_{min} + \frac{(x - x_{min})\,(y_{max} - y_{min})}{x_{max} - x_{min}}$$

**Output**

For `Raw := 13824.0`, `InMin := 0.0`, `InMax := 27648.0`, `OutMin := 0.0`, `OutMax := 100.0`:

$$y = 0 + \frac{13824 \cdot 100}{27648} = 50.0$$

#### Example 2: Motor Start/Stop with Delayed Start

```iecst
PROGRAM MotorControl
VAR_INPUT
    Start_PB : BOOL;
    Stop_PB  : BOOL;     // wired normally closed: TRUE means not pressed
    Overload : BOOL;     // wired normally closed: TRUE means healthy
END_VAR
VAR_OUTPUT
    Motor_Run : BOOL;
END_VAR
VAR
    Latched    : BOOL;
    StartDelay : TON;
END_VAR

Latched := (Start_PB OR Latched) AND Stop_PB AND Overload;

StartDelay(IN := Latched, PT := T#3s);
Motor_Run := StartDelay.Q;
END_PROGRAM
```

The seal-in expression mirrors a ladder start/stop rung. With normally closed stop and overload contacts, a broken wire de-energizes the motor, which is the conventional fail-safe wiring practice.

**Output**

| Condition | Latched | StartDelay.Q | Motor_Run |
| --- | --- | --- | --- |
| Idle | FALSE | FALSE | FALSE |
| Start pressed | TRUE | FALSE | FALSE |
| 3 s after start | TRUE | TRUE | TRUE |
| Stop pressed (contact opens) | FALSE | FALSE | FALSE |
| Overload trips | FALSE | FALSE | FALSE |

#### Example 3: CASE-Based State Machine with an Enumeration

```iecst
TYPE TankState : (Idle, Filling, Mixing, Draining); END_TYPE

PROGRAM TankSequence
VAR_INPUT
    StartPB   : BOOL;
    HighLevel : BOOL;
    LowLevel  : BOOL;
END_VAR
VAR_OUTPUT
    FillValve  : BOOL;
    Mixer      : BOOL;
    DrainValve : BOOL;
END_VAR
VAR
    State    : TankState := TankState.Idle;
    MixTimer : TON;
END_VAR

// Timer runs only while in the Mixing state
MixTimer(IN := (State = TankState.Mixing), PT := T#10s);

// Transition logic (one transition per scan)
CASE State OF
    TankState.Idle:     IF StartPB AND NOT HighLevel THEN State := TankState.Filling;  END_IF;
    TankState.Filling:  IF HighLevel                 THEN State := TankState.Mixing;   END_IF;
    TankState.Mixing:   IF MixTimer.Q                THEN State := TankState.Draining; END_IF;
    TankState.Draining: IF LowLevel                  THEN State := TankState.Idle;     END_IF;
END_CASE;

// Output logic derived from the state
FillValve  := (State = TankState.Filling);
Mixer      := (State = TankState.Mixing);
DrainValve := (State = TankState.Draining);
END_PROGRAM
```

Enumerated type qualification syntax (`TankState.Idle` versus bare `Idle`) differs between platforms. The third edition allows both forms in some tools.

#### Example 4: Array Processing (Moving Average)

```iecst
FUNCTION_BLOCK MovingAverage
VAR_INPUT
    NewSample : REAL;
    Execute   : BOOL;     // call with a rising edge to take a sample
END_VAR
VAR_OUTPUT
    Average : REAL;
END_VAR
VAR
    Buffer  : ARRAY[0..9] OF REAL;
    Index   : INT := 0;
    Count   : INT := 0;
    i       : INT;
    Sum     : REAL;
    Edge    : R_TRIG;
END_VAR

Edge(CLK := Execute);
IF Edge.Q THEN
    Buffer[Index] := NewSample;
    Index := (Index + 1) MOD 10;
    IF Count < 10 THEN
        Count := Count + 1;
    END_IF;
END_IF;

Sum := 0.0;
FOR i := 0 TO Count - 1 DO
    Sum := Sum + Buffer[i];
END_FOR;

IF Count > 0 THEN
    Average := Sum / INT_TO_REAL(Count);
END_IF;
END_FUNCTION_BLOCK
```

The loop is bounded by a constant maximum (10), so its execution time is predictable.

### Type Conversion and Safe Arithmetic

IEC 61131-3 is strongly typed. Implicit conversion is allowed only where it is lossless (widening conversions, with details varying by tool). Narrowing conversions require explicit functions.

```iecst
Ratio   := INT_TO_REAL(Count) / 10.0;     // explicit widening
Rounded := REAL_TO_INT(Value);            // explicit narrowing
```

Safe-arithmetic guidelines:

- **Check divisors** before division. Integer division by zero typically faults the CPU, and real division yields infinity or NaN depending on the platform.
- **Mind integer overflow.** Overflow behavior (wrap versus fault) is implementation dependent. For intermediate results, use a wider type such as `DINT` or `LREAL`.
- **Mind truncation.** Integer division truncates, so `7 / 2` yields `3`. `REAL_TO_INT` rounding behavior (round-to-nearest versus truncation) varies by implementation.
- **Avoid comparing `REAL` values for exact equality.** Use a tolerance:

$$|a - b| < \varepsilon$$

```iecst
IF ABS(A - B) < 0.001 THEN
    Equal := TRUE;
END_IF;
```

### Comparison with Other IEC 61131-3 Languages

| Aspect | ST | LD | FBD | SFC |
| --- | --- | --- | --- | --- |
| Representation | Text | Graphical rungs | Graphical blocks | Graphical steps/transitions |
| Math and algorithms | Excellent | Cumbersome | Good for blocks | Delegated to actions |
| Arrays and loops | Native | Limited or awkward | Limited | Delegated |
| Discrete interlocks | Adequate | Excellent | Good | Delegated |
| Online power-flow view | Variable values only | Native | Value display | Active step highlight |
| Version control and diff | Straightforward (plain text) | Harder | Harder | Harder |
| Learning curve for electricians | Steeper | Gentle | Moderate | Moderate |
| Code reuse and refactoring | Strong | Moderate | Moderate | Moderate |

### Coding Style and Best Practices

1. **Use explicit parentheses** in mixed Boolean and arithmetic expressions.
2. **Adopt a consistent naming convention** (for example, prefixes for inputs, outputs, and states) and meaningful names.
3. **Initialize variables** explicitly. Do not assume a default unless the platform documents it.
4. **Keep POUs small and single-purpose.** Extract repeated logic into Functions or Function Blocks.
5. **Prefer `CASE` over deep `IF/ELSIF` chains** for multi-state logic.
6. **Bound all loops** with constant or validated limits.
7. **Call stateful function blocks unconditionally** each scan, and gate their *inputs* rather than the call itself.
8. **Assign each output in only one place** to avoid last-writer-wins surprises.
9. **Use enumerations and constants** instead of magic numbers.
10. **Comment intent, not mechanics.** Explain why a condition exists, not that it is an `IF`.
11. **Validate inputs** such as array indices, divisors, and ranges before using them.
12. **Separate logic layers**: input conditioning, interlocks, sequencing, and output mapping.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using `=` for assignment or `:=` for comparison | Compile error or wrong logic | Remember `:=` assigns and `=` compares |
| Missing semicolon | Compile error | Terminate every statement with `;` |
| Unbounded or long loops | Watchdog fault, scan overrun | Use bounded `FOR` loops; spread work across scans |
| Polling an input inside a loop | Infinite loop (input image frozen) | Use state machines and let scans advance state |
| Calling a timer conditionally | Timer never updates or resets correctly | Call every scan, drive `IN` conditionally |
| Array index out of range | CPU fault or memory corruption (platform dependent) | Validate indices before access |
| Dividing by zero | CPU fault or NaN/infinity | Guard divisors |
| Mixed-type arithmetic without conversion | Compile error or silent precision loss | Convert explicitly |
| Multiple writers to one output | Unpredictable output state | Centralize output assignment |
| Comparing floating-point values with `=` | Missed matches due to rounding | Use tolerance comparisons |
| Relying on uninitialized variables | Inconsistent start-up behavior | Initialize explicitly |
| Overly long single POUs | Hard to test and maintain | Decompose into smaller units |

### Vendor Implementation Notes

Behavior may vary by vendor, firmware, and version. Verify against current documentation.

| Platform | Notes |
| --- | --- |
| CODESYS and derivatives (for example, TwinCAT 3) | Broad IEC 61131-3 ST support, including object-oriented extensions (methods, interfaces, properties), pointers, and `//` and `/* */` comments. |
| Rockwell Studio 5000 Logix Designer | Supports ST with its own dialect conventions. Some standard constructs, naming, and data types (for example, `DINT` as the typical native integer) differ from the standard. |
| Siemens TIA Portal | ST is implemented as SCL (Structured Control Language), which closely follows IEC 61131-3 ST with Siemens-specific extensions. |
| Mitsubishi GX Works3 | Provides ST editing with IEC-style syntax and vendor-specific libraries. |
| Omron Sysmac Studio | Supports ST with IEC-based syntax and vendor-specific instructions. |

[Unverified] Support for features such as `CONTINUE`, `=>` output capture in calls, enumerated type qualification, 64-bit types, pointers, and object-oriented constructs differs across products and versions.

### Key Points

- ST is the **textual, Pascal-like** language of IEC 61131-3, used for algorithms, data handling, and complex logic.
- A POU consists of a **declaration section** and a **body** of semicolon-terminated statements.
- The assignment operator is `:=`, and comparison uses `=` and `<>`.
- Core constructs: **IF/ELSIF/ELSE, CASE, FOR, WHILE, REPEAT, EXIT, CONTINUE, RETURN**.
- **Functions** are stateless. **Function blocks** need declared instances and retain internal state.
- The body executes **top to bottom each scan**, and the last assignment to a variable wins.
- **Strong typing** requires explicit conversion for narrowing and cross-type operations.
- Loops must be **bounded**, because scan time is limited by the watchdog.
- Input and output images are typically **frozen during a scan**, so polling loops do not work.
- Dialects differ across vendors (for example, SCL on Siemens), so verify syntax and features on the target platform.

### Conclusion

Structured Text provides PLC programmers with a compact, expressive, and version-control-friendly language for algorithmic and data-oriented control tasks. Its readable high-level syntax, strong typing, and support for functions and function blocks make it well suited to reusable libraries and complex logic, while good practice around bounded loops, explicit conversions, centralized output assignment, and consistent function block calls keeps programs predictable within the cyclic scan model. Combined with graphical languages such as Ladder Diagram and Sequential Function Chart, ST is a core part of a mixed-language PLC architecture.

### Related Topics

**Related Topics**

- Data types, literals, and type conversion rules in IEC 61131-3
- Function and Function Block design, including parameter passing
- Standard function blocks: timers, counters, and edge detectors
- State machine design patterns in ST (enumerated and table-driven)
- Arrays, structures, and user-defined data types
- String handling and formatted output in ST
- Pointers, references, and memory access (vendor-specific)
- Object-oriented extensions: methods, interfaces, and inheritance
- Calling ST from SFC actions and transitions
- Task configuration, scan time, and watchdog behavior
- Testing, simulation, and unit testing of ST code
- Vendor dialects: SCL (Siemens) and Logix ST (Rockwell)

**Next Steps**

- Rewrite a simple ladder start/stop rung as an ST seal-in expression and compare the behavior online.
- Implement the analog scaling function and test boundary values (zero, full scale, out of range).
- Convert a multi-step process into a CASE-based state machine and add fault and timeout states.
- Build a small function block library (scaling, debouncing, moving average) and reuse it across programs.
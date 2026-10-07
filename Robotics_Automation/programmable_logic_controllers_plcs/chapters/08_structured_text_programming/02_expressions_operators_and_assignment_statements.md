## Expressions, operators, and assignment statements


### Overview

In Structured Text (ST), the textual language defined by IEC 61131-3, nearly all computation is written as **expressions** combined with **assignment statements**. An expression is a construct that evaluates to a value: a literal, a variable reference, a function call, or operands combined with operators. An assignment statement stores the value of an expression into a variable using the `:=` operator.

Understanding the precise rules for operator precedence, operand types, evaluation order, and assignment semantics is essential for writing correct and portable PLC code. Many field bugs (integer truncation, overflow, unexpected precedence, comparing floats for equality, unintended bit operations) originate in expression handling rather than in control-flow structure.

**Key Points**

- Every expression has a data type determined by its operands and operators.
- ST is strongly typed. Operands of a binary operator generally must have compatible types, and conversions are often explicit.
- Assignment uses `:=`; equality comparison uses `=`. Confusing them is a classic error.
- Behavior on overflow, division by zero, and implicit conversions can vary by vendor and CPU. Verify against the target platform's documentation.

### Expressions

#### Anatomy of an Expression

An expression is built from **operands** and **operators**.

| Operand Type | Examples |
| --- | --- |
| Literal | `42`, `3.14`, `TRUE`, `T#5s`, `'text'`, `16#FF` |
| Variable | `Speed`, `Motor.Running`, `Table[3]`, `Data[i, j]` |
| Function call | `SQRT(X)`, `MAX(A, B)`, `ScaleLinear(Raw := R)` |
| FB output access | `Timer1.Q`, `Counter.CV` |
| Parenthesized expression | `(A + B)` |
| Enumeration value | `E_State.Running` |

**Examples of expressions**

```iecst
5                              // literal
Speed                          // variable
Speed * 2.0                    // arithmetic expression
(Level > 50.0) AND NOT Bypass  // Boolean expression
SQRT(A*A + B*B)                // expression containing a function call
Tmr.Q OR ManualStart           // FB output combined with a variable
```

#### Expression Type Rules

The result type is determined by the operator and its operand types:

| Operator Class | Operand Types | Result Type |
| --- | --- | --- |
| Arithmetic (`+ - * / MOD **`) | Numeric (`INT`, `DINT`, `REAL`, etc.) | Same numeric type (typically) |
| Relational (`< > <= >= = <>`) | Numeric, time, string, and others (comparable) | `BOOL` |
| Logical/bitwise (`AND OR XOR NOT`) | `BOOL` or bit-string | Same as operands |
| Concatenation and string functions | `STRING` | `STRING` |

In strict IEC implementations, both operands of a binary arithmetic operator should be of the same type (or of types the implementation implicitly widens). Mixed-type expressions such as `INT + REAL` may be a compile-time error or may implicitly convert, depending on the platform. [Unverified: implicit conversion rules differ between vendors and versions.]

```iecst
VAR
    iCount : INT := 5;
    rGain  : REAL := 2.5;
    rOut   : REAL;
END_VAR

// Portable style: explicit conversion
rOut := INT_TO_REAL(iCount) * rGain;
```

### Operator Reference

#### Complete Operator Precedence Table (Highest to Lowest)

| Level | Operator(s) | Description | Associativity |
| --- | --- | --- | --- |
| 1 | `( expression )` | Parenthesization | n/a |
| 2 | `identifier(args)` | Function evaluation | n/a |
| 3 | `**` | Exponentiation | Left to right |
| 4 | `-` (unary), `+` (unary), `NOT` | Negation, identity, complement | Right to left |
| 5 | `*`, `/`, `MOD` | Multiplication, division, modulo | Left to right |
| 6 | `+`, `-` | Addition, subtraction | Left to right |
| 7 | `<`, `>`, `<=`, `>=` | Relational | Left to right |
| 8 | `=`, `<>` | Equality, inequality | Left to right |
| 9 | `AND`, `&` | Logical/bitwise AND | Left to right |
| 10 | `XOR` | Exclusive OR | Left to right |
| 11 | `OR` | Logical/bitwise OR | Left to right |

Operators with the same priority are evaluated left to right.

```mermaid
flowchart TD
    A[Expression to Evaluate] --> B[1. Parentheses]
    B --> C[2. Function Calls]
    C --> D[3. Exponentiation **]
    D --> E[4. Unary minus, unary plus, NOT]
    E --> F[5. Multiply, Divide, MOD]
    F --> G[6. Add, Subtract]
    G --> H[7. Relational: less, greater]
    H --> I[8. Equality: equal, not equal]
    I --> J[9. AND]
    J --> K[10. XOR]
    K --> L[11. OR]
    L --> M[Result]
```

### Arithmetic Operators

| Operator | Operation | Example | Result |
| --- | --- | --- | --- |
| `+` | Addition | `7 + 3` | `10` |
| `-` | Subtraction | `7 - 3` | `4` |
| `*` | Multiplication | `7 * 3` | `21` |
| `/` | Division | `7.0 / 2.0` | `3.5` |
| `MOD` | Modulo (remainder) | `7 MOD 3` | `1` |
| `**` | Exponentiation | `2.0 ** 3.0` | `8.0` |
| `-` (unary) | Negation | `-X` | Negated `X` |

#### Integer vs. Real Division

For integer operands, `/` performs integer division, which truncates the fractional part (toward zero on IEC-compliant implementations).

```iecst
VAR
    a : INT := 7;
    b : INT := 2;
    q : INT;
    r : REAL;
END_VAR

q := a / b;                                  // 3  (fraction discarded)
r := INT_TO_REAL(a) / INT_TO_REAL(b);        // 3.5
q := -7 / 2;                                 // -3 (truncation toward zero)
```

#### MOD

$$a \bmod b = a - b \cdot \text{TRUNC}\left(\frac{a}{b}\right)$$

```iecst
R := 17 MOD 5;    // 2
R := 20 MOD 5;    // 0
R := -7 MOD 3;    // -1 with truncated division (sign behavior of negative operands is implementation-dependent)
```

`MOD` with a zero divisor yields `0` per the IEC standard, whereas integer `/` by zero may cause a runtime error. [Unverified: divide-by-zero response differs among controllers; some fault the CPU, others set a status flag.]

#### Exponentiation

The `**` operator takes a `REAL` (or `LREAL`) base and a numeric exponent.

```iecst
Area   := 3.14159 * Radius ** 2;       // Radius squared
Volume := (4.0 / 3.0) * 3.14159 * Radius ** 3.0;
```

Mathematically:

$$V = \frac{4}{3}\pi r^3$$

Rockwell and some other platforms provide the same operation through different mechanisms (for example `XPY`); check platform documentation.

#### Overflow and Range

Integer arithmetic wraps or saturates depending on the platform, and some controllers raise an arithmetic fault. For a signed $n$-bit integer, the representable range is:

$$-2^{n-1} \le x \le 2^{n-1} - 1$$

```iecst
VAR
    i : INT := 32767;
END_VAR

i := i + 1;    // result is platform-dependent (wrap to -32768 is common; fault or saturation possible)
```

To avoid surprises, use a wider type (`DINT`) for intermediate computations.

```iecst
VAR
    a, b   : INT;
    wide   : DINT;
END_VAR

wide := INT_TO_DINT(a) * INT_TO_DINT(b);   // no 16-bit overflow
```

### Relational (Comparison) Operators

| Operator | Meaning | Example |
| --- | --- | --- |
| `=` | Equal | `A = B` |
| `<>` | Not equal | `A <> B` |
| `<` | Less than | `A < B` |
| `>` | Greater than | `A > B` |
| `<=` | Less than or equal | `A <= B` |
| `>=` | Greater than or equal | `A >= B` |

Relational expressions produce a `BOOL` and are frequently used as conditions.

```iecst
HighTemp   := Temperature > 85.0;
InBand     := (Level >= 40.0) AND (Level <= 80.0);
TimeUp     := Tmr.ET >= T#10s;
SameString := Name = 'PUMP01';
```

#### Comparing Floating-Point Values

Due to IEEE 754 rounding, testing `REAL` values for exact equality is unreliable.

```iecst
// Unreliable
IF Measured = Target THEN ... END_IF;

// Preferred: tolerance-based comparison
IF ABS(Measured - Target) < 0.001 THEN ... END_IF;
```

Written in mathematical form, the test is:

$$|x - y| < \varepsilon$$

Choose $\varepsilon$ based on sensor resolution and process tolerance.

#### Chained Comparisons

Chained comparisons as in mathematics are not valid in ST:

```iecst
// Invalid or incorrect
IF 10 < X < 20 THEN ... END_IF;

// Correct
IF (X > 10) AND (X < 20) THEN ... END_IF;
```

Also use parentheses around comparisons combined with logical operators. Because relational operators bind tighter than `AND`/`OR`, they are usually safe, but explicit parentheses improve readability and avoid dependence on the reader's memory of the precedence table.

### Logical and Bitwise Operators

| Operator | Boolean Meaning | Bitwise Meaning (on `BYTE`, `WORD`, `DWORD`, `LWORD`) |
| --- | --- | --- |
| `AND` (or `&`) | Logical AND | Bitwise AND |
| `OR` | Logical OR | Bitwise OR |
| `XOR` | Exclusive OR | Bitwise XOR |
| `NOT` | Logical NOT | Bitwise complement |

**Truth table**

| A | B | A AND B | A OR B | A XOR B | NOT A |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 | 1 |
| 0 | 1 | 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 1 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 |

#### Boolean Examples

```iecst
MotorRun := (StartCmd OR SealIn) AND NOT StopCmd AND OverloadOK;
Toggle   := ButtonA XOR ButtonB;
```

#### Bitwise Examples

```iecst
VAR
    status : WORD := 16#00A5;
    mask   : WORD := 16#00F0;
    result : WORD;
END_VAR

result := status AND mask;       // 16#00A0  (keep upper nibble of low byte)
result := status OR 16#0100;     // set bit 8
result := status AND NOT 16#0001;// clear bit 0
result := status XOR 16#FFFF;    // flip all bits
```

Bit-level worked calculation for `16#A5 AND 16#F0`:

$$1010\,0101_2 \;\text{AND}\; 1111\,0000_2 = 1010\,0000_2 = \text{16\#A0}$$

#### Testing and Setting Individual Bits

Many platforms allow bit access with a partial-access syntax such as `Word.3`, which is part of the standard (`%IW0.5` style bit selectors are also common). Portable alternatives use masks:

```iecst
// Test bit 3 (mask 16#0008)
Bit3Set := (status AND 16#0008) <> 0;

// Set bit 3
status := status OR 16#0008;

// Clear bit 3
status := status AND NOT 16#0008;
```

Note that `16#0008` is untyped in this context; some compilers require a typed literal, such as `WORD#16#0008`, for the bitwise operation to type-check.

#### Shift and Rotate

Shifts and rotates are standard functions rather than symbolic operators:

```iecst
result := SHL(IN := status, N := 2);   // shift left 2 bits (fills with zeros)
result := SHR(IN := status, N := 2);   // shift right 2 bits
result := ROL(IN := status, N := 1);   // rotate left by 1
result := ROR(IN := status, N := 1);   // rotate right by 1
```

Shift left by $n$ bits multiplies an unsigned value by $2^n$ (ignoring overflow):

$$\text{SHL}(x, n) = x \cdot 2^n \pmod{2^{w}}$$

where $w$ is the word width.

#### Short-Circuit Evaluation

The IEC 61131-3 standard does not require short-circuit evaluation for `AND` and `OR`, and some compilers evaluate all operands. Do not rely on the left operand to protect the right operand.

```iecst
// Potentially unsafe if evaluated eagerly (Index may be out of range)
IF (Index <= 9) AND (Table[Index] > 0) THEN ... END_IF;

// Safe
IF Index <= 9 THEN
    IF Table[Index] > 0 THEN ... END_IF;
END_IF;
```

Some platforms offer `AND_THEN` and `OR_ELSE` operators (Edition 3 or vendor extensions) that guarantee short-circuit behavior. [Unverified: availability varies.]

### Assignment Statements

#### Basic Syntax

```iecst
target := expression;
```

The right side is evaluated first, and the resulting value is stored in the target. The statement ends with a semicolon.

```iecst
Speed      := 1450.0;
Total      := A + B + C;
Running    := StartCmd AND NOT StopCmd;
Motor.Speed := Setpoint * 0.9;
Table[i]   := Table[i] + 1;
Name       := 'Pump_01';
```

#### Valid Assignment Targets

| Target | Allowed? | Notes |
| --- | --- | --- |
| Local variable (`VAR`) | Yes |  |
| Output variable (`VAR_OUTPUT`) | Yes |  |
| In/out variable (`VAR_IN_OUT`) | Yes | Writes to the referenced variable |
| Global variable (`VAR_GLOBAL`) | Yes |  |
| Array element, structure member | Yes |  |
| Function name (inside its function) | Yes | Sets the return value |
| Input variable (`VAR_INPUT`) in a function or FB body | No | Read-only within the POU |
| Constant (`VAR CONSTANT`) | No | Compile-time error |
| Literal or expression | No | Not an lvalue |

#### Type Compatibility in Assignment

The types of target and expression must match, or the expression must be converted.

```iecst
VAR
    iVal : INT;
    rVal : REAL := 3.7;
    dVal : DINT;
END_VAR

iVal := REAL_TO_INT(rVal);     // rounds to nearest: 4
iVal := TRUNC(rVal);           // truncates: 3 (function name and return type vary by platform)
dVal := INT_TO_DINT(iVal);     // widening
iVal := DINT_TO_INT(dVal);     // narrowing: verify range first
```

Narrowing conversion can lose data. Guard it:

```iecst
IF (dVal >= -32768) AND (dVal <= 32767) THEN
    iVal := DINT_TO_INT(dVal);
ELSE
    Fault := TRUE;
END_IF;
```

Rounding for `REAL_TO_INT`: IEC 61131-3 specifies rounding to nearest, with ties handled according to the implementation (commonly round half away from zero or banker's rounding). [Unverified: verify the tie-breaking rule on the target platform.]

#### Assignment Is Immediate and Sequential

Within one scan, assignments execute in program order, and each later statement sees earlier results.

```iecst
A := 10;
B := A * 2;     // B = 20
A := B + 5;     // A = 25
C := A + B;     // C = 45
```

Consequently, order matters. Reading a variable before it is assigned in the current scan yields the value from the previous scan (for retained/local persistent variables).

```iecst
// Swap requires a temporary
Temp := A;
A    := B;
B    := Temp;
```

Writing `A := B; B := A;` does not swap the variables; both end up holding the original value of `B`.

#### Self-Referencing Assignments

The right side may reference the target. It is evaluated using the current value before the assignment occurs.

```iecst
Counter := Counter + 1;
Filtered := Filtered + 0.1 * (Raw - Filtered);
Flags := Flags OR 16#0004;
```

The second statement implements a first-order exponential filter:

$$y_k = y_{k-1} + \alpha (x_k - y_{k-1}), \quad \alpha = 0.1$$

#### Assigning Structures, Arrays, and Strings

```iecst
VAR
    MotorA, MotorB : ST_Motor;
    BufA, BufB     : ARRAY[0..9] OF REAL;
    Msg1, Msg2     : STRING[20];
END_VAR

MotorB := MotorA;     // copy the whole structure (same type required)
BufB   := BufA;       // copy the whole array (same type and bounds required)
Msg2   := Msg1;       // copy the string (truncated if the target is shorter)
```

Whole-aggregate assignment copies all members. The types must be identical. Copying large aggregates every scan consumes scan time proportional to size.

**Structure and array initialization by literal**

```iecst
MotorA := (Start := FALSE, Running := FALSE, Speed := 0.0, Hours := 0);
Weights := [1.0, 2.0, 3.0, 4.0];    // array literal (Edition 3 / vendor support varies)
```

#### Assignment in Function Block Calls

Function block calls use `:=` to bind inputs and `=>` to capture outputs.

```iecst
Timer1(IN := StartCmd, PT := T#5s, Q => TimerDone, ET => Elapsed);
```

Output binding with `=>` happens at the call, which is separate from ordinary assignment statements. Inputs assigned with `:=` are copied into the block's input variables when the block is called.

#### Assignment to Function Return Value

```iecst
FUNCTION Average3 : REAL
VAR_INPUT
    A, B, C : REAL;
END_VAR

Average3 := (A + B + C) / 3.0;

END_FUNCTION
```

The function name is the target, and the last value assigned to it is returned.

### Assignment Versus Comparison

| Symbol | Meaning | Context |
| --- | --- | --- |
| `:=` | Assignment | Statement |
| `=` | Equality test | Expression |
| `=>` | Output binding | FB/function call parameter list |
| `<>` | Inequality test | Expression |

```iecst
IF Count = 10 THEN       // comparison
    Count := 0;          // assignment
END_IF;
```

Writing `IF Count := 10 THEN` is a syntax error in ST (assignments are statements, not expressions). Unlike C, ST has no assignment-as-expression, so accidental assignment inside a condition cannot compile.

### Function Calls in Expressions

Functions return a value and can appear anywhere an operand is allowed.

```iecst
Distance := SQRT(X*X + Y*Y);
Peak     := MAX(MAX(A, B), C);
Limited  := LIMIT(MN := 0.0, IN := Value, MX := 100.0);
Sel      := SEL(G := UseAlt, IN0 := Primary, IN1 := Backup);
Chosen   := MUX(K := Index, IN0 := V0, IN1 := V1, IN2 := V2);
```

#### Standard Numeric and Selection Functions

| Function | Purpose | Example |
| --- | --- | --- |
| `ABS(x)` | Absolute value | `ABS(-3.5)` gives `3.5` |
| `SQRT(x)` | Square root | `SQRT(16.0)` gives `4.0` |
| `LN(x)`, `LOG(x)`, `EXP(x)` | Natural log, base-10 log, exponential | `EXP(1.0)` |
| `SIN`, `COS`, `TAN`, `ASIN`, `ACOS`, `ATAN` | Trigonometric (radians) | `SIN(0.5)` |
| `MIN(a, b)`, `MAX(a, b)` | Minimum, maximum | `MAX(3, 9)` gives `9` |
| `LIMIT(MN, IN, MX)` | Clamp | `LIMIT(0, 120, 100)` gives `100` |
| `SEL(G, IN0, IN1)` | Select by Boolean | `SEL(TRUE, 1, 2)` gives `2` |
| `MUX(K, IN0, ...)` | Select by index |  |
| `TRUNC(x)` | Truncate real to integer |  |

Angles are in radians, so convert degrees:

$$\text{rad} = \text{deg} \cdot \frac{\pi}{180}$$

```iecst
Rad := Degrees * 3.14159265 / 180.0;
```

### Type Conversion Inside Expressions

Explicit conversion functions follow the pattern `<SOURCE>_TO_<TARGET>`.

```iecst
rResult := INT_TO_REAL(iA) / INT_TO_REAL(iB);
sText   := REAL_TO_STRING(rValue);
tDelay  := DINT_TO_TIME(dMs);            // vendor-specific units (often milliseconds)
wBits   := BYTE_TO_WORD(bLow);
bFlag   := INT_TO_BOOL(iValue);          // nonzero to TRUE (behavior can vary)
```

**Key Points**

- Put conversions on operands before the operation when precision matters. `INT_TO_REAL(a / b)` performs integer division before converting, which is usually not what is wanted.
- Conversions between signed and unsigned types, or between `REAL` and integers, can silently change values on out-of-range inputs.
- `TIME` conversions depend on the platform's internal representation. [Unverified.]

```iecst
// Common mistake: integer division happens first
rWrong := INT_TO_REAL(iSum / iCount);          // fraction already lost

// Correct
rRight := INT_TO_REAL(iSum) / INT_TO_REAL(iCount);
```

### Working with Time Expressions

Time values participate in arithmetic and comparison.

```iecst
VAR
    tStart   : TIME := T#2s;
    tExtra   : TIME := T#500ms;
    tTotal   : TIME;
    xElapsed : BOOL;
END_VAR

tTotal   := tStart + tExtra;         // T#2s500ms
tTotal   := tTotal * 2;              // T#5s (TIME * numeric is allowed on most platforms)
xElapsed := Tmr.ET >= tTotal;
```

| Expression | Result Type |
| --- | --- |
| `TIME + TIME` | `TIME` |
| `TIME - TIME` | `TIME` |
| `TIME * ANY_NUM` | `TIME` |
| `TIME / ANY_NUM` | `TIME` |
| `TOD + TIME` | `TOD` |
| `DT - DT` | `TIME` |

### Working with Strings in Expressions

Strings are combined and inspected using standard functions rather than operators. Some platforms extend `+` for concatenation, but this is not standard.

```iecst
sFull  := CONCAT('Pump', INT_TO_STRING(iNumber));
sMid   := MID(sFull, 3, 2);
bMatch := sName = 'PUMP01';               // comparison operators work on strings
iPos   := FIND(sFull, 'Pump');
```

String comparison follows the character code order of the platform. Assigning a longer string to a shorter target truncates it.

### Operator Precedence Pitfalls

#### Example 1: Missing Parentheses in Arithmetic

```iecst
Avg := A + B / 2.0;        // = A + (B / 2.0), not (A + B) / 2.0
Avg := (A + B) / 2.0;      // intended
```

#### Example 2: Mixing `AND` and `OR`

Because `AND` binds tighter than `OR`:

```iecst
Run := StartA OR StartB AND Permit;      // = StartA OR (StartB AND Permit)
Run := (StartA OR StartB) AND Permit;    // probable intent
```

The unparenthesized form lets `StartA` bypass `Permit`, which can defeat an interlock.

#### Example 3: Unary Minus and Exponentiation

The relative priority of unary minus and `**` differs in some languages. In IEC ST, `**` has the higher priority, so:

```iecst
X := -2.0 ** 2.0;      // = -(2.0 ** 2.0) = -4.0
X := (-2.0) ** 2.0;    // 4.0
```

Explicit parentheses remove any doubt.

#### Example 4: `NOT` With Relational Operators

`NOT` has higher precedence than relational operators, so `NOT A = B` is parsed as `(NOT A) = B`, which may not be intended.

```iecst
Diff := NOT (A = B);        // correct
Diff := A <> B;             // simplest
```

#### Example 5: Bitwise vs. Logical Mix

```iecst
IF Status AND 16#0008 <> 0 THEN ... END_IF;
// Parses as Status AND (16#0008 <> 0) because <> binds tighter than AND: type error

IF (Status AND 16#0008) <> 0 THEN ... END_IF;    // correct
```

### Worked Examples

#### Example A: Analog Scaling Expression

Convert a raw 0–27648 count to a 0–150 °C engineering value with clamping:

$$T = T_{min} + \frac{N - N_{min}}{N_{max} - N_{min}} \cdot (T_{max} - T_{min})$$

```iecst
VAR
    iRaw    : INT;
    rTemp   : REAL;
END_VAR
VAR CONSTANT
    RAW_MIN : REAL := 0.0;
    RAW_MAX : REAL := 27648.0;
    T_MIN   : REAL := 0.0;
    T_MAX   : REAL := 150.0;
END_VAR

rTemp := T_MIN + (INT_TO_REAL(iRaw) - RAW_MIN) / (RAW_MAX - RAW_MIN) * (T_MAX - T_MIN);
rTemp := LIMIT(MN := T_MIN, IN := rTemp, MX := T_MAX);
```

**Output (for `iRaw = 13824`)**

$$T = 0 + \frac{13824}{27648} \cdot 150 = 75.0\,^\circ\text{C}$$

Multiplication and division sit at the same precedence level and evaluate left to right, so the parenthesized numerator is divided first and then multiplied. Numerically that is equivalent here.

#### Example B: Alarm With Hysteresis

```iecst
VAR
    rLevel   : REAL;
    xHiAlarm : BOOL;
END_VAR
VAR CONSTANT
    HI_ON  : REAL := 90.0;
    HI_OFF : REAL := 85.0;
END_VAR

xHiAlarm := (rLevel >= HI_ON) OR (xHiAlarm AND (rLevel > HI_OFF));
```

The alarm sets at 90, remains set until the level falls to 85 or below, and avoids chatter around a single threshold. This expression uses the target on both sides, which relies on the persistence of `xHiAlarm` between scans.

**Output**

| Level | Previous xHiAlarm | New xHiAlarm |
| --- | --- | --- |
| 88 | FALSE | FALSE |
| 91 | FALSE | TRUE |
| 87 | TRUE | TRUE |
| 84 | TRUE | FALSE |

#### Example C: Bit-Packed Status Word

```iecst
VAR
    wStatus : WORD;
END_VAR

// Pack four Booleans into bits 0..3
wStatus := 0;
IF xRunning THEN wStatus := wStatus OR 16#0001; END_IF;
IF xFault   THEN wStatus := wStatus OR 16#0002; END_IF;
IF xAuto    THEN wStatus := wStatus OR 16#0004; END_IF;
IF xReady   THEN wStatus := wStatus OR 16#0008; END_IF;

// Unpack
xFaultOut := (wStatus AND 16#0002) <> 0;
```

#### Example D: Weighted Moving Average With Array

```iecst
VAR
    Buf   : ARRAY[0..4] OF REAL;
    i     : INT;
    Sum   : REAL;
    Avg   : REAL;
END_VAR

// shift toward higher index
FOR i := 4 TO 1 BY -1 DO
    Buf[i] := Buf[i - 1];
END_FOR;
Buf[0] := NewSample;

Sum := 0.0;
FOR i := 0 TO 4 DO
    Sum := Sum + Buf[i];
END_FOR;
Avg := Sum / 5.0;
```

$$\bar{x} = \frac{1}{N}\sum_{i=0}^{N-1} x_i$$

### Evaluation Order and Side Effects

The standard does not define the order in which operands of a binary operator are evaluated, only operator precedence and associativity. This has practical consequences when operands are function calls or function block outputs with side effects.

```iecst
// Risky if GetNext() has side effects (order of the two calls is not guaranteed)
Diff := GetNext() - GetNext();
```

Best practice is to assign each call to a temporary variable in the order needed.

```iecst
First  := GetNext();
Second := GetNext();
Diff   := First - Second;
```

Also avoid depending on a variable being modified inside a called function while it appears elsewhere in the same expression.

### Signal Flow Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 230" width="640" height="230" font-family="Arial, Helvetica, sans-serif" font-size="12">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold">Assignment Evaluation Flow (svg_diagram)</text>
<rect x="20" y="70" width="110" height="50" fill="#fef3c7" stroke="#b45309" />
<text x="75" y="92" text-anchor="middle">Operands</text>
<text x="75" y="108" text-anchor="middle">A, B, 2.0</text>
<rect x="170" y="70" width="130" height="50" fill="#e8f0fe" stroke="#1a56db" />
<text x="235" y="92" text-anchor="middle">Operators applied</text>
<text x="235" y="108" text-anchor="middle">by precedence</text>
<rect x="340" y="70" width="110" height="50" fill="#dcfce7" stroke="#15803d" />
<text x="395" y="92" text-anchor="middle">Expression</text>
<text x="395" y="108" text-anchor="middle">result value</text>
<rect x="490" y="70" width="130" height="50" fill="#fce7f3" stroke="#be185d" />
<text x="555" y="92" text-anchor="middle">Target variable</text>
<text x="555" y="108" text-anchor="middle">Avg := ...</text>
<line x1="130" y1="95" x2="170" y2="95" stroke="#111" marker-end="url(#ar)" />
<line x1="300" y1="95" x2="340" y2="95" stroke="#111" marker-end="url(#ar)" />
<line x1="450" y1="95" x2="490" y2="95" stroke="#111" marker-end="url(#ar)" />
<text x="320" y="170" text-anchor="middle">Right side is evaluated completely, then stored via :=</text>
<text x="320" y="190" text-anchor="middle">Type of result must match the target (or be converted)</text>
</svg>

### Common Errors and Remedies

| Error | Symptom | Remedy |
| --- | --- | --- |
| Using `=` where `:=` is intended | Compile error or a no-op comparison | Use `:=` for assignment |
| Integer division for fractional result | Truncated values | Convert operands to `REAL` first |
| Unparenthesized `AND`/`OR` mix | Interlock bypassed | Add parentheses |
| Comparing `REAL` for equality | Intermittent false results | Use a tolerance |
| Narrowing conversion without range check | Wrapped or saturated values | Check the range before converting |
| Type mismatch between operands | Compile error | Use explicit conversion functions |
| Assignment to `VAR_INPUT` or constant | Compile error | Copy to a local variable |
| Reliance on short-circuit evaluation | Out-of-range array access | Use nested `IF` |
| Overflow in intermediate results | Incorrect output | Use wider types for intermediates |
| Function calls with side effects in one expression | Order-dependent results | Split into separate statements |
| Chained comparison `a < b < c` | Compile error | Use `(a < b) AND (b < c)` |
| Bitwise op applied to signed integers | Sign-extension surprises | Use `WORD`/`DWORD` types for masks |

### Best Practices

1. **Parenthesize** any expression that mixes operator classes, even when precedence would suffice.
2. **Convert types explicitly** and comment lossy conversions.
3. **Guard divisors** and array indexes before use.
4. **Use named constants** instead of embedded numbers in expressions.
5. **Break complex expressions** into named intermediate variables for readability and debugging.
6. **Assign each output in one place** to prevent conflicting writes within a scan.
7. **Prefer `LIMIT`, `MIN`, `MAX`, and `SEL`** over hand-written conditional expressions when they express intent clearly.
8. **Use tolerance-based comparison** for `REAL`.
9. **Test edge cases:** zero, negative values, maximum and minimum values, and out-of-range inputs, ideally on a simulator.
10. **Document platform assumptions** such as overflow behavior, rounding rules, and short-circuit semantics.

### Conclusion

Expressions, operators, and assignment statements form the computational core of Structured Text. Correct programs depend on understanding the precedence and associativity of operators, the strict typing rules that govern operands, the difference between integer and floating-point arithmetic, and the sequential semantics of the `:=` assignment. Explicit parentheses, explicit type conversion, guarded divisions and array accesses, and tolerance-based real comparisons prevent the most common defects. Because several behaviors (overflow handling, rounding ties, short-circuit evaluation, implicit conversions) are implementation-defined, portable code should avoid depending on them and should be verified on the target controller or simulator.

### Related Topics

- Structured Text syntax fundamentals
- Data types, type conversion, and range handling
- Control flow statements: `IF`, `CASE`, `FOR`, `WHILE`, `REPEAT`
- Standard functions: numeric, string, time, selection
- Bit manipulation and packed data in PLCs
- Floating-point precision and numerical robustness in control code
- Function and function block calls in Structured Text
- Arrays, structures, and aggregate assignment
- Coding standards and static analysis for Structured Text
- Debugging expressions with online monitoring and forcing
## Assignments, Expressions, and Operators


### Overview

In **Structured Text (ST)**, the IEC 61131-3 high-level textual language for PLCs, most of a program's work is done by three related constructs:

- An **assignment** stores the value of an expression in a variable, using the `:=` operator.
- An **expression** is a combination of operands (variables, literals, function calls) and operators that evaluates to a single value of a specific data type.
- An **operator** is a symbol or keyword that combines or transforms operands (`+`, `AND`, `<=`, `NOT`, `MOD`, `**`).

Every expression has a **type**, and every assignment requires the type of the right-hand expression to be compatible with the type of the left-hand variable. Most runtime defects in ST math and logic trace back to one of three causes: operator precedence misunderstandings, type mismatches (including implicit conversions and overflow), and confusing assignment with comparison.

**Key Points**

- Assignment uses `:=`. Equality comparison uses `=`. Output binding in function block calls uses `=>`.
- The right-hand side is fully evaluated first, then stored in the left-hand target.
- Operator precedence determines evaluation order. Parentheses override it and make intent explicit.
- Operands of an arithmetic operator should have the same type. Mixed types rely on implicit conversion rules that vary between platforms.
- Integer division truncates. Division by zero behavior depends on the data type and platform.
- `AND`, `OR`, `XOR`, `NOT` are Boolean operators when applied to `BOOL` and bitwise operators when applied to bit-string types (`BYTE`, `WORD`, `DWORD`, `LWORD`).
- Short-circuit evaluation is not guaranteed by the base IEC standard. Do not rely on it to protect against invalid operations.
- Exact operator support, implicit conversion rules, and overflow behavior vary by vendor and version. Verify them in your platform's documentation.

### Typical Uses

| Task | Constructs used |
| --- | --- |
| Scaling an analog input to engineering units | Arithmetic expression, `REAL` conversion, assignment |
| Latching and interlock logic | Boolean expressions with `AND`, `OR`, `NOT` |
| Alarm limit comparison | Relational operators, Boolean assignment |
| Bit masking and status words | Bitwise operators, shifts, based literals |
| Counters and accumulators | Self-referencing assignment (`Count := Count + 1;`) |
| Range limiting and selection | `MIN`, `MAX`, `LIMIT`, `SEL`, `MUX` functions in expressions |
| Time calculations | `TIME` arithmetic, `TIME_TO_DINT`-style conversions |
| Data copying | Array, structure, and string assignment |

### Assignment

#### Syntax and Semantics

```iecst
Target := Expression;
```

The assignment statement:

1. Evaluates `Expression` using the current values of all operands.
2. Converts or checks the resulting type against `Target` according to the platform's rules.
3. Stores the value in `Target`.

Because evaluation precedes storage, a variable can safely appear on both sides:

```iecst
Count := Count + 1;           // reads the old value, then writes the new one
Level := Level * 0.9 + Raw * 0.1;
```

#### Valid Targets

| Target form | Example |
| --- | --- |
| Simple variable | `Speed := 1500;` |
| Array element | `Data[i] := 0.0;` |
| Structure member | `Motor.Running := TRUE;` |
| Bit of an integer or bit-string (where supported) | `StatusWord.3 := TRUE;` |
| Whole array (same type and size) | `Backup := Current;` |
| Whole structure (same type) | `Recipe_B := Recipe_A;` |
| String | `Name := 'Pump1';` |
| Function return value | `F_Scale := Result;` (inside a function named `F_Scale`) |

Constants (`VAR CONSTANT`), literals, `VAR_INPUT` parameters inside a function block or function (in standard-conforming implementations), and expressions cannot be assignment targets.

#### Assignment versus Comparison versus Output Binding

| Symbol | Meaning | Where used | Example |
| --- | --- | --- | --- |
| `:=` | Assign a value | Statements, input binding, initialization | `X := 5;`, `FB(IN := Start)` |
| `=` | Test equality, returns `BOOL` | Expressions | `IF X = 5 THEN` |
| `<>` | Test inequality | Expressions | `IF X <> 5 THEN` |
| `=>` | Bind an output to a variable | Function block and function calls | `FB(Q => Done)` |

Writing `IF X := 5 THEN` is a syntax error. The language separates assignment from comparison to prevent the accidental-assignment defect found in C-style languages.

#### Initialization versus Assignment

A declaration initial value is applied once, at program start, cold start, or instance creation (platform-dependent). A runtime assignment executes every time the statement is scanned.

```iecst
VAR
    Counter : INT := 0;       // initialization, not executed each scan
END_VAR

Counter := 0;                  // assignment, executed whenever this line runs
```

Persistence of values between scans differs by POU type: variables in a `PROGRAM` or `FUNCTION_BLOCK` retain their values between calls, while local variables in a `FUNCTION` do not.

#### Compound Assignment

Standard IEC 61131-3 ST has no `+=`, `-=`, or `++` operators. Write them out:

```iecst
Total := Total + Value;
Index := Index - 1;
```

Some vendor extensions add compound forms [Inference: availability depends on the platform], and code that uses them is not portable.

#### Multiple Assignment

Chained assignment such as `A := B := 0;` is not valid ST. Use separate statements:

```iecst
A := 0;
B := 0;
C := 0;
```

#### Aggregate Assignment

```iecst
VAR
    Source : ARRAY[0..4] OF INT := [1, 2, 3, 4, 5];
    Dest   : ARRAY[0..4] OF INT;
    RecA   : ST_Recipe;
    RecB   : ST_Recipe;
END_VAR

Dest := Source;      // whole-array copy, element types and bounds must match
RecB := RecA;        // whole-structure copy, same structure type
```

A whole-array or whole-structure assignment copies the values. It does not create a reference. The copy time grows with the size of the data, so large copies in a fast task add to scan time.

#### Assigning Literals with Types

```iecst
Speed   := 1500;            // integer literal
Ratio   := 0.75;            // real literal
Enabled := TRUE;
Delay   := T#2s500ms;       // TIME literal
Mask    := 16#00FF;         // hexadecimal literal
Name    := 'Pump1';         // STRING literal (single quotes)
Count   := INT#100;         // typed literal
```

### Expressions

An expression is built from **operands** and **operators**. An operand can be:

- A literal (`10`, `3.14`, `TRUE`, `T#5s`)
- A variable, array element, structure member, or bit reference
- A function call that returns a value (`SQRT(X)`)
- A parenthesized sub-expression

Every expression has a result type determined by its operands and operators.

| Expression | Result type |
| --- | --- |
| `A + B` (both `INT`) | `INT` |
| `A / B` (both `DINT`) | `DINT`, with truncation |
| `A / B` (both `REAL`) | `REAL` |
| `A > B` | `BOOL` |
| `A AND B` (both `BOOL`) | `BOOL` |
| `A AND B` (both `WORD`) | `WORD` (bitwise) |
| `T#5s + T#3s` | `TIME` |
| `NOT Flag` | `BOOL` |

### Operator Precedence and Associativity

Operators are evaluated from the highest precedence to the lowest. Operators with equal precedence group from left to right.

| Priority | Operator | Description |
| --- | --- | --- |
| 1 (highest) | `( )` | Parenthesized expression |
| 2 | `Name(args)` | Function call |
| 3 | `**` | Exponentiation |
| 4 | `-` (unary), `+` (unary), `NOT` | Negation, identity, Boolean or bitwise complement |
| 5 | `*`, `/`, `MOD` | Multiplication, division, modulo |
| 6 | `+`, `-` | Addition, subtraction |
| 7 | `<`, `>`, `<=`, `>=` | Relational comparison |
| 8 | `=`, `<>` | Equality, inequality |
| 9 | `&`, `AND` | Boolean or bitwise AND |
| 10 | `XOR` | Boolean or bitwise exclusive OR |
| 11 (lowest) | `OR` | Boolean or bitwise OR |

The relative order of `**` and unary operators, and the grouping of repeated `**`, differ in some implementations. Parenthesize these cases.

```mermaid
flowchart TD
    A["Expression: A OR B AND C = D + 2 * E"] --> B["1. Multiply: 2 * E"]
    B --> C["2. Add: D + result"]
    C --> D["3. Equality: C = result"]
    D --> E["4. AND: B AND result"]
    E --> F["5. OR: A OR result"]
```

**Example: precedence changes the result**

$$2 + 3 \cdot 4 = 14 \qquad (2 + 3) \cdot 4 = 20$$

```iecst
R1 := 2 + 3 * 4;               // 14
R2 := (2 + 3) * 4;             // 20
B1 := X OR Y AND Z;            // X OR (Y AND Z)
B2 := (X OR Y) AND Z;          // different logic
```

**Comparison precedence trap:** Because relational operators bind more tightly than `AND`, the expression `A > 5 AND B < 10` is evaluated as `(A > 5) AND (B < 10)`, which is usually what is wanted. In contrast, a bitwise test such as `Status AND 16#04 <> 0` evaluates as `Status AND (16#04 <> 0)` under the standard table (since `<>` binds more tightly than `AND`), which mixes a `WORD` with a `BOOL` and fails or misbehaves. Parenthesize it:

```iecst
IsBitSet := (Status AND 16#0004) <> 0;
```

### Arithmetic Operators

| Operator | Operation | Operand types | Notes |
| --- | --- | --- | --- |
| `+` | Addition | Numeric, `TIME`, date and time types | `TIME + TIME` gives `TIME` |
| `-` | Subtraction, negation | Numeric, `TIME` | Unary minus negates |
| `*` | Multiplication | Numeric, `TIME * numeric` |  |
| `/` | Division | Numeric, `TIME / numeric` | Integer operands truncate toward zero |
| `MOD` | Remainder | Integer types | Sign of result for negative operands is platform-dependent |
| `**` | Exponentiation | `REAL` base, integer or `REAL` exponent | `EXPT` function in older code |

#### Integer Division and MOD

For integer operands $a$ and $b \ne 0$, truncating division and remainder satisfy:

$$a = b \cdot \text{trunc}\left(\frac{a}{b}\right) + (a \bmod b)$$

| Expression | Result |
| --- | --- |
| `7 / 2` | 3 |
| `-7 / 2` | -3 (truncation toward zero) |
| `7 MOD 3` | 1 |
| `-7 MOD 3` | Platform-dependent, commonly -1 or 2 |
| `2.0 / 4.0` | 0.5 |
| `1 / 2` | 0 (integer division) |

**Common mistake:** assigning an integer division to a `REAL` does not give a fractional result, because the division happens first:

```iecst
VAR
    A : INT := 1;
    B : INT := 2;
    R : REAL;
END_VAR

R := A / B;                              // 0.0, integer division happens first
R := INT_TO_REAL(A) / INT_TO_REAL(B);   // 0.5
```

#### Exponentiation and Math Functions

```iecst
Area   := 3.14159 * Radius ** 2;        // exponent applies first, then multiply
Root   := SQRT(Value);
Hyp    := SQRT(A ** 2 + B ** 2);
Result := EXPT(2.0, 10.0);              // 1024.0
```

| Function | Meaning |
| --- | --- |
| `ABS(x)` | Absolute value |
| `SQRT(x)` | Square root, $x \ge 0$ |
| `LN(x)`, `LOG(x)` | Natural and base-10 logarithm, $x > 0$ |
| `EXP(x)` | $e^{x}$ |
| `SIN`, `COS`, `TAN` | Trigonometric functions, argument in radians |
| `ASIN`, `ACOS`, `ATAN` | Inverse trigonometric functions |
| `TRUNC(x)` | Truncate a `REAL` toward zero |

Converting degrees to radians:

$$\text{rad} = \text{deg} \cdot \frac{\pi}{180}$$

#### Overflow and Range

An arithmetic result that does not fit the type may wrap, saturate, set a flag, or fault, depending on the platform. For a signed 16-bit `INT` the range is $-32768$ to $32767$:

```iecst
VAR
    A : INT := 20000;
    B : INT := 20000;
    S : INT;
    L : DINT;
END_VAR

S := A + B;                                  // overflow in INT, platform-dependent result
L := INT_TO_DINT(A) + INT_TO_DINT(B);        // 40000, widen first
```

Always widen the operands before the operation. Converting the result afterward cannot recover a value that already overflowed.

### Relational Operators

| Operator | Meaning | Result |
| --- | --- | --- |
| `=` | Equal | `BOOL` |
| `<>` | Not equal | `BOOL` |
| `<` | Less than | `BOOL` |
| `>` | Greater than | `BOOL` |
| `<=` | Less than or equal | `BOOL` |
| `>=` | Greater than or equal | `BOOL` |

Relational operators work on numeric types, `TIME` and date types, `STRING` (character-code comparison), and `BOOL` (for equality). Using relational operators on enumerations is supported for equality, and ordering behavior depends on the platform.

**Floating-point comparison:** Do not test `REAL` values for exact equality, because many decimal values have no exact binary form. Use a tolerance:

$$|a - b| \le \varepsilon$$

```iecst
IF ABS(Measured - Target) <= 0.01 THEN
    InTolerance := TRUE;
END_IF
```

For control logic, a **deadband** (hysteresis) with separate on and off thresholds is more robust than a single threshold, because it prevents output chatter when a noisy signal sits near the limit.

### Boolean and Bitwise Operators

| Operator | Boolean meaning | Bitwise meaning (bit-string types) |
| --- | --- | --- |
| `AND` or `&` | Both TRUE | Each result bit is 1 only if both bits are 1 |
| `OR` | At least one TRUE | Each result bit is 1 if either bit is 1 |
| `XOR` | Exactly one TRUE | Each result bit is 1 if the bits differ |
| `NOT` | Inverts | Inverts every bit |

**Truth table**

| A | B | A AND B | A OR B | A XOR B | NOT A |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 | 1 |
| 0 | 1 | 0 | 1 | 1 | 1 |
| 1 | 0 | 0 | 1 | 1 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 |

**Bitwise example** with `WORD` values:

| Expression | Binary | Hex |
| --- | --- | --- |
| `A` | 1100 1010 1111 0000 | 16#CAF0 |
| `B` | 0000 1111 0000 1111 | 16#0F0F |
| `A AND B` | 0000 1010 0000 0000 | 16#0A00 |
| `A OR B` | 1100 1111 1111 1111 | 16#CFFF |
| `A XOR B` | 1100 0101 1111 1111 | 16#C5FF |
| `NOT B` | 1111 0000 1111 0000 | 16#F0F0 |

```iecst
MaskedValue := Status AND 16#00FF;        // keep the low byte
Status      := Status OR 16#0004;         // set bit 2
Status      := Status AND NOT 16#0004;    // clear bit 2
Status      := Status XOR 16#0004;        // toggle bit 2
IsBit2Set   := (Status AND 16#0004) <> 0; // test bit 2
```

In the third and fourth lines, `NOT 16#0004` must have the same width as `Status`, so write the literal with a type (`WORD#16#0004`) if the compiler requires it.

#### Shift and Rotate Functions

Shifts and rotates are standard functions, not operators:

| Function | Operation |
| --- | --- |
| `SHL(IN, N)` | Shift left by $N$ bits, filling with 0 |
| `SHR(IN, N)` | Shift right by $N$ bits, filling with 0 |
| `ROL(IN, N)` | Rotate left |
| `ROR(IN, N)` | Rotate right |

```iecst
Packed := SHL(IN := Value, N := 4) OR Flags;
Field  := SHR(IN := Word, N := 8) AND 16#00FF;
```

Shifting left by $N$ multiplies an unsigned value by $2^{N}$ (if no bits are lost), and shifting right divides by $2^{N}$ with truncation.

#### Boolean Evaluation and Short-Circuiting

The base IEC 61131-3 standard does not guarantee that the right operand of `AND` or `OR` is skipped when the left operand already determines the result. Newer editions add `AND_THEN` and `OR_ELSE` for guaranteed short-circuit evaluation [Inference: support depends on the vendor's edition]. Without that, this code is unsafe:

```iecst
// UNSAFE: Arr[Index] may be evaluated even if Index is out of range
IF (Index <= 9) AND (Arr[Index] > 0) THEN
    ...
END_IF

// SAFE: nested IF guarantees order
IF Index <= 9 THEN
    IF Arr[Index] > 0 THEN
        ...
    END_IF
END_IF
```

Likewise, a division guarded only by `(Divisor <> 0) AND (X / Divisor > 1)` can still fault. Use nested `IF` statements for guards.

### Operand Types and Conversion

#### Implicit versus Explicit Conversion

Many compilers implicitly widen a narrower integer to a wider one (`INT` to `DINT`) or an integer to `REAL` in mixed expressions. Narrowing (`DINT` to `INT`, `REAL` to integer) generally needs an explicit conversion. The standard defines functions of the form `<TYPE>_TO_<TYPE>`:

```iecst
R := DINT_TO_REAL(Count);         // numeric to real
I := REAL_TO_INT(Value);          // real to integer (rounding rule is platform-dependent)
I := TRUNC(Value);                // always toward zero
W := INT_TO_WORD(I);              // reinterpret as bit-string
S := INT_TO_STRING(I);            // number to text
```

Newer editions also define a generic `TO_<TYPE>` form and `<TYPE>#` casts for literals. Support differs by vendor.

#### Conversion Rules to Remember

| Conversion | Rule or risk |
| --- | --- |
| `REAL` to integer | Some platforms round to nearest, others truncate. Check the specific function, or use `TRUNC` for a defined result |
| Larger integer to smaller | Value outside the range produces a wrapped, saturated, or faulted result |
| Integer above $2^{24}$ to `REAL` | Loses precision because `REAL` has a 24-bit significand |
| Signed to unsigned | Negative values become large positive values |
| `BOOL` to integer | `TRUE` becomes 1 and `FALSE` becomes 0 on most platforms |
| `STRING` to number | Invalid text produces 0 or an error, depending on the runtime |
| `TIME` to integer | Unit is milliseconds on most platforms, verify the resolution on yours |

**Explicit rounding of a `REAL` to the nearest integer** (half away from zero):

$$n = \text{trunc}(x + 0.5 \cdot \text{sgn}(x))$$

```iecst
IF X >= 0.0 THEN
    N := REAL_TO_DINT(TRUNC(X + 0.5));
ELSE
    N := REAL_TO_DINT(TRUNC(X - 0.5));
END_IF
```

### Common Selection Functions in Expressions

| Function | Behavior | Example |
| --- | --- | --- |
| `MIN(a, b)` | Smaller value | `MIN(A, 100)` |
| `MAX(a, b)` | Larger value | `MAX(A, 0)` |
| `LIMIT(MN, IN, MX)` | Clamp `IN` between `MN` and `MX` | `LIMIT(0, Raw, 100)` |
| `SEL(G, IN0, IN1)` | `IN0` if `G` is FALSE, `IN1` if TRUE | `SEL(Auto, ManSP, AutoSP)` |
| `MUX(K, IN0, IN1, ...)` | Select input number `K` | `MUX(Mode, 0, 50, 100)` |

```iecst
Output := LIMIT(MN := 0.0, IN := PIDOut, MX := 100.0);
Setpoint := SEL(G := UseRemote, IN0 := LocalSP, IN1 := RemoteSP);
```

All arguments of `SEL` and `MUX` are typically evaluated before the selection, so each argument must be valid for every case.

### Illustration: Evaluation of an Expression

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img">
<title>Expression Tree and Evaluation Order (svg_diagram)</title>
<rect x="0" y="0" width="720" height="300" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-family="Arial" font-size="16" font-weight="bold" fill="#111111">Expression Tree and Evaluation Order (svg_diagram)</text>
<text x="360" y="48" text-anchor="middle" font-family="Courier New" font-size="14" fill="#111111">Alarm := (Level &gt; 90.0) OR (Temp + Offset * 2.0 &gt;= Limit) AND Enabled;</text>
<rect x="310" y="64" width="100" height="30" fill="#ffe3b3" stroke="#333333" />
<text x="360" y="84" text-anchor="middle" font-family="Courier New" font-size="14" fill="#111111">OR (5)</text>
<line x1="330" y1="94" x2="180" y2="130" stroke="#333333" stroke-width="1.5" />
<line x1="390" y1="94" x2="540" y2="130" stroke="#333333" stroke-width="1.5" />
<rect x="130" y="130" width="100" height="30" fill="#cde7ff" stroke="#333333" />
<text x="180" y="150" text-anchor="middle" font-family="Courier New" font-size="14" fill="#111111">&gt; (1)</text>
<rect x="490" y="130" width="100" height="30" fill="#ffe3b3" stroke="#333333" />
<text x="540" y="150" text-anchor="middle" font-family="Courier New" font-size="14" fill="#111111">AND (4)</text>
<line x1="165" y1="160" x2="120" y2="196" stroke="#333333" stroke-width="1.5" />
<line x1="195" y1="160" x2="240" y2="196" stroke="#333333" stroke-width="1.5" />
<text x="120" y="212" text-anchor="middle" font-family="Courier New" font-size="12" fill="#111111">Level</text>
<text x="240" y="212" text-anchor="middle" font-family="Courier New" font-size="12" fill="#111111">90.0</text>
<line x1="510" y1="160" x2="450" y2="196" stroke="#333333" stroke-width="1.5" />
<line x1="570" y1="160" x2="630" y2="196" stroke="#333333" stroke-width="1.5" />
<rect x="400" y="196" width="100" height="30" fill="#d9f2d0" stroke="#333333" />
<text x="450" y="216" text-anchor="middle" font-family="Courier New" font-size="14" fill="#111111">&gt;= (3)</text>
<text x="630" y="216" text-anchor="middle" font-family="Courier New" font-size="12" fill="#111111">Enabled</text>
<line x1="430" y1="226" x2="380" y2="256" stroke="#333333" stroke-width="1.5" />
<line x1="470" y1="226" x2="520" y2="256" stroke="#333333" stroke-width="1.5" />
<text x="520" y="272" text-anchor="middle" font-family="Courier New" font-size="12" fill="#111111">Limit</text>
<rect x="330" y="256" width="100" height="26" fill="#f2f2f2" stroke="#333333" />
<text x="380" y="274" text-anchor="middle" font-family="Courier New" font-size="12" fill="#111111">+ , * (2)</text>

<text x="20" y="276" font-family="Arial" font-size="11" fill="`#111111`">Numbers show the order of evaluation by precedence.</text>

<text x="20" y="292" font-family="Arial" font-size="11" fill="`#111111`">AND binds tighter than OR, so the right branch is grouped first.</text>

</svg>

### Example 1: Analog Scaling with Safe Types

**Scenario:** A 4-20 mA input arrives as an integer count of 6400 to 32000 and must be converted to 0.0 to 150.0 psi.

The linear mapping is:

$$y = y_{min} + \frac{(x - x_{min})(y_{max} - y_{min})}{x_{max} - x_{min}}$$

**Example**

```iecst
FUNCTION F_ScaleAnalog : REAL
VAR_INPUT
    Raw   : INT;       // 6400..32000
    RawLo : INT;       // 6400
    RawHi : INT;       // 32000
    EngLo : REAL;      // 0.0
    EngHi : REAL;      // 150.0
END_VAR
VAR
    Span  : REAL;
    Frac  : REAL;
END_VAR

Span := INT_TO_REAL(RawHi - RawLo);

IF Span = 0.0 THEN
    F_ScaleAnalog := EngLo;                              // guard against division by zero
ELSE
    Frac := INT_TO_REAL(Raw - RawLo) / Span;
    Frac := LIMIT(MN := 0.0, IN := Frac, MX := 1.0);     // clamp over/under range
    F_ScaleAnalog := EngLo + Frac * (EngHi - EngLo);
END_IF
END_FUNCTION
```

**Output**

For `Raw = 19200`:

$$Frac = \frac{19200 - 6400}{32000 - 6400} = \frac{12800}{25600} = 0.5, \qquad y = 0.0 + 0.5 \cdot 150.0 = 75.0\ \text{psi}$$

Note that `RawHi - RawLo` is computed in `INT`, which is safe here (25600 fits in 16 bits). For wider spans, compute in `DINT`.

### Example 2: Latching Logic and Status Bit Packing

**Example**

```iecst
// Seal-in start/stop with permissives
MotorCmd := (StartPB OR MotorCmd) AND StopPB_NC AND NOT Overload AND (GuardClosed OR Bypass);

// Pack status flags into a word (bit 0 = running, bit 1 = fault, bit 2 = auto)
StatusWord := 16#0000;
IF MotorRunning THEN StatusWord := StatusWord OR 16#0001; END_IF
IF HasFault     THEN StatusWord := StatusWord OR 16#0002; END_IF
IF AutoMode     THEN StatusWord := StatusWord OR 16#0004; END_IF

// Unpack on the receiving side
IsRunning := (StatusWord AND 16#0001) <> 0;
IsFault   := (StatusWord AND 16#0002) <> 0;
IsAuto    := (StatusWord AND 16#0004) <> 0;
```

**Output**

If `MotorRunning` and `AutoMode` are TRUE and `HasFault` is FALSE, `StatusWord` equals $1 + 4 = 5 = 16\#0005$, so `IsRunning` is TRUE, `IsFault` is FALSE, and `IsAuto` is TRUE.

In the seal-in line, `MotorCmd` on the right-hand side holds the value from the previous scan, which creates the latching behavior. `StopPB_NC` is TRUE when the normally closed stop button is not pressed.

### Example 3: Precedence Pitfalls and Their Fixes

| Intended meaning | Risky code | Result | Safe code |
| --- | --- | --- | --- |
| Average of two values | `Avg := A + B / 2;` | `A + (B / 2)` | `Avg := (A + B) / 2;` |
| Test bit set | `IF Word AND 16#01 <> 0 THEN` | Type error or wrong logic | `IF (Word AND 16#01) <> 0 THEN` |
| Either of two conditions with a permissive | `X OR Y AND Z` | `X OR (Y AND Z)` | `(X OR Y) AND Z` |
| Percent of total | `Pct := Part / Whole * 100;` (integers) | 0 or 100 in integer math | `Pct := (Part * 100) / Whole;` |
| Negative exponent | `-2 ** 2` | Implementation-dependent, 4 or -4 | `-(2 ** 2)` or `(-2) ** 2` |
| Scaling with integer division | `Y := X / 100 * 5;` | Loses precision | `Y := (X * 5) / 100;` |

### Example 4: Mixed-Type Expression Handling

```iecst
VAR
    Count  : DINT := 7;
    Total  : DINT := 22;
    Ratio  : REAL;
    Pct    : REAL;
    Rounded: DINT;
END_VAR

Ratio   := DINT_TO_REAL(Count) / DINT_TO_REAL(Total);     // 0.318181...
Pct     := Ratio * 100.0;                                  // 31.8181...
Rounded := REAL_TO_DINT(TRUNC(Pct + 0.5));                 // 32
```

**Output**

| Variable | Value |
| --- | --- |
| `Ratio` | 0.31818 |
| `Pct` | 31.818 |
| `Rounded` | 32 |

Mixing a `DINT` with a `REAL` literal directly (`Count / 22.0`) is accepted by some compilers and rejected by others, so explicit conversion keeps the code portable.

### Example 5: Time Expressions

```iecst
VAR
    Warmup   : TIME := T#30s;
    Cooldown : TIME := T#1m15s;
    Total    : TIME;
    Half     : TIME;
    Ms       : DINT;
END_VAR

Total := Warmup + Cooldown;                 // T#1m45s
Half  := Total / 2;                         // T#52s500ms
Ms    := TIME_TO_DINT(Total);               // 105000 on most platforms
IF Total > T#2m THEN
    LongCycle := TRUE;
END_IF
```

`TIME` arithmetic is usually supported for `+`, `-`, multiplication, and division by a numeric value. Check the resolution (commonly 1 ms, but 1 µs or 1 ns on some systems) and the conversion function names for your platform.

### Example 6: Array, Structure, and String Assignments

```iecst
TYPE ST_Recipe :
STRUCT
    Name     : STRING[20];
    Temp     : REAL;
    Duration : TIME;
END_STRUCT
END_TYPE

VAR
    Active   : ST_Recipe;
    Library  : ARRAY[1..5] OF ST_Recipe;
    Sel      : INT := 3;
END_VAR

Active := Library[Sel];                       // whole-structure copy
Active.Temp := Active.Temp + 5.0;             // modify member after copy
Library[Sel].Name := 'Batch_3_Rev2';          // string assignment
```

Strings assigned to a shorter destination are truncated on most platforms. A bad index (`Sel` outside 1 to 5) causes an out-of-range access, and its behavior (fault, wrap, memory corruption) is platform-dependent, so validate the index first.

### Expression Evaluation Flow

```mermaid
flowchart LR
    A["Source operands: variables, literals, calls"] --> B["Apply operators by precedence"]
    B --> C["Resolve operand types"]
    C --> D{"Types compatible with target?"}
    D -->|"Yes"| E["Store value in target"]
    D -->|"Needs explicit conversion"| F["Compile error or unsafe implicit cast"]
    E --> G["Value available to later statements in the scan"]
```

### Order of Evaluation and Side Effects

| Topic | Guidance |
| --- | --- |
| Statement order | Statements execute top to bottom within a POU, so a later statement sees the result of an earlier one |
| Operand order of evaluation | The standard does not define the order in which two operands of one operator are evaluated. Do not write expressions whose result depends on it |
| Function calls with side effects | Avoid placing function block calls or functions with side effects inside larger expressions |
| Repeated reads of one variable | Another task or an interrupt may change an input or shared variable mid-expression. Copy it to a local variable first when a consistent snapshot matters |
| Same variable written in multiple places | The last write in the scan wins. Prefer one writer per variable |

### Design Considerations and Best Practices

1. **Parenthesize any expression that mixes operator families.** Do not rely on memorized precedence for readability or correctness.
2. **Keep expressions short.** Break long calculations into named intermediate variables so each step can be monitored online.
3. **Match operand types explicitly.** Convert before combining mixed types, and widen before multiplying.
4. **Multiply before dividing in integer math**, while checking the intermediate range.
5. **Never test `REAL` values for exact equality.** Use a tolerance or a deadband.
6. **Guard every division, square root, and logarithm** against invalid arguments, with nested `IF` statements rather than relying on short-circuit evaluation.
7. **Validate array indexes** before using them in an assignment or expression.
8. **Use one writer per variable.** Multiple assignments to the same output in one scan make behavior hard to trace.
9. **Use bitwise operators on bit-string types and Boolean operators on `BOOL`**, and avoid mixing them in one expression.
10. **Prefer named constants and enumerations to literal numbers.** `IF State = E_State.Running` is clearer than `IF State = 2`.
11. **Do not use assignment expressions for side effects.** Keep each assignment as its own statement.
12. **Document units and scaling** in variable comments, such as `// bar, 0.0 to 10.0`.
13. **Avoid vendor-specific operators and shortcuts in shared code**, or isolate them with a comment.
14. **Clamp results** that drive outputs or setpoints with `LIMIT` to physically meaningful ranges.
15. **Keep general expressions out of safety functions** unless the certified safety environment permits them. Safety logic follows the vendor's restricted language subset.

### Common Errors

| Error | Example | Fix |
| --- | --- | --- |
| `=` used for assignment | `X = 5;` | `X := 5;` |
| `:=` used in a condition | `IF X := 5 THEN` | `IF X = 5 THEN` |
| Missing semicolon | `Y := X + 1` | Add `;` |
| Integer division assigned to `REAL` | `R := 1 / 2;` gives 0.0 | `R := 1.0 / 2.0;` |
| Mixed-type operands | `Result := IntVar + RealVar;` | Convert with `INT_TO_REAL` |
| Narrowing without conversion | `I := RealVar;` | `I := REAL_TO_INT(RealVar);` |
| Bitwise test without parentheses | `IF W AND 1 = 1 THEN` | `IF (W AND 1) = 1 THEN` |
| Using `&&`, `||`, `!`, `!=` | C-style operators | `AND`, `OR`, `NOT`, `<>` |
| Using `++` or `+=` | `Count++;` | `Count := Count + 1;` |
| Assigning to a constant or input | `MAX_SPEED := 100;` | Use a variable or local copy |
| Wrong string quotes | `S := "text";` | Single quotes for `STRING` |
| Integer literal where real is needed | `Setpoint := 5;` on some strict compilers | `Setpoint := 5.0;` |
| Division by zero | `Avg := Sum / Count;` | Guard `Count <> 0` |
| Overflow in intermediate result | `INT * INT` exceeding range | Widen to `DINT` first |
| Chained assignment | `A := B := 0;` | Use separate statements |

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Result is always 0 or a whole number | Integer division before conversion | Convert operands to `REAL` first |
| Boolean logic gives unexpected results | Precedence of `AND` over `OR` | Add parentheses |
| Value jumps to a large negative number | Signed overflow wrap | Widen the type, add range checks |
| Compiler reports a type mismatch | Mixed or narrowing types | Add an explicit conversion function |
| Comparison of `REAL` values never true | Exact equality on floating point | Use a tolerance |
| Output flickers around a threshold | Single threshold with noisy input | Use hysteresis |
| Controller faults on a calculation | Division by zero, `SQRT` of a negative, or an out-of-range array index | Add guards before the operation |
| Value does not change after assignment | Another statement later in the scan overwrites it, or the variable is forced | Search for all writers of the variable |
| Bit test always TRUE or always FALSE | Missing parentheses around the bitwise operation | Parenthesize `(Word AND Mask) <> 0` |
| Different results on two PLC brands | Implicit conversion, rounding, or `MOD` differences | Make conversions explicit and test on the target |
| Slow scan after code change | Large whole-array or string assignments in a fast task | Copy only on change, or move to a slower task |

### Commissioning and Review Checklist

1. Compile with warnings enabled and resolve each type or conversion warning.
2. Review every expression that mixes `AND`, `OR`, comparison, or arithmetic for missing parentheses.
3. Verify that all `REAL`-to-integer conversions use the intended rounding rule.
4. Test calculations at minimum, maximum, zero, negative, and out-of-range inputs.
5. Confirm that every division and domain-limited function has a guard.
6. Check that integer intermediates cannot overflow, using worst-case values.
7. Confirm that array indexes are validated before use.
8. Verify that each output variable has a single writer.
9. Check units, scaling, and valid ranges against the documentation.
10. Test the behavior on the real controller, because vendor rules for conversions and overflow differ.

### Practice Exercise

**Problem:** A tank has a level sensor delivering a `UINT` count 0 to 65535 for 0.0 to 5.0 m. Write ST code that (a) converts the count to meters, (b) computes the volume of a cylindrical tank of radius 1.2 m, (c) sets a `HighAlarm` when the volume exceeds 18.0 m³ with a hysteresis of 0.5 m³, and (d) packs `HighAlarm` and `SensorFault` into bits 0 and 1 of a `WORD`. Treat a count of 0 or 65535 as a sensor fault.

**Solution outline:**

1. Convert the unsigned count to a wider type before doing arithmetic, to avoid a sign problem:

$$h = \frac{Count}{65535} \cdot 5.0$$

2. The volume of a cylinder is:

$$V = \pi r^{2} h$$

3. Use the alarm on and off levels $V_{on} = 18.0$ and $V_{off} = 17.5$ m³ for hysteresis.

**Example**

```iecst
PROGRAM PRG_TankVolume
VAR
    RawCount    : UINT;
    Height_m    : REAL;
    Volume_m3   : REAL;
    HighAlarm   : BOOL;
    SensorFault : BOOL;
    StatusWord  : WORD;
END_VAR
VAR CONSTANT
    RADIUS_M    : REAL := 1.2;
    PI          : REAL := 3.14159265;
    VOL_ON      : REAL := 18.0;
    VOL_OFF     : REAL := 17.5;
END_VAR

// (a) sensor validity and height
SensorFault := (RawCount = 0) OR (RawCount = 65535);
Height_m    := UDINT_TO_REAL(UINT_TO_UDINT(RawCount)) / 65535.0 * 5.0;

// (b) volume
Volume_m3   := PI * RADIUS_M ** 2 * Height_m;

// (c) alarm with hysteresis, not evaluated while the sensor is faulted
IF SensorFault THEN
    HighAlarm := FALSE;
ELSIF Volume_m3 >= VOL_ON THEN
    HighAlarm := TRUE;
ELSIF Volume_m3 <= VOL_OFF THEN
    HighAlarm := FALSE;
END_IF

// (d) pack status
StatusWord := 16#0000;
IF HighAlarm   THEN StatusWord := StatusWord OR 16#0001; END_IF
IF SensorFault THEN StatusWord := StatusWord OR 16#0002; END_IF
END_PROGRAM
```

**Output**

For `RawCount = 52428`:

$$h = \frac{52428}{65535} \cdot 5.0 = 4.0\ \text{m}, \qquad V = 3.14159 \cdot 1.44 \cdot 4.0 = 18.10\ \text{m}^3$$

The volume exceeds 18.0, so `HighAlarm` becomes TRUE and `StatusWord` equals 16#0001. The alarm stays TRUE until the volume falls to 17.5 m³ or below.

The `**` operator follows the precedence rule, so `RADIUS_M ** 2` is evaluated before the multiplications. Function names for unsigned conversions (`UINT_TO_UDINT`, `UDINT_TO_REAL`) follow the IEC pattern, but check the names your platform provides.

**Conclusion**

Assignments, expressions, and operators form the core of Structured Text. An assignment evaluates its right-hand expression first and then stores the result in a compatible target using `:=`, which is kept separate from the `=` comparison. Expression results depend on operator precedence, operand types, and conversion rules, so parenthesizing mixed expressions, converting types explicitly, widening before arithmetic, guarding divisions and array indexes, and avoiding exact `REAL` equality tests give predictable behavior. Because implicit conversions, rounding, overflow, `MOD` on negatives, and short-circuit support differ between vendors and versions, confirm those behaviors in the documentation for your controller and test them on the actual hardware.

**Related Topics**

- Data types, literals, and type conversion functions
- Control flow statements: IF, CASE, FOR, WHILE, REPEAT
- Functions and function blocks, including formal and non-formal calls
- Bit access, bit masks, and shift and rotate functions
- Overflow, rounding, and precision pitfalls
- Arrays, structures, and user-defined types
- String handling functions
- Time and date arithmetic
- Scaling and analog value processing
- Coding standards and naming conventions for ST
- Scan cycle behavior and variable update order
- Vendor-specific ST dialects and extensions
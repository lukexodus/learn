## Overflow, Rounding, and Precision Pitfalls


### Overview

PLC math instructions operate on **fixed-width binary data types**. Every integer type has a finite range, every floating-point type has finite precision, and every conversion between types can lose information. When a calculation result does not fit its destination, or when a value cannot be represented exactly, the PLC may wrap around, saturate, truncate, round, set a status flag, or fault the controller. The behavior depends on the platform, the instruction, and the data types involved.

Three related failure families are covered here:

- **Overflow and underflow**: a result falls outside the range of the destination type. *Overflow* exceeds the maximum, and *underflow* (for integers) falls below the minimum. For floating point, *underflow* means a nonzero result too small in magnitude to represent normally.
- **Rounding and truncation errors**: a result with a fractional part is converted to an integer, or a number is reduced to fewer digits, and the discarded part changes the outcome.
- **Precision loss**: a data type cannot store all the significant digits of a value, so small errors appear, accumulate, or swallow small increments entirely.

**Key Points**

- Integer ranges are fixed by bit width and signedness. A 16-bit signed INT spans $-32768$ to $32767$.
- A 32-bit IEEE 754 REAL has about 7 significant decimal digits (a 24-bit significand). Values above $2^{24} = 16{,}777{,}216$ cannot all be represented as integers.
- Intermediate results can overflow even when the final result fits. Order of operations and intermediate data types matter.
- Integer division truncates (discards the remainder) on most platforms. Conversion from REAL to integer may round or truncate depending on the instruction.
- Floating-point values should not be compared with exact equality. Use a tolerance.
- Platform behavior varies widely, including wrap-around versus saturation, the status bits set, and whether the controller faults. Always confirm details in the controller's instruction reference.

### Typical Situations Where Pitfalls Appear

| Situation | Pitfall |
| --- | --- |
| Totalizer or flow accumulator | REAL stops accumulating after it grows large, or an integer counter wraps |
| Scaling an analog input to engineering units | Intermediate product overflows a 16-bit integer, or integer division loses resolution |
| Averaging many samples | Sum exceeds the integer range |
| Elapsed-time and tick counters | Wrap-around of free-running counters |
| PID and control calculations | Loss of small error terms, integral windup in fixed-point math |
| Positioning with encoders | 32-bit position counter rollover, REAL position losing resolution far from home |
| Recipe and batch weights | Rounding errors that accumulate across ingredients |
| Currency, count, or quantity reporting | Binary floating point cannot represent values such as 0.1 exactly |
| Data exchange with HMI or SCADA | Type mismatch between a signed PLC register and an unsigned HMI tag |

### Integer Ranges

For an $n$-bit integer:

$$\text{Unsigned: } 0 \le x \le 2^{n} - 1$$



$$\text{Signed (two's complement): } -2^{n-1} \le x \le 2^{n-1} - 1$$

| IEC type | Bits | Signed | Minimum | Maximum |
| --- | --- | --- | --- | --- |
| `SINT` | 8 | Yes | -128 | 127 |
| `USINT` / `BYTE` | 8 | No | 0 | 255 |
| `INT` | 16 | Yes | -32,768 | 32,767 |
| `UINT` / `WORD` | 16 | No | 0 | 65,535 |
| `DINT` | 32 | Yes | -2,147,483,648 | 2,147,483,647 |
| `UDINT` / `DWORD` | 32 | No | 0 | 4,294,967,295 |
| `LINT` | 64 | Yes | $-2^{63}$ | $2^{63} - 1$ |
| `ULINT` / `LWORD` | 64 | No | 0 | $2^{64} - 1$ |

Not every platform supports every type. Classic controllers such as the SLC 500 and PLC-5 are limited to 16-bit integers for most instructions, with 32-bit longs in a few families.

### Overflow Behavior

When an integer result does not fit, a controller may respond in one of four ways:

```mermaid
flowchart TD
    A["Math instruction executes"] --> B{"Result fits destination type?"}
    B -->|"Yes"| C["Store result, no flag"]
    B -->|"No"| D{"Platform behavior"}
    D --> E["Wrap-around: keep low bits"]
    D --> F["Saturate: clamp to min or max"]
    D --> G["Set overflow status bit, store limited or unchanged value"]
    D --> H["Raise a fault or exception"]
    E --> I["Silent wrong value"]
    F --> J["Wrong but bounded value"]
    G --> K["Logic must test the bit"]
    H --> L["Program must handle fault routine"]
```

Examples of platform-specific behavior (verify for your controller and firmware):

| Platform | Typical behavior |
| --- | --- |
| Allen-Bradley SLC 500 / MicroLogix | `ADD`, `SUB`, `MUL` set the overflow bit `S:5/0` (minor fault) and store a limited result when the math overflow selection bit (`S:2/14`) is set |
| Allen-Bradley Logix 5000 | Instructions typically set the overflow status flag `S:V` and may store a wrapped or limited result depending on the instruction and data type. Check the instruction's behavior section |
| IEC 61131-3 runtimes (CODESYS and similar) | Integer arithmetic generally wraps in two's complement unless overflow checking is enabled in the compiler. Some runtimes can raise an exception [Inference: verify per runtime] |
| Siemens S7-1200/1500 | Arithmetic instructions in ladder and function block diagram set `ENO` to FALSE on overflow. In SCL, the behavior follows the language rules for the data type |

### Wrap-Around Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" role="img">
<title>16-bit Signed Integer Wrap-Around (svg_diagram)</title>
<rect x="0" y="0" width="720" height="260" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-family="Arial" font-size="16" font-weight="bold" fill="#111111">16-bit Signed Integer Wrap-Around (svg_diagram)</text>
<line x1="60" y1="100" x2="660" y2="100" stroke="#333333" stroke-width="2" />
<line x1="60" y1="90" x2="60" y2="110" stroke="#333333" stroke-width="2" />
<line x1="360" y1="90" x2="360" y2="110" stroke="#333333" stroke-width="2" />
<line x1="660" y1="90" x2="660" y2="110" stroke="#333333" stroke-width="2" />
<text x="60" y="128" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">-32768</text>
<text x="360" y="128" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">0</text>
<text x="660" y="128" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">32767</text>
<rect x="60" y="70" width="600" height="14" fill="#cde7ff" stroke="#333333" />
<path d="M 640 60 C 640 20, 80 20, 80 60" fill="none" stroke="#c0392b" stroke-width="2" marker-end="url(#ar)" />
<text x="360" y="48" text-anchor="middle" font-family="Arial" font-size="12" fill="#c0392b">32767 + 1 wraps to -32768</text>
<text x="40" y="170" font-family="Courier New" font-size="13" fill="#111111">16#7FFF + 1 = 16#8000 (interpreted as -32768)</text>
<text x="40" y="192" font-family="Courier New" font-size="13" fill="#111111">20000 + 20000 = 40000 -&gt; 40000 - 65536 = -25536</text>
<text x="40" y="214" font-family="Courier New" font-size="13" fill="#111111">Wrapped = ((x + 32768) MOD 65536) - 32768</text>
<text x="40" y="236" font-family="Courier New" font-size="13" fill="#111111">Unsigned UINT: 65535 + 1 wraps to 0</text>
</svg>

The wrap-around mapping for an $n$-bit signed integer is:

$$x_{wrapped} = \left( (x + 2^{n-1}) \bmod 2^{n} \right) - 2^{n-1}$$

**Example:** For $n = 16$ and $x = 40000$, $x_{wrapped} = ((40000 + 32768) \bmod 65536) - 32768 = 7232 - 32768 = -25536$.

### Intermediate Overflow in Scaling

A common pitfall is multiplying before dividing in a narrow type. Linear scaling of a raw analog count $x$ to engineering units uses:

$$y = y_{min} + \frac{(x - x_{min}) \cdot (y_{max} - y_{min})}{x_{max} - x_{min}}$$

Suppose a 16-bit analog input reads 0–32767 (raw count) and should become 0–10000 (hundredths of a unit). The multiplication $x \cdot 10000$ reaches $327{,}670{,}000$, which does not fit in an INT or even in a DINT's safe margin when other terms are added.

**Example**

```iecst
// Problem: INT intermediate overflows
VAR
    Raw    : INT := 20000;
    Scaled : INT;
END_VAR

Scaled := (Raw * 10000) / 32767;      // Raw * 10000 = 200,000,000 -> overflow in INT
```

```iecst
// Fix: promote to DINT before multiplying
VAR
    Raw    : INT := 20000;
    Scaled : INT;
    Temp   : DINT;
END_VAR

Temp   := INT_TO_DINT(Raw) * 10000;    // 200,000,000 fits in DINT
Scaled := DINT_TO_INT(Temp / 32767);   // 6103
```

**Output**

| Step | Value |
| --- | --- |
| `Temp` | 200,000,000 |
| `Temp / 32767` | 6,103 (integer division truncates 6103.9) |
| `Scaled` | 6,103 |

How an expression is evaluated depends on the compiler, because some convert operands to the widest type in the expression and others evaluate in the type of the destination. Explicit conversion before the multiplication avoids any ambiguity.

**Rule for safe scaling:** Verify the worst-case intermediate product:

$$|x_{max}| \cdot |k| \le 2^{n-1} - 1$$

If it does not hold, use a wider type or reorder the operations.

### Truncation in Integer Division

Integer division discards the fractional part. On most IEC platforms the quotient truncates toward zero:

$$\text{Quotient} = \text{trunc}\left(\frac{a}{b}\right)$$

| Expression | Result |
| --- | --- |
| $7 / 2$ | 3 |
| $-7 / 2$ | -3 (truncation toward zero) |
| $7 \bmod 2$ | 1 |
| $-7 \bmod 2$ | -1 or 1 depending on the platform's `MOD` definition |

The sign of the modulo result for negative operands is platform-dependent. Avoid relying on it unless tested.

**Order of operations matters:**

```plaintext
// Compute 2/3 of a value of 100
A := 100 * 2 / 3;      // (100*2)/3 = 200/3 = 66   (truncated)
B := 100 / 3 * 2;      // (100/3)*2 = 33*2 = 66    (but 100/3 loses remainder)
C := 10 * 2 / 3;       // 20/3 = 6
D := 10 / 3 * 2;       // 3*2 = 6
E := 5 / 3 * 3;        // 1*3 = 3, not 5
```

Multiply first, divide last (while avoiding overflow) preserves precision. The truncation error of a single integer division has magnitude below 1 unit of the result.

### Rounding Methods

| Method | Rule | Example: 2.5 | Example: -2.5 | Example: 2.4 |
| --- | --- | --- | --- | --- |
| Truncate (toward zero) | Drop fraction | 2 | -2 | 2 |
| Floor | Toward $-\infty$ | 2 | -3 | 2 |
| Ceiling | Toward $+\infty$ | 3 | -2 | 3 |
| Round half up | Ties go up | 3 | -2 | 2 |
| Round half away from zero | Ties go away from zero | 3 | -3 | 2 |
| Round half to even (banker's rounding) | Ties go to the nearest even integer | 2 | -2 | 2 |

Rounding to the nearest integer using truncation in an integer-only environment:

$$\text{round}\left(\frac{a}{b}\right) = \left\lfloor \frac{a + \lfloor b/2 \rfloor}{b} \right\rfloor \quad (a \ge 0, b > 0)$$

**Example:** Round $7/2$ to the nearest integer: $(7 + 1)/2 = 4$. Round $5/3$: $(5 + 1)/3 = 2$.

For negative values, the offset must be subtracted instead, so that results are symmetric.

**REAL-to-integer conversion differs by platform and instruction.** Some instructions round to nearest when converting REAL to DINT, and others truncate. IEC 61131-3 `REAL_TO_INT` is commonly implemented as round to nearest (with a specific tie rule), while `TRUNC` truncates toward zero. Allen-Bradley `CPT` or `MOV` to an integer destination rounds, while some other conversion paths truncate. Confirm the exact rule for each instruction on the controller you use.

```iecst
// Explicit, portable intent
Truncated := REAL_TO_DINT(TRUNC(Value));         // always toward zero
Rounded   := REAL_TO_DINT(Value + SEL(Value >= 0.0, -0.5, 0.5));
```

The second form is a manual round-half-away-from-zero. `SEL` selects the second argument when its first argument is TRUE.

### Floating-Point Representation

IEEE 754 single-precision (`REAL`) uses 1 sign bit, 8 exponent bits, and 23 fraction bits. Double-precision (`LREAL`) uses 1, 11, and 52 bits.

$$x = (-1)^{s} \cdot 1.f \cdot 2^{e - bias}$$

| Property | `REAL` (32-bit) | `LREAL` (64-bit) |
| --- | --- | --- |
| Significand bits (including implicit bit) | 24 | 53 |
| Approximate decimal digits | 6–7 | 15–16 |
| Machine epsilon (relative spacing near 1.0) | $2^{-23} \approx 1.19 \times 10^{-7}$ | $2^{-52} \approx 2.22 \times 10^{-16}$ |
| Largest finite value | $\approx 3.4 \times 10^{38}$ | $\approx 1.8 \times 10^{308}$ |
| Smallest normal positive value | $\approx 1.18 \times 10^{-38}$ | $\approx 2.23 \times 10^{-308}$ |

The spacing between adjacent representable numbers grows with magnitude. Near a value $x$ in a `REAL`, the gap is roughly:

$$\Delta x \approx |x| \cdot 2^{-23}$$

**Example:** Near $x = 16{,}777{,}216 = 2^{24}$, the gap is 2.0, so $16{,}777{,}216 + 1$ is stored as $16{,}777{,}216$ again. Near $x = 1{,}000{,}000$, the gap is about 0.0625.

Special values defined by IEEE 754 include positive and negative infinity (`INF`), not-a-number (`NaN`), and signed zero. A division by zero in floating point produces infinity or `NaN` on many controllers, but some platforms fault instead. Always check for zero divisors first.

### Pitfall 1: Accumulator Stalls (Totalizer)

Adding a small increment to a large `REAL` can have no effect once the increment drops below half the gap between adjacent values.

```iecst
VAR
    Total : REAL := 16777216.0;     // 2^24
    Flow  : REAL := 0.4;            // per-scan volume
END_VAR

Total := Total + Flow;               // result rounds back to 16777216.0
```

**Output:** `Total` never changes, so the totalizer appears frozen even though flow continues.

The condition for a stall is:

$$|\text{increment}| < \frac{1}{2} \cdot \Delta x \approx \frac{|x|}{2} \cdot 2^{-23}$$

**Remedies**

- Use `LREAL` for long-running totals, where applicable.
- Split the total into an integer part and a fractional part. Add the increment to the fractional part, and carry whole units into a `DINT` or `LINT`.
- Accumulate in integer engineering units (for example milliliters instead of liters) in a `DINT` or `LINT`.
- Reset or roll over the total at a defined limit.

```iecst
VAR
    Whole  : DINT;                  // whole liters
    Frac   : REAL;                  // 0.0 <= Frac < 1.0
    Flow   : REAL;                  // liters this scan
    Carry  : DINT;
END_VAR

Frac  := Frac + Flow;
Carry := REAL_TO_DINT(TRUNC(Frac));  // whole units to carry
Whole := Whole + Carry;
Frac  := Frac - DINT_TO_REAL(Carry);
```

### Pitfall 2: Exact Equality on REAL

Decimal fractions such as 0.1 have no exact binary representation, so calculated values rarely equal their expected decimal form.

```iecst
VAR
    A : REAL := 0.1;
    B : REAL := 0.2;
    Sum : REAL;
END_VAR

Sum := A + B;
IF Sum = 0.3 THEN       // frequently FALSE
    ...
END_IF
```

Use a tolerance (epsilon) comparison:

$$|a - b| \le \varepsilon \cdot \max(1, |a|, |b|)$$

```iecst
Equal := ABS(A - B) <= (Tol * MAX(1.0, MAX(ABS(A), ABS(B))));
```

`Tol` is typically on the order of $10^{-5}$ for `REAL` and $10^{-12}$ for `LREAL`, chosen from the process requirements rather than from the format alone.

For setpoint comparisons in control logic, prefer greater-than or less-than tests with a deadband (hysteresis) over an equality test.

### Pitfall 3: Accumulated Rounding Error

Repeated addition of a value that cannot be represented exactly accumulates error. Adding $0.1$ ten thousand times in a `REAL` does not give exactly $1000.0$.

The worst-case bound after $n$ additions of values near magnitude $x$ is roughly:

$$E_{n} \lesssim n \cdot \frac{\varepsilon_{mach}}{2} \cdot |x_{max}| \quad [\text{Inference: simple upper-bound model}]$$

**Remedies**

- Store quantities as scaled integers (for example 0.1 s as 100 ms) where possible.
- Recompute a value from a base (such as multiplying a count by a step) instead of repeatedly adding a step.
- Use compensated (Kahan) summation for long sums where precision matters.

```iecst
// Kahan compensated summation (single step per call)
Y := Value - C;
T := Sum + Y;
C := (T - Sum) - Y;
Sum := T;
```

Some compilers and controllers apply optimizations that eliminate the compensation term [Inference: verify behavior on the target runtime].

### Pitfall 4: Counter and Timer Rollover

Free-running counters wrap at the type limit. A 32-bit millisecond tick counter wraps after:

$$t_{wrap} = \frac{2^{32}}{1000\ \text{ms/s}} = 4{,}294{,}967\ \text{s} \approx 49.7\ \text{days}$$

A 16-bit counter ticking every 1 ms wraps in 65.5 seconds.

**Wrong comparison (fails at rollover):**

```iecst
IF Now >= StartTime + Delay THEN     // breaks when the sum wraps
```

**Correct elapsed-time method using unsigned subtraction:**

```iecst
Elapsed := Now - StartTime;           // unsigned subtraction works across a single wrap
IF Elapsed >= Delay THEN
    ...
END_IF
```

Unsigned subtraction produces the correct elapsed value across one rollover, as long as the actual elapsed interval is shorter than the full counter period. The variables must all be the same unsigned type (such as `UDINT`), and mixing signed and unsigned types can break this property.

### Pitfall 5: Signed and Unsigned Mismatch

Reading an unsigned 16-bit value into a signed `INT` reinterprets the top bit as a sign bit.

| Raw bits | Unsigned `UINT` | Signed `INT` |
| --- | --- | --- |
| 16#7FFF | 32,767 | 32,767 |
| 16#8000 | 32,768 | -32,768 |
| 16#FFFF | 65,535 | -1 |

The conversion rule is:

$$x_{signed} = \begin{cases} x_{unsigned} & x_{unsigned} < 2^{n-1} \\ x_{unsigned} - 2^{n} & x_{unsigned} \ge 2^{n-1} \end{cases}$$

Analog modules reporting 0–65535, flow meters sending unsigned totals, and HMI numeric entry fields commonly trigger this issue. Convert to a wider type before scaling:

```iecst
RawU  : UINT;          // 0..65535 from the device
Wide  : DINT;
Wide  := UINT_TO_DINT(RawU);         // value preserved, no sign problem
```

### Pitfall 6: Narrowing Conversions and Truncated Moves

Moving a wide value into a narrow destination keeps only the low bits (or limits the value) depending on the platform.

| Source | Destination | Value | Typical result |
| --- | --- | --- | --- |
| `DINT` 70000 | `INT` | Does not fit | Wrapped value 4464 (low 16 bits), or limited to 32767, or an overflow flag, depending on platform |
| `REAL` 70000.7 | `INT` | Does not fit | Platform-dependent: limited, wrapped, or fault |
| `REAL` 300.0 | `SINT` | Does not fit | Platform-dependent |
| `LINT` large | `DINT` | Does not fit | Low 32 bits on wrap-around platforms |

Wrapped value of $70000$ in 16 bits: $70000 - 65536 = 4464$.

Add an explicit range check before any narrowing conversion:

```iecst
IF (Big >= -32768) AND (Big <= 32767) THEN
    Small := DINT_TO_INT(Big);
ELSE
    ConversionFault := TRUE;
    Small := SEL(Big < 0, 32767, -32768);     // deliberate saturation
END_IF
```

Another narrowing path is a `REAL` that carries an integer larger than $2^{24}$. Converting a `DINT` such as 16,777,217 to `REAL` loses the last unit, because `REAL` cannot represent it.

### Pitfall 7: Division by Zero and Invalid Operations

| Operation | Integer result | Floating-point result |
| --- | --- | --- |
| $x / 0$ | Fault, or an overflow flag, or an undefined value, depending on platform | $\pm$`INF` (or `NaN` if $x = 0$), or a fault |
| $\sqrt{x}$ for $x < 0$ | Not applicable | `NaN`, or an error flag |
| $\ln(x)$ for $x \le 0$ | Not applicable | `NaN`, `-INF`, or an error flag |
| $\arcsin(x)$ for $|x| > 1$ | Not applicable | `NaN`, or an error flag |

`NaN` is dangerous because any comparison with it is FALSE, and it propagates through later calculations. A single `NaN` in a PID loop can persist indefinitely. Guard the inputs, and sanitize outputs:

```iecst
IF Divisor <> 0.0 THEN
    Ratio := Numerator / Divisor;
ELSE
    Ratio := 0.0;                 // defined fallback
    DivFault := TRUE;
END_IF
```

A check for `NaN` using a self-comparison (`X <> X` is TRUE for `NaN` in IEEE 754) is not reliable on every compiler. Use a platform-supplied `ISNAN`-style function or instruction where available.

### Pitfall 8: Loss of Significance (Catastrophic Cancellation)

Subtracting two nearly equal large numbers leaves few correct digits.

**Example:** A tank-level difference computed from two absolute `REAL` totals $T_2 = 1{,}234{,}567.8$ and $T_1 = 1{,}234{,}567.3$. Each value has a gap of about 0.125 near $10^6$, so a true difference of 0.5 can carry a relative error of up to 25 percent.

**Remedy:** Compute differences in integer counts, or use `LREAL`, or track the delta directly from the source.

### Pitfall 9: Fixed-Point Scaling Errors

Fixed-point arithmetic stores a number with an implied scale factor $S$:

$$x_{stored} = \text{round}(x \cdot S)$$

Operations on fixed-point values change the scale:

| Operation | Stored result | Scale after operation |
| --- | --- | --- |
| $a + b$ | $a_s + b_s$ | $S$ |
| $a \cdot b$ | $a_s \cdot b_s$ | $S^{2}$, so divide by $S$ to restore |
| $a / b$ | $a_s / b_s$ | 1, so multiply by $S$ before dividing |

**Example:** With $S = 100$, $a = 2.50$ is stored as 250 and $b = 1.20$ is stored as 120.

$$a_s \cdot b_s = 30000, \quad \frac{30000}{100} = 300 \Rightarrow 3.00$$

Division needs the numerator scaled up first:

$$\frac{a_s \cdot S}{b_s} = \frac{250 \cdot 100}{120} = 208 \Rightarrow 2.08 \quad (\text{true value } 2.0833\ldots)$$

Multiplying before dividing keeps resolution but raises overflow risk, so promote to a wider type.

### Pitfall 10: Analog Resolution and Quantization

An $n$-bit analog-to-digital converter has $2^{n}$ levels. The smallest detectable change over a span $R$ is:

$$\Delta = \frac{R}{2^{n} - 1}$$

**Example:** A 12-bit input on a 0–100 °C span gives $\Delta = 100 / 4095 \approx 0.0244$ °C. Reporting a value to 0.001 °C displays precision the hardware does not have.

Quantization error is up to $\pm \Delta / 2$, in addition to noise, offset, and gain errors. Filtering with a wider type (`REAL` or `DINT`) cannot recover resolution that the converter never captured, although averaging noisy samples can reduce random error.

### Pitfall 11: Integer Averaging and Filtering

The sum of many samples overflows narrow integers:

$$S = \sum_{i=1}^{N} x_i \quad \text{must satisfy} \quad N \cdot x_{max} \le 2^{n-1} - 1$$

**Example:** Averaging 16 samples of an INT-range reading up to 20,000 gives a sum of 320,000, which overflows `INT`. Accumulate in `DINT`.

A first-order exponential filter implemented in integers loses small changes because of truncation:

$$y_{k} = y_{k-1} + \frac{x_k - y_{k-1}}{N}$$

If $|x_k - y_{k-1}| < N$, integer division returns 0 and the output never reaches the input. Keep the filter state in a scaled wider type, for example the output multiplied by $N$ or by 256, so the fractional part persists.

```iecst
// Scaled-state filter: State holds 256 * y
State := State + (X * 256 - State) / N;
Y     := State / 256;                     // use rounding if needed
```

### Pitfall 12: Time and Ratio Units

| Mistake | Effect |
| --- | --- |
| Storing seconds in `INT` for durations over 9 hours | Overflow at 32,767 s (about 9.1 hours) |
| Storing milliseconds in `INT` | Overflow after 32.8 s |
| Storing milliseconds in `DINT` | Overflow after about 24.9 days (signed) |
| Rate computed as `Count / Time` using integer division | Quantized rate, zero when count is below time |
| Percent computed as `(Part / Whole) * 100` in integers | Result is always 0 or 100 because the division is performed first |

The last case is corrected by multiplying first:

```iecst
Percent := (Part * 100) / Whole;           // not (Part / Whole) * 100
```

### Example: Safe Scaling Function with Range Checking

**Example**

```iecst
FUNCTION F_ScaleLinear : REAL
VAR_INPUT
    X     : DINT;      // raw value
    XMin  : DINT;
    XMax  : DINT;
    YMin  : REAL;
    YMax  : REAL;
END_VAR
VAR
    Span  : DINT;
    Frac  : REAL;
END_VAR

Span := XMax - XMin;
IF Span = 0 THEN
    F_ScaleLinear := YMin;                      // guard against division by zero
ELSE
    Frac := DINT_TO_REAL(X - XMin) / DINT_TO_REAL(Span);
    IF Frac < 0.0 THEN Frac := 0.0; END_IF      // clamp input range
    IF Frac > 1.0 THEN Frac := 1.0; END_IF
    F_ScaleLinear := YMin + Frac * (YMax - YMin);
END_IF
END_FUNCTION
```

**Output**

For `X = 20000`, `XMin = 0`, `XMax = 32767`, `YMin = 0.0`, `YMax = 100.0`:

$$Frac = \frac{20000}{32767} = 0.61036,\quad Y = 61.04$$

Conversion of `DINT` values up to about 16.7 million to `REAL` is exact, which covers typical raw analog ranges. The routine clamps out-of-range inputs, so a faulty or over-range signal produces a bounded result.

### Example: Detecting Overflow Before It Happens

Before adding $a + b$ in a signed $n$-bit type, test the operands instead of the result:

$$\text{Overflow if } (b > 0 \wedge a > M_{max} - b) \;\vee\; (b < 0 \wedge a < M_{min} - b)$$

```iecst
FUNCTION F_AddSat : DINT
VAR_INPUT
    A : DINT;
    B : DINT;
END_VAR
VAR_OUTPUT
    Overflow : BOOL;
END_VAR

Overflow := FALSE;
IF (B > 0) AND (A > 2147483647 - B) THEN
    F_AddSat := 2147483647;  Overflow := TRUE;
ELSIF (B < 0) AND (A < -2147483648 - B) THEN
    F_AddSat := -2147483648; Overflow := TRUE;
ELSE
    F_AddSat := A + B;
END_IF
END_FUNCTION
```

A wider-type alternative adds in `LINT` and then range-checks the result before the narrowing move.

### Example: Allen-Bradley Overflow Handling (Representative)

```plaintext
// SLC 500 / MicroLogix: test the math overflow bit after an arithmetic instruction
|--[ ]--------------------------------[ MUL Source A N7:0  Source B N7:1  Dest N7:2 ]--|
|--[ S:0/1 ]--( OTE B3:0/0 )                  // S:0/1 = overflow trap flag, latched in the status file

// Logix 5000: use the status flag in the same rung or the next
MUL(Raw, 10000, Temp);
XIC(S:V) OTE(Overflow_Alarm);
```

The meaning and persistence of overflow flags differ among platforms and controller generations. In some of them the flag is cleared by the next instruction that modifies it, so test it immediately after the instruction and latch the result in a user bit.

### Design Considerations and Best Practices

1. **Choose data types from the worst-case range.** Compute the minimum, maximum, and intermediate values before selecting a type.
2. **Promote to a wider type before multiplying.** Use `DINT` or `LINT` for intermediate results of integer scaling.
3. **Multiply before dividing in integer math** (watching overflow), to retain resolution.
4. **Make every conversion explicit.** Use named conversion functions and comment the rounding rule that you intend.
5. **Never compare floating-point values with exact equality.** Use a tolerance or a deadband.
6. **Use `LREAL` or scaled integers for totalizers and long-running accumulations.** Avoid `REAL` for values that can exceed about $10^{6}$ with small increments.
7. **Guard all divisions and domain-limited functions.** Check divisors, square-root inputs, and logarithm inputs.
8. **Test status flags and `ENO` immediately after the instruction.** Latch and alarm on them where the application requires it.
9. **Clamp inputs and outputs.** Limit raw values, intermediate results, and final outputs to physically meaningful ranges.
10. **Use unsigned subtraction for elapsed-time calculations.** Keep all operands in the same unsigned type.
11. **Document units and scaling.** Record the engineering unit, the scale factor, and the valid range for every tag.
12. **Match the data types across PLC, HMI, SCADA, and drives.** Verify signedness, width, and word order in each tag mapping.
13. **Test limits explicitly.** Run tests at minimum, maximum, just inside, and just outside the valid range, in addition to nominal values.
14. **Do not rely on overflow behavior as a feature.** Wrap-around that works on one controller can fault or saturate on another.
15. **Keep general math out of safety functions.** Safety-related calculations belong in certified safety logic with defined, verified data types.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Value suddenly jumps to a large negative number | Signed integer wrap-around | Use a wider or unsigned type, and add range checks |
| Totalizer stops increasing | `REAL` accumulator stall | Use `LREAL`, scaled integers, or split whole and fractional parts |
| Scaled value is always 0 or a multiple of a step | Integer division performed before multiplication | Multiply first, and use a wider intermediate type |
| Percent always shows 0 or 100 | `(Part / Whole) * 100` in integer math | Use `(Part * 100) / Whole` |
| Equality test never true on REAL values | Binary representation error | Use a tolerance comparison |
| Output stuck at `NaN` or `INF` | Division by zero or invalid input propagated into a feedback loop | Guard inputs, sanitize and reset the filter or integrator state |
| Timer or delay fires early or never at rollover | Addition-based comparison with a wrapping counter | Use unsigned subtraction |
| Controller reports a minor math fault | Overflow bit set by an instruction | Check the fault's source, and add range limits or a user fault routine |
| Result differs by 1 from the expected | Truncation versus rounding mismatch | Choose and document the rounding method explicitly |
| HMI value differs from PLC value by 65536 | Signed versus unsigned tag type mismatch | Align the types in the HMI tag configuration |
| Small differences are noisy | Cancellation in `REAL` subtraction | Use integer counts, or `LREAL`, or compute the delta at the source |
| Averaged value is incorrect | Sum overflowed the accumulator | Accumulate in `DINT` or `LINT` |

### Commissioning Checklist

1. List every math calculation with its input ranges, intermediate ranges, and output range.
2. Confirm the data type of each variable against its worst-case range.
3. Test each calculation at the minimum, maximum, zero, negative extremes, and one step beyond each limit.
4. Verify the platform's rounding behavior on every `REAL`-to-integer conversion.
5. Confirm the overflow and fault behavior on the actual controller, including whether a major fault can occur.
6. Run totalizers and counters over a long accelerated test, or simulate large starting values.
7. Check counter and timer rollover behavior with values preset near the wrap point.
8. Verify that HMI, SCADA, and drive tag types and scaling match the PLC.
9. Confirm that every division and domain-limited function has a guard.
10. Document units, scale factors, valid ranges, and the rounding method for each tag.

### Practice Exercise

**Problem:** A flow meter provides a raw 16-bit unsigned count $x$ from 0 to 65535 representing 0–250.0 m³/h. The value must be shown with one decimal place on an HMI, totalized in m³, and used to compute a percentage of the 250.0 m³/h span. Identify and avoid the overflow, rounding, and precision pitfalls.

**Solution outline:**

1. Read the raw value as `UINT`, then convert it to `DINT` before any arithmetic to avoid the sign problem.
2. Scale to tenths of m³/h using integers:

$$F_{0.1} = \frac{x \cdot 2500}{65535}$$

The product reaches $65535 \cdot 2500 = 163{,}837{,}500$, which fits in `DINT`.

3. Worked case, $x = 40000$: $F_{0.1} = \frac{40000 \cdot 2500}{65535} = \frac{100{,}000{,}000}{65535} = 1525$ (truncated from 1525.8), which displays as 152.5 m³/h. Rounding to nearest gives 1526 and 152.6 m³/h.

4. Compute the percentage as $\frac{F_{0.1} \cdot 100}{2500}$, which gives $\frac{152{,}500}{2500} = 61$ percent. Multiplying before dividing keeps resolution.

5. Totalize using a scaled integer. In each scan of period $T_s$ (ms), the volume increment in micro-m³ is:

$$\Delta V = \frac{F_{0.1} \cdot T_s \cdot 1000}{36000} \quad [\mu m^{3}\ \text{scaled}]$$

Instead of working out a hard-to-read unit chain, accumulate $F_{0.1} \cdot T_s$ in a `LINT`, and convert the sum to m³ when displaying: $V = \frac{\Sigma (F_{0.1} \cdot T_s)}{36{,}000{,}000}$ (flow in 0.1 m³/h multiplied by milliseconds, divided by $3600 \cdot 1000 \cdot 10$).

6. Check the stall risk. A `REAL` total near 100,000 m³ has a gap of about 0.0078, and a per-scan increment of $152.5 / 3600 \cdot 0.01 = 0.00042$ m³ is below half of that gap, so a `REAL` accumulator would stall. A `LINT` accumulator in scaled units does not.

7. Clamp the raw value to 0–65535, guard the span divisor, and raise an alarm if the analog module reports an over-range or wire-break condition.

**Conclusion**

Overflow, rounding, and precision problems come from the fixed width of PLC data types, the finite precision of floating point, and the differing conversion rules among controllers. The most reliable defenses are to compute worst-case ranges, promote to wider types before multiplying, multiply before dividing in integer math, make every conversion and rounding choice explicit, use tolerances instead of equality for `REAL` values, accumulate long-running totals in scaled integers or `LREAL`, guard divisions, and test the limits on the real controller. Because overflow behavior, rounding rules, and flag handling vary by platform and firmware, confirm each against the controller's instruction reference before relying on it.

**Related Topics**

- Data types and numeric ranges (INT, DINT, LINT, REAL, LREAL)
- IEEE 754 floating-point format and special values
- Data type conversion instructions and rounding rules
- Scaling and analog input/output instructions (SCL, SCP, NORM_X, SCALE_X)
- Compute (`CPT`) and expression-based math instructions
- Totalizers, counters, and rollover handling
- Fixed-point arithmetic
- Digital filtering and averaging
- Analog input resolution, accuracy, and calibration
- Minor and major fault handling and fault routines
- Tolerance comparison and deadband (hysteresis) design
- HMI and SCADA data type mapping
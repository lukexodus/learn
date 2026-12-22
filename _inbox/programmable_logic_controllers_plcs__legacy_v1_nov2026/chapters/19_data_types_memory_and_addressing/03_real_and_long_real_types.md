## Real and Long Real Types

### Overview

**REAL** and **LREAL** are the floating-point data types of IEC 61131-3. They store numbers with a fractional part and a very wide dynamic range by encoding a sign, an exponent, and a significand (mantissa) in a fixed number of bits. On virtually all PLC platforms they follow the **IEEE 754** binary floating-point standard:

- `REAL` is a 32-bit **single-precision** value (IEEE 754 binary32).
- `LREAL` is a 64-bit **double-precision** value (IEEE 754 binary64).

Floating-point types are used for analog scaling, PID control, engineering-unit calculations, trigonometry, flow and energy computations, statistics, and any quantity that is not naturally an integer. They trade exactness for range: most decimal fractions cannot be represented exactly, and every operation can introduce a small rounding error.

**Key Points**

- `REAL` offers about 7 significant decimal digits. `LREAL` offers about 15 to 16.
- Most decimal fractions (such as 0.1) are **not exactly representable** in binary floating point.
- Floating-point values include special encodings: **zero** (positive and negative), **infinity**, **NaN** (not a number), and **subnormal** numbers.
- Equality comparison of floating-point results is unreliable. Use tolerance-based comparison.
- Support for `LREAL`, handling of special values, and execution speed vary by vendor, model, and firmware. Verify against the target platform's documentation.

---

### IEEE 754 Format

A floating-point number is stored in three fields: a **sign bit** $s$, a **biased exponent** $e$, and a **fraction** $f$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 280" width="800" height="280" font-family="Arial, sans-serif" font-size="13">
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold">IEEE 754 Bit Layout: REAL and LREAL (svg_diagram)</text>
<text x="20" y="70" font-weight="bold">REAL (32)</text>
<rect x="110" y="50" width="40" height="30" fill="#fbe9e7" stroke="#c0392b" />
<text x="130" y="70" text-anchor="middle">S</text>
<rect x="150" y="50" width="200" height="30" fill="#fff4e0" stroke="#b36b00" />
<text x="250" y="70" text-anchor="middle">Exponent (8 bits)</text>
<rect x="350" y="50" width="420" height="30" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="560" y="70" text-anchor="middle">Fraction (23 bits)</text>
<text x="130" y="100" text-anchor="middle" font-size="11">bit 31</text>
<text x="250" y="100" text-anchor="middle" font-size="11">bits 30..23</text>
<text x="560" y="100" text-anchor="middle" font-size="11">bits 22..0</text>
<text x="20" y="170" font-weight="bold">LREAL (64)</text>
<rect x="110" y="150" width="30" height="30" fill="#fbe9e7" stroke="#c0392b" />
<text x="125" y="170" text-anchor="middle">S</text>
<rect x="140" y="150" width="140" height="30" fill="#fff4e0" stroke="#b36b00" />
<text x="210" y="170" text-anchor="middle">Exponent (11 bits)</text>
<rect x="280" y="150" width="490" height="30" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="525" y="170" text-anchor="middle">Fraction (52 bits)</text>
<text x="125" y="200" text-anchor="middle" font-size="11">bit 63</text>
<text x="210" y="200" text-anchor="middle" font-size="11">bits 62..52</text>
<text x="525" y="200" text-anchor="middle" font-size="11">bits 51..0</text>
<text x="400" y="250" text-anchor="middle" font-size="12">Value (normalized) = (-1)^S x 1.Fraction x 2^(Exponent - Bias)</text>
</svg>

| Property | `REAL` (binary32) | `LREAL` (binary64) |
| --- | --- | --- |
| Total bits | 32 | 64 |
| Sign bits | 1 | 1 |
| Exponent bits | 8 | 11 |
| Fraction bits | 23 | 52 |
| Significand precision (including implicit leading 1) | 24 bits | 53 bits |
| Exponent bias | 127 | 1023 |
| Approx. decimal digits of precision | 6 to 7 | 15 to 16 |
| Largest finite value | about $3.4028\times10^{38}$ | about $1.7977\times10^{308}$ |
| Smallest positive normalized value | about $1.1755\times10^{-38}$ | about $2.2251\times10^{-308}$ |
| Smallest positive subnormal value | about $1.4013\times10^{-45}$ | about $4.9407\times10^{-324}$ |
| Machine epsilon ($2^{-23}$ and $2^{-52}$) | about $1.1921\times10^{-7}$ | about $2.2204\times10^{-16}$ |

#### Value formulas

For a **normalized** number (exponent field neither all zeros nor all ones):

$$x = (-1)^{s} \times \left(1 + \frac{f}{2^{p}}\right) \times 2^{\,e - B}$$

where $p$ is the number of fraction bits (23 or 52), $f$ is the integer value of the fraction field, $e$ is the integer value of the exponent field, and $B$ is the bias (127 or 1023).

For a **subnormal** number (exponent field all zeros, fraction nonzero):

$$x = (-1)^{s} \times \left(\frac{f}{2^{p}}\right) \times 2^{\,1 - B}$$

#### Special encodings

| Exponent field | Fraction field | Meaning |
| --- | --- | --- |
| All zeros | Zero | Signed zero (+0 or -0) |
| All zeros | Nonzero | Subnormal number |
| All ones | Zero | Infinity (+INF or -INF) |
| All ones | Nonzero | NaN (not a number) |
| Otherwise | Any | Normalized number |

**Example: decoding a `REAL`**

Bit pattern `16#41C80000`:

| Field | Bits | Value |
| --- | --- | --- |
| Sign | 0 | positive |
| Exponent | `1000_0011` | 131 |
| Fraction | `100_1000_0000_0000_0000_0000` | $f/2^{23} = 0.5 + 0.0625 = 0.5625$ |

$$x = (+1) \times (1 + 0.5625) \times 2^{131-127} = 1.5625 \times 16 = 25.0$$

**Output**

| Hex pattern | Decimal value |
| --- | --- |
| `16#00000000` | 0.0 |
| `16#3F800000` | 1.0 |
| `16#40000000` | 2.0 |
| `16#41C80000` | 25.0 |
| `16#C1C80000` | -25.0 |
| `16#7F800000` | +INF |
| `16#FF800000` | -INF |
| `16#7FC00000` | NaN (a quiet NaN) |

---

### Precision and Representation Error

#### Why 0.1 is inexact

A decimal fraction is exactly representable in binary floating point only if it is a sum of powers of two. The value 0.1 is not, so it is stored as the nearest representable number.

**Example**

| Type | Stored value of 0.1 (approximate) |
| --- | --- |
| `REAL` | 0.100000001490116... |
| `LREAL` | 0.100000000000000005551115... |

#### Relative and absolute error

The maximum relative rounding error for a single correctly rounded operation is half a unit in the last place, bounded by the unit roundoff $u = \epsilon / 2$:

$$\left|\frac{\hat{x} - x}{x}\right| \le u, \qquad u_{REAL} = 2^{-24} \approx 5.96\times10^{-8}, \qquad u_{LREAL} = 2^{-53} \approx 1.11\times10^{-16}$$

The spacing between adjacent representable numbers grows with magnitude. For a value $x$ in the binade $[2^{k}, 2^{k+1})$, the spacing is:

$$\Delta = 2^{\,k-p}$$

**Example: spacing in `REAL`**

| Magnitude near | Spacing between adjacent `REAL` values |
| --- | --- |
| 1.0 | about $1.19\times10^{-7}$ |
| 1,000 | about $6.1\times10^{-5}$ |
| 1,000,000 | about 0.0625 |
| 16,777,216 ($2^{24}$) | 2 (above this point, `REAL` cannot represent every integer) |

This means a `REAL` totalizer that accumulates small increments will eventually stop increasing, because adding a small value to a large accumulator rounds back to the same number.

**Example: totalizer stagnation**

```iecst
(* REAL totalizer adding 0.1 each scan *)
Total := Total + 0.1;
```

Once `Total` reaches roughly $2^{20}$ to $2^{21}$ (about one to two million), the spacing between adjacent `REAL` values (0.125 to 0.25) exceeds the increment of 0.1, so the addition no longer changes the value or advances erratically.

**Output**

| Accumulated total | Adjacent spacing | Effect of adding 0.1 |
| --- | --- | --- |
| 1,000 | about 0.00006 | Accumulates with small error |
| 100,000 | about 0.0078 | Accumulates with visible rounding |
| 1,048,576 | 0.125 | Increment is below half the spacing in many cases, so it is often lost |
| 16,777,216 | 2.0 | Increment is lost entirely |

**Mitigation.** Use `LREAL` for totalizers, accumulate in integer units (for example, hundredths or milliliters in a `DINT` or `LINT`), or use a two-level accumulator that carries a rolling remainder.

#### Significant digits

The number of reliable decimal digits is approximately:

$$d \approx p_{bits} \times \log_{10}(2)$$

- `REAL`: $24 \times 0.30103 \approx 7.22$ digits
- `LREAL`: $53 \times 0.30103 \approx 15.95$ digits

---

### Arithmetic Behavior

#### Non-associativity and order of operations

Floating-point addition is commutative but **not associative**. The order of operations can change the result.

$$(a + b) + c \ne a + (b + c) \quad \text{(in general)}$$

**Example**

With `REAL` values $a = 10^{8}$, $b = -10^{8}$, $c = 1$:

| Expression | Result |
| --- | --- |
| $(a + b) + c$ | 1.0 |
| $a + (b + c)$ | 0.0 (because $-10^{8} + 1$ rounds to $-10^{8}$) |

#### Catastrophic cancellation

Subtracting two nearly equal numbers loses significant digits, because the leading digits cancel and the remaining digits are dominated by earlier rounding error. Rearrange formulas or use a wider type where possible.

#### Absorption

Adding a very small number to a very large one leaves the large number unchanged (see the totalizer example above).

#### Division by zero and invalid operations

IEEE 754 defines non-signaling results for several invalid operations, but PLC runtimes may instead raise an error or fault the CPU. Behavior varies by platform.

| Operation | IEEE 754 default result | PLC behavior |
| --- | --- | --- |
| $x / 0.0$ ($x > 0$) | +INF | Platform dependent: may return INF, set an error flag, or fault |
| $0.0 / 0.0$ | NaN | Platform dependent |
| $\sqrt{-1}$ | NaN | Platform dependent |
| $\ln(0)$ | -INF | Platform dependent |
| Overflow beyond max finite | INF | Platform dependent |

[Inference] Many controllers set a math-error or overflow status bit and may keep the old value or produce INF or NaN. Always guard divisors and function domains, and check the vendor's math error handling documentation.

```iecst
IF ABS(Divisor) > 1.0E-9 THEN
    Quotient := Dividend / Divisor;
    DivOk    := TRUE;
ELSE
    Quotient := 0.0;
    DivOk    := FALSE;
END_IF
```

#### NaN and infinity propagation

NaN propagates through arithmetic: any operation with a NaN operand yields NaN. Comparisons involving NaN are false, including NaN = NaN. Once a NaN enters a PID loop or accumulator, it can persist and corrupt outputs. Check inputs and outputs with a validity test.

```iecst
(* Portable NaN/INF detection using self-comparison and range *)
IsNaN := NOT (X = X);                       (* TRUE only for NaN under IEEE 754 *)
IsInf := (X > 3.4E38) OR (X < -3.4E38);     (* REAL overflow range *)
IsBad := IsNaN OR IsInf;
```

Some compilers optimize or restrict `X = X`. Many platforms offer dedicated functions such as `IsNaN`, `IsFinite`, or a status flag. [Inference] Use the vendor's function when available.

#### Signed zero

IEEE 754 has both +0.0 and -0.0. They compare as equal but can differ in the sign of results such as $1/{+0}$ and $1/{-0}$.

---

### Comparing Floating-Point Values

Do not use `=` on the results of computations. Instead compare within a tolerance.

**Absolute tolerance** (when the expected magnitude is known):

$$|a - b| \le \varepsilon_{abs}$$

**Relative tolerance** (when magnitudes vary):

$$|a - b| \le \varepsilon_{rel} \cdot \max(|a|, |b|)$$

**Combined**

$$|a - b| \le \max\left(\varepsilon_{abs},\ \varepsilon_{rel} \cdot \max(|a|, |b|)\right)$$

```iecst
FUNCTION AlmostEqual : BOOL
VAR_INPUT
    A, B   : REAL;
    AbsTol : REAL := 1.0E-6;
    RelTol : REAL := 1.0E-5;
END_VAR
VAR
    Diff, Scale : REAL;
END_VAR

Diff  := ABS(A - B);
Scale := MAX(ABS(A), ABS(B));
AlmostEqual := Diff <= MAX(AbsTol, RelTol * Scale);
END_FUNCTION
```

**Example**

| A | B | `A = B` | `AlmostEqual` |
| --- | --- | --- | --- |
| 0.1 + 0.2 (computed as `REAL`) | 0.3 | may be FALSE | TRUE |
| 100.0 | 100.00001 | FALSE | TRUE (within `RelTol`) |
| 1.0 | 1.1 | FALSE | FALSE |

**Hysteresis for threshold logic.** For setpoint comparisons that drive outputs, use a deadband to prevent chatter when the measured value hovers around the threshold:

$$\text{ON when } x \ge T_{on}, \qquad \text{OFF when } x \le T_{off}, \qquad T_{on} > T_{off}$$



---

### Conversions

#### Integer to floating point

| Conversion | Exactness |
| --- | --- |
| `INT`, `UINT`, `SINT`, `USINT` to `REAL` | Exact (all values fit in 24 bits) |
| `DINT`, `UDINT` to `REAL` | Exact only if magnitude is at most $2^{24} = 16{,}777{,}216$. Otherwise rounded |
| `DINT`, `UDINT` to `LREAL` | Always exact |
| `LINT`, `ULINT` to `LREAL` | Exact only if magnitude is at most $2^{53}$ |

**Example**

`DINT` 16,777,217 to `REAL` yields 16,777,216.0 (the nearest representable value).

#### Floating point to integer

Conversion functions differ in how they treat the fractional part. IEC 61131-3 specifies `REAL_TO_INT` as **rounding to nearest** (with ties handled by the implementation, commonly round-half-to-even or round-half-away-from-zero). `TRUNC` truncates toward zero. Platforms differ, so test the behavior.

| Input | `TRUNC` | Round to nearest |
| --- | --- | --- |
| 2.4 | 2 | 2 |
| 2.5 | 2 | 2 or 3 (platform dependent) |
| 2.6 | 2 | 3 |
| -2.5 | -2 | -2 or -3 (platform dependent) |
| -2.6 | -2 | -3 |

If the floating-point value lies outside the target integer's range, the result is undefined or platform dependent (possible fault, saturation, or wrap). Range-check first:

```iecst
IF (X >= -32768.0) AND (X <= 32767.0) THEN
    Result := REAL_TO_INT(X);
    ConvOk := TRUE;
ELSE
    Result := SEL(X > 0.0, -32768, 32767);   (* saturate *)
    ConvOk := FALSE;
END_IF
```

#### `REAL` to `LREAL` and back

- `REAL` to `LREAL` is exact. However, the value is the *binary* approximation already stored, so 0.1 stored as a `REAL` becomes 0.10000000149011612 as an `LREAL`, not 0.1.
- `LREAL` to `REAL` rounds to the nearest `REAL` and can overflow to INF if the magnitude exceeds about $3.4\times10^{38}$.

#### Floating point to and from strings

String conversion functions (such as `REAL_TO_STRING`) may limit the displayed digits and may use locale or format rules. [Inference] The number of significant digits printed differs by vendor. Do not assume that converting to a string and back reproduces the identical bit pattern.

---

### Bit-Level Access and Data Exchange

A `REAL` occupies 4 bytes and an `LREAL` 8 bytes. When exchanged with other devices through registers or raw buffers, the sender and receiver must agree on:

1. **Format** (IEEE 754 binary32/binary64 versus a proprietary or legacy floating-point format)
2. **Byte order** within each 16-bit register
3. **Word order** across the registers that hold the value
4. **Scaling** (for devices that send scaled integers instead of floats)

#### Modbus example

A `REAL` is carried in two consecutive 16-bit holding registers. The protocol does not define the register order. Common arrangements for the value 25.0 (`16#41C80000`):

| Convention | First register | Second register |
| --- | --- | --- |
| High word first | `16#41C8` | `16#0000` |
| Low word first (word swap) | `16#0000` | `16#41C8` |
| Byte swap within words | `16#C841` | `16#0000` |
| Byte swap and word swap | `16#0000` | `16#C841` |

If a value read from a device is absurd (for example, $3.8\times10^{-41}$ or 1.2e+16), a byte or word order mismatch is the most likely cause.

```iecst
(* Build a REAL from two registers, high word first, using a union-like overlay or conversion function *)
Combined := SHL(WORD_TO_DWORD(RegHigh), 16) OR WORD_TO_DWORD(RegLow);
Value    := DWORD_TO_REAL_BITS(Combined);    (* reinterpret bits, not numeric conversion *)
```

`DWORD_TO_REAL_BITS` is a placeholder for the platform's bit-reinterpretation method. A numeric conversion such as `DWORD_TO_REAL` converts the integer value, which is **not** the same as reinterpreting the bits. Methods for reinterpretation include `UNION` types, pointer or `ADR` overlays, `MOVE` between differently typed variables (on some platforms), and dedicated functions. [Inference] The availability and syntax of bit-level reinterpretation vary by vendor.

**Example: bit reinterpretation versus numeric conversion**

For the `DWORD` `16#41C80000` (decimal 1,103,626,240):

| Operation | Result |
| --- | --- |
| Numeric conversion `DWORD_TO_REAL` | 1.10362624E9 |
| Bit reinterpretation as `REAL` | 25.0 |

---

### Vendor Implementation Notes

| Platform family | Floating-point types | Notes |
| --- | --- | --- |
| CODESYS-based, Beckhoff TwinCAT | `REAL`, `LREAL` | Follows IEC 61131-3. `LREAL` performance depends on the target CPU (hardware FPU or software emulation). |
| Siemens S7-1200/1500 | `Real`, `LReal` | `LReal` is supported on S7-1200 and S7-1500. Classic S7-300/400 provide `REAL` only (the 64-bit type is not natively available). |
| Rockwell Logix | `REAL`, `LREAL` (newer firmware) | `REAL` is the long-standing floating-point type. Verify `LREAL` availability for the controller family and firmware. |
| Rockwell legacy (SLC 500, MicroLogix, PLC-5) | `F` file (32-bit float) | MicroLogix and SLC 5/03 and above provide floating-point support. Older models do not. |
| Mitsubishi MELSEC | 32-bit single-precision and 64-bit double-precision in iQ-R/iQ-F and Q series (instruction dependent) | Floating-point instructions use separate mnemonics (for example, `E` prefix for 32-bit real). |
| Omron | `REAL`, `LREAL` (NJ/NX series) | CP/CJ series use floating-point instructions on word pairs. |

[Inference] On controllers without a hardware floating-point unit, floating-point math executes in software and can be significantly slower than integer math, which affects scan time. Measure on the target.

---

### Practical Applications

#### Analog scaling

Linear scaling maps a raw integer range to engineering units:

$$E = E_{lo} + \frac{(R - R_{lo})}{(R_{hi} - R_{lo})} \times (E_{hi} - E_{lo})$$

**Example**

Scale a raw 4-20 mA input (raw 0 to 27,648 on some Siemens analog modules; ranges vary by module) to 0.0 to 150.0 degrees C:

```iecst
Eng := INT_TO_REAL(Raw) * (150.0 / 27648.0);
```

**Output**

| Raw | Temperature (degrees C) |
| --- | --- |
| 0 | 0.0 |
| 6,912 | 37.5 |
| 13,824 | 75.0 |
| 20,736 | 112.5 |
| 27,648 | 150.0 |

Computing in `REAL` avoids the integer overflow problem of multiplying before dividing in 16-bit integers.

#### PID controllers

PID algorithms typically use `REAL` for the process value, setpoint, error, gains, and output. Considerations:

- Use `REAL` for integral accumulation but apply **anti-windup** clamping so the integral term does not grow unbounded.
- Guard against NaN and INF on inputs, and reset the integral and derivative states when a bad value is detected.
- Use `LREAL` where very long integration times with small error terms would stagnate a `REAL` accumulator.

```iecst
(* Clamped integral term *)
Integral := Integral + Ki * Error * Ts;
Integral := LIMIT(IntMin, Integral, IntMax);
```

#### Flow and energy totalization

Accumulate flow rate $Q$ over scan interval $T_s$:

$$V_{n} = V_{n-1} + Q \times T_s$$

For long runtimes use `LREAL`, or accumulate in scaled integers, to avoid the stagnation problem described earlier.

**Example**

Flow of 0.5 L/s sampled at 100 ms increments adds 0.05 L per scan. In a `REAL`, accumulation visibly degrades near a total of about 100,000 L to 1,000,000 L; in an `LREAL` it remains accurate for astronomically longer. Alternatively, use a `DINT` in units of 0.01 L and add 5 per scan.

#### Moving average and filtering

A first-order low-pass filter:

$$y_n = y_{n-1} + \alpha\,(x_n - y_{n-1}), \qquad 0 < \alpha \le 1$$

where $\alpha = T_s/(T_f + T_s)$ for filter time constant $T_f$ and sample time $T_s$.

#### Mathematical functions

IEC 61131-3 provides standard functions that operate on `REAL` and `LREAL`:

| Function | Description |
| --- | --- |
| `ABS`, `SQRT`, `LN`, `LOG`, `EXP`, `EXPT` | Absolute value, square root, natural log, base-10 log, exponential, power |
| `SIN`, `COS`, `TAN`, `ASIN`, `ACOS`, `ATAN` | Trigonometric functions (angles in radians) |
| `TRUNC` | Truncate toward zero |
| `LIMIT`, `MAX`, `MIN`, `SEL`, `MUX` | Selection and limiting |

Convert degrees to radians with:

$$\theta_{rad} = \theta_{deg} \times \frac{\pi}{180}$$

Define $\pi$ as a typed constant with enough digits for the type, for example `3.14159265358979` for `LREAL`. A `REAL` constant retains only about 7 digits.

---

### Choosing Between REAL and LREAL

```mermaid
flowchart TD
    A[Need a non-integer or very wide range value?] --> B{Can scaled integers work?}
    B -- Yes --> C[Use DINT or LINT with fixed scaling: exact and fast]
    B -- No --> D{Need more than about 7 digits or long accumulation?}
    D -- Yes --> E{Does target support LREAL and is speed acceptable?}
    E -- Yes --> F[Use LREAL]
    E -- No --> G[Use REAL with compensated or scaled accumulation]
    D -- No --> H[Use REAL]
    F --> I[Add NaN/INF checks and tolerance comparisons]
    G --> I
    H --> I
    C --> J[Document scale factor and units]
```

| Choose `REAL` when | Choose `LREAL` when |
| --- | --- |
| Typical process values, sensor readings, setpoints | Long-running totalizers and integrators |
| About 7 significant digits suffices | Wide dynamic range with high precision (for example, large and small magnitudes combined) |
| Memory or communication size matters | Scientific, geometric, or kinematic calculations needing high accuracy |
| The platform processes `REAL` natively and `LREAL` is slow or unavailable | Accumulated rounding error is a risk in iterative algorithms |
| Interfacing with devices that send 32-bit floats | Interfacing with devices that send 64-bit floats |

---

### Worked Example: Safe Scaling Function Block

**Problem.** Build a scaling block that converts a raw analog value to engineering units, rejects invalid values, and avoids NaN and INF propagation.

```iecst
FUNCTION_BLOCK FB_ScaleReal
VAR_INPUT
    Raw     : INT;
    RawLo   : INT   := 0;
    RawHi   : INT   := 27648;
    EngLo   : REAL  := 0.0;
    EngHi   : REAL  := 100.0;
    Clamp   : BOOL  := TRUE;
END_VAR
VAR_OUTPUT
    Eng     : REAL;
    Valid   : BOOL;
END_VAR
VAR
    Span    : REAL;
    Tmp     : REAL;
END_VAR

Span := INT_TO_REAL(RawHi - RawLo);

IF ABS(Span) < 1.0 THEN
    Eng   := EngLo;
    Valid := FALSE;           (* degenerate range *)
    RETURN;
END_IF

Tmp := EngLo + (INT_TO_REAL(Raw - RawLo) / Span) * (EngHi - EngLo);

IF Clamp THEN
    Tmp := LIMIT(MIN(EngLo, EngHi), Tmp, MAX(EngLo, EngHi));
END_IF

Eng   := Tmp;
Valid := TRUE;
END_FUNCTION_BLOCK
```

**Output**

With `RawLo = 0`, `RawHi = 27648`, `EngLo = 0.0`, `EngHi = 100.0`, `Clamp = TRUE`:

| Raw | Eng | Valid |
| --- | --- | --- |
| 0 | 0.0 | TRUE |
| 13,824 | 50.0 | TRUE |
| 27,648 | 100.0 | TRUE |
| 29,000 (over-range) | 100.0 (clamped) | TRUE |
| -500 (under-range) | 0.0 (clamped) | TRUE |

The subtraction `Raw - RawLo` is computed in `INT` here. For ranges whose differences exceed 32,767, widen the operands to `DINT` first.

---

### Testing Strategies

1. **Boundary values:** 0.0, -0.0, the smallest normalized value, the largest finite value, and values just beyond range.
2. **Special values:** inject NaN and INF (using bit patterns where the platform allows) and confirm the logic rejects them.
3. **Rounding cases:** 2.5, 3.5, -2.5, and values like 0.1 + 0.2, to confirm the conversion and comparison behavior of the target.
4. **Long-run accumulation:** simulate millions of scans with a small increment to confirm the totalizer does not stagnate.
5. **Interface tests:** send known values such as 25.0 (`16#41C80000`) and 1.0 (`16#3F800000`) across the communication link and verify byte and word order on both sides.
6. **Performance:** measure scan time with realistic floating-point workloads, especially on controllers without a hardware FPU.

---

### Common Pitfalls

- Using `=` to compare computed floating-point values.
- Accumulating small increments in a `REAL` totalizer until stagnation.
- Assuming 0.1, 0.2, and similar decimal fractions are exact.
- Dividing without guarding for zero, or passing out-of-domain values to `SQRT`, `LN`, or `ASIN`.
- Allowing NaN or INF to enter a PID loop, accumulator, or output scaling.
- Converting a floating-point value to an integer without a range check, or without knowing whether the platform rounds or truncates.
- Confusing numeric conversion (`DWORD_TO_REAL`) with bit reinterpretation when reading floats from raw registers.
- Mismatching byte order or word order with external devices.
- Converting `DINT` values above $2^{24}$ to `REAL` and expecting exactness.
- Assuming `LREAL` is available and fast on every controller.
- Using single-precision constants (such as a 7-digit value of $\pi$) in calculations that need higher precision.
- Subtracting nearly equal values and trusting the low-order digits of the result.
- Displaying more digits on an HMI than the type supports, which gives a false impression of accuracy.

---

### Best Practices Checklist

- Use `REAL` for general process values and `LREAL` for long accumulations and high-precision math, or use scaled integers where exactness is required.
- Compare with tolerances, and use hysteresis for threshold-driven outputs.
- Guard divisors and function domains, and validate results with NaN and INF checks.
- Clamp or limit integrators, and reset states when invalid values are detected.
- Range-check before converting to integer types, and know the rounding behavior of the target's conversion functions.
- Document the byte order, word order, units, and scaling for every floating-point interface.
- Test known bit patterns (for example, `16#3F800000` for 1.0) when commissioning communications.
- Perform multiplication and scaling in floating point (or a wide integer) to avoid intermediate integer overflow.
- Limit displayed digits to the meaningful precision of the data.
- Verify floating-point support, special-value handling, and performance in the manufacturer's documentation, since these vary by vendor, model, and firmware.

---

**Conclusion**

`REAL` and `LREAL` give PLC programs access to fractional values and a very large dynamic range through IEEE 754 single and double precision formats. That power comes with finite precision, rounding error, special values, and subtle behaviors such as absorption, cancellation, and non-associative arithmetic. Reliable use depends on choosing the right width, comparing with tolerances, guarding against invalid operations, converting carefully to and from integers, and agreeing on binary layout when exchanging data with other devices. Because support for `LREAL`, math error handling, rounding conventions, and performance differ across platforms, each application should be validated on the target controller.

**Related Topics**

- IEEE 754 floating-point standard and rounding modes
- Signed and unsigned integer types
- Bit, byte, word, and double word memory units
- Endianness and word order in Modbus and industrial Ethernet
- Analog input scaling and normalization (`NORM_X`, `SCALE_X` style blocks)
- PID control algorithms and anti-windup
- Fixed-point arithmetic and scaled integers
- Math instructions and error flags
- Unions, pointers, and bit-level data reinterpretation
- Numerical stability and accumulation techniques (Kahan summation)
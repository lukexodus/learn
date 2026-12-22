## Floating Point Representation


### Overview

Integers cannot represent fractions, and fixed-point scaling limits both range and resolution. **Floating point** representation solves this by storing a number in a form similar to scientific notation: a **sign**, a **significand** (mantissa) holding the significant digits, and an **exponent** that scales the value by a power of the base. The "point" can float, so one format covers very small and very large magnitudes with roughly constant *relative* precision.

In PLC work, floating point appears in:

- **Process values** such as temperature, pressure, flow, and level held as `REAL` engineering units.
- **Analog scaling** from raw counts to engineering units.
- **PID and control math**, including gains, integral sums, and filter coefficients.
- **Motion and kinematics**, including velocity, acceleration, and coordinate transforms.
- **Totalizers and energy calculations**, where accumulated values grow large.
- **Fieldbus and Modbus data**, where 32-bit floats are sent across two 16-bit registers.
- **HMI and SCADA tags**, which usually exchange values as `REAL`.

**Key Points**

- IEC 61131-3 defines `REAL` (32-bit) and `LREAL` (64-bit). Most platforms implement them with **IEEE 754** binary formats (binary32 and binary64), although some legacy or low-end controllers use other formats.
- A floating-point value is stored as $(-1)^{s} \times \text{significand} \times 2^{\text{exponent}}$, and the stored bits are divided into sign, biased exponent, and fraction fields.
- Most decimal fractions, such as 0.1, **cannot be represented exactly** in binary floating point, so results carry small rounding errors.
- Precision is **relative**: a 32-bit `REAL` has about 7 significant decimal digits, and the spacing between representable values grows with magnitude.
- **Never compare floating-point values for exact equality** in control logic. Use a tolerance or a range comparison.
- Special values (**infinity, NaN, subnormals, signed zero**) exist and must be handled in robust programs.
- A bit pattern read in the wrong type or word order gives meaningless numbers with no error flag. Confirm data types, byte order, and word order in the device documentation.
- Behavior of arithmetic, rounding, exception handling, and conversion instructions varies by platform. Verify in the vendor documentation.

---

### Scientific Notation and the Floating-Point Idea

A decimal number in scientific notation has the form:

$$x = \pm\, m \times 10^{e}, \qquad 1 \le m < 10$$

Binary floating point uses the same idea with base 2:

$$x = (-1)^{s} \times m \times 2^{e}, \qquad 1 \le m < 2 \ \text{(normalized)}$$

**Example**

Write 6.5 in normalized binary scientific notation.

**Output**

- 6.5 = `110.1` in binary ($4 + 2 + 0.5$)
- Shift the point two places left: `1.101` $\times 2^{2}$
- Significand $m = 1.101_2 = 1.625$, exponent $e = 2$
- Check: $1.625 \times 4 = 6.5$ ✔

Because a normalized binary significand always starts with `1`, that leading bit does not need to be stored. It is the **implied (hidden) bit**, which gives one extra bit of precision for free.

---

### Fixed Point vs. Floating Point

| Attribute | Fixed point (scaled integer) | Floating point |
| --- | --- | --- |
| Representation | Integer with an implied scale factor | Sign, exponent, significand |
| Resolution | Constant across the range | Proportional to magnitude (relative) |
| Range | Limited by integer width | Very large, set by the exponent |
| Exactness | Exact for multiples of the scale step | Approximate for most decimal fractions |
| Speed on simple CPUs | Fast | Can be slower without a floating-point unit (FPU) |
| Overflow behavior | Wraps or saturates at integer limits | Overflows to infinity |
| Typical PLC use | Counts, positions, money-like values, legacy data | Engineering units, control math, scientific calculations |

**Example**

A temperature of 23.45 °C stored as fixed point with a scale of 0.01 °C per count is the integer 2345, and it is exact. Stored as a 32-bit `REAL`, 23.45 is held as approximately `23.4500007629...`, because 0.45 has no exact binary form.

---

### IEEE 754 Binary Formats

The IEEE 754 standard defines several interchange formats. PLCs mainly use two.

| Property | binary32 (`REAL`) | binary64 (`LREAL`) |
| --- | --- | --- |
| Total bits | 32 | 64 |
| Sign bits | 1 | 1 |
| Exponent bits | 8 | 11 |
| Fraction (stored significand) bits | 23 | 52 |
| Significand precision (with hidden bit) | 24 bits | 53 bits |
| Exponent bias | 127 | 1023 |
| Normalized exponent range (unbiased) | −126 to +127 | −1022 to +1023 |
| Largest finite value | about $3.4028 \times 10^{38}$ | about $1.7977 \times 10^{308}$ |
| Smallest positive normal | about $1.1755 \times 10^{-38}$ | about $2.2251 \times 10^{-308}$ |
| Smallest positive subnormal | about $1.4013 \times 10^{-45}$ | about $4.9407 \times 10^{-324}$ |
| Machine epsilon ($2^{-23}$ or $2^{-52}$) | about $1.1921 \times 10^{-7}$ | about $2.2204 \times 10^{-16}$ |
| Decimal digits of precision | about 7 (6 to 9 depending on use) | about 15 to 17 |

IEEE 754 also defines binary16 (half precision, 16-bit) and binary128, and some drives, analog modules, and fieldbus profiles use 16-bit floats or other proprietary formats. Confirm the format in the device documentation.

#### Bit Layout of a 32-bit `REAL`

| Field | Bit positions | Width | Role |
| --- | --- | --- | --- |
| Sign (S) | 31 | 1 | 0 = positive, 1 = negative |
| Exponent (E) | 30 to 23 | 8 | Biased exponent |
| Fraction (F) | 22 to 0 | 23 | Fractional part of the significand |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 250" width="700" height="250" font-family="Arial, sans-serif" font-size="13">
<rect width="700" height="250" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">IEEE 754 binary32 Field Layout (svg_diagram)</text>
<g stroke="#333333" stroke-width="1.5">
<rect x="40" y="60" width="50" height="46" fill="#ffebee" />
<rect x="90" y="60" width="200" height="46" fill="#fff8e1" />
<rect x="290" y="60" width="370" height="46" fill="#e3f2fd" />
</g>
<g font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">
<text x="65" y="89">S</text>
<text x="190" y="89">Exponent (8 bits)</text>
<text x="475" y="89">Fraction (23 bits)</text>
</g>
<g font-size="12" text-anchor="middle" fill="#333333">
<text x="65" y="52">bit 31</text>
<text x="190" y="52">bits 30 to 23</text>
<text x="475" y="52">bits 22 to 0</text>
<text x="65" y="126">1 bit</text>
<text x="190" y="126">bias = 127</text>
<text x="475" y="126">hidden leading 1 is not stored</text>
</g>
<text x="350" y="170" text-anchor="middle" font-size="14" fill="#111111">value = (−1)^S × (1 + F / 2^23) × 2^(E − 127) (normalized, 0 &lt; E &lt; 255)</text>
<text x="350" y="200" text-anchor="middle" font-size="12" fill="#333333">E = 0 encodes zero and subnormals; E = 255 encodes infinity and NaN</text>
<text x="350" y="224" text-anchor="middle" font-size="12" fill="#333333">Example: 16#41C80000 = 25.0</text>
</svg>

#### Value Formulas

For a 32-bit `REAL` with sign $s$, biased exponent $e$ (0 to 255), and fraction integer $f$ (0 to $2^{23}-1$):

| Case | Condition | Value |
| --- | --- | --- |
| Normalized | $0 < e < 255$ | $(-1)^{s} \times \left(1 + \dfrac{f}{2^{23}}\right) \times 2^{\,e-127}$ |
| Subnormal | $e = 0,\ f \ne 0$ | $(-1)^{s} \times \dfrac{f}{2^{23}} \times 2^{-126}$ |
| Zero | $e = 0,\ f = 0$ | $\pm 0$ |
| Infinity | $e = 255,\ f = 0$ | $\pm\infty$ |
| NaN (not a number) | $e = 255,\ f \ne 0$ | NaN |

For 64-bit `LREAL`, replace 23 with 52, 127 with 1023, and the maximum exponent code 255 with 2047.

The **bias** avoids the need for a separate sign on the exponent: the stored value is the true exponent plus 127, so exponents from −126 to +127 map to stored values 1 to 254.

---

### Encoding a Decimal Number as a 32-bit `REAL`

**Procedure**

1. Determine the sign bit.
2. Convert the absolute value to binary (integer and fractional parts).
3. Normalize to the form `1.xxxx` $\times 2^{e}$.
4. Compute the biased exponent: $E = e + 127$.
5. Write the fraction bits (the digits after the leading 1), padded or rounded to 23 bits.
6. Assemble the 32 bits and convert to hexadecimal.

**Example**

Encode −12.375 as a 32-bit `REAL`.

**Output**

- Sign: negative, so S = 1.
- Binary of 12.375: integer 12 = `1100`, fraction 0.375 = `.011` ($0.25 + 0.125$), so `1100.011`.
- Normalize: `1.100011` $\times 2^{3}$, so $e = 3$.
- Biased exponent: $E = 3 + 127 = 130$ = `1000 0010`.
- Fraction (23 bits): `10001100000000000000000`.
- Bits: `1 10000010 10001100000000000000000`.
- Regroup in nibbles: `1100 0001 0100 0110 0000 0000 0000 0000` = `16#C1460000`.

**Check by decoding:** $-(1 + 0.5 + 0.0625 + 0.03125) \times 2^{3} = -1.59375 \times 8 = -12.75$? Recompute the fraction: bits `100011` after the point give $1/2 + 1/32 + 1/64 = 0.546875$, so the significand is $1.546875$ and $1.546875 \times 8 = 12.375$. ✔ The value is −12.375.

#### Decoding a 32-bit `REAL`

**Example**

Decode `16#42F6E979`.

**Output**

- Binary: `0100 0010 1111 0110 1110 1001 0111 1001`
- Sign = 0 (positive)
- Exponent field = `10000101` = 133, so the true exponent is $133 - 127 = 6$
- Fraction = `11101101110100101111001`, which is approximately $0.9289$ as a fraction ($f = 7{,}793{,}017$, and $7793017 / 8388608 \approx 0.92900$)
- Value $\approx (1 + 0.92900) \times 2^{6} = 1.92900 \times 64 \approx 123.456$

The value is approximately 123.456, which is the nearest `REAL` to that decimal number.

**Example**

Decode `16#3F800000` and `16#C0000000`.

**Output**

- `16#3F800000`: sign 0, exponent `01111111` = 127 → $e = 0$, fraction 0 → $1.0 \times 2^{0} = 1.0$.
- `16#C0000000`: sign 1, exponent `10000000` = 128 → $e = 1$, fraction 0 → $-1.0 \times 2^{1} = -2.0$.

#### Common `REAL` Bit Patterns

| Value | Hex (`REAL`) |
| --- | --- |
| +0.0 | `16#00000000` |
| −0.0 | `16#80000000` |
| 0.5 | `16#3F000000` |
| 1.0 | `16#3F800000` |
| 2.0 | `16#40000000` |
| 10.0 | `16#41200000` |
| 100.0 | `16#42C80000` |
| −1.0 | `16#BF800000` |
| +Infinity | `16#7F800000` |
| −Infinity | `16#FF800000` |
| Quiet NaN (typical) | `16#7FC00000` |

A quick recognition aid: `16#3F80xxxx` values sit near 1, `16#41xxxxxx` near 8 to 32, and `16#42xxxxxx` near 32 to 128 in magnitude. Patterns starting `16#7F8` or `16#FF8` signal infinity or NaN, which usually means a calculation or communication fault.

```mermaid
flowchart TD
    A["Decimal value x"] --> B["Record sign bit S"]
    B --> C["Convert |x| to binary"]
    C --> D["Normalize to 1.fraction times 2^e"]
    D --> E["Biased exponent E = e + 127"]
    E --> F["Round fraction to 23 bits"]
    F --> G["Assemble S, E, F into 32 bits"]
    G --> H["Write as 8 hex digits"]
```

---

### Special Values

#### Zero and Signed Zero

IEEE 754 has both **+0** and **−0**. They compare as equal (`0.0 = -0.0` is TRUE), but they differ in sign-sensitive operations such as $1/(+0) = +\infty$ and $1/(-0) = -\infty$ on platforms that follow the standard.

#### Infinity

An overflow (a result too large for the format) or a division of a nonzero number by zero produces $\pm\infty$ on IEEE-conforming platforms. Arithmetic with infinity follows rules: $\infty + 1 = \infty$, but $\infty - \infty$ is NaN.

#### NaN (Not a Number)

NaN represents an undefined or invalid result, such as $0/0$, $\sqrt{-1}$, or $\infty - \infty$. Key properties:

- **NaN propagates**: any arithmetic involving NaN generally gives NaN.
- **NaN is not equal to anything, including itself.** A comparison such as `x = x` can be FALSE when `x` is NaN, and ordered comparisons (`<`, `>`) return FALSE.
- A NaN stored in a PID integral term or a totalizer can **poison all later results** until reset.

**Example**

A flow calculation divides by a differential-pressure value that is momentarily 0.

**Output**

- $\text{Flow} = K \times \sqrt{\Delta P} / \rho$ with $\rho = 0$ gives $+\infty$, or NaN if $\Delta P$ is also 0.
- If that value feeds an integrator, the accumulated total becomes infinity or NaN and stays there.
- Validate denominators before dividing, and check results for validity before using them.

[Unverified] Whether a floating-point division by zero returns infinity, returns NaN, raises a controller fault, or sets a status flag depends on the PLC platform, configuration, and instruction. Test and read the documentation.

#### Subnormal (Denormal) Numbers

When the exponent field is 0 and the fraction is nonzero, the hidden bit is 0 and the exponent is fixed at −126. This allows values between zero and the smallest normal number, with **reduced precision** ("gradual underflow"). Some processors handle subnormals slowly or flush them to zero, and the behavior varies.

#### Summary of Exceptional Results

| Operation | Typical IEEE 754 result |
| --- | --- |
| $x / 0$ ($x \ne 0$) | $\pm\infty$ |
| $0 / 0$ | NaN |
| $\sqrt{x}$ for $x < 0$ | NaN |
| $\log(x)$ for $x \le 0$ | $-\infty$ at 0, NaN for negative $x$ |
| Result too large | $\pm\infty$ |
| Result too small | Subnormal, or 0 |
| $\infty - \infty$ | NaN |

---

### Precision, Range, and Spacing

#### Relative Precision

A 24-bit significand (23 stored bits plus the hidden bit) gives a **relative spacing** between adjacent representable values of between $2^{-24}$ and $2^{-23}$, roughly:

$$\frac{\Delta x}{x} \approx 6 \times 10^{-8} \text{ to } 1.2 \times 10^{-7}$$

The absolute gap between neighbors (the **unit in the last place**, ULP) for a normalized `REAL` with exponent $e$ is:

$$\text{ULP} = 2^{\,e-23}$$

| Magnitude range | Exponent $e$ | ULP (gap to next `REAL`) |
| --- | --- | --- |
| 1 to 2 | 0 | $2^{-23} \approx 1.19 \times 10^{-7}$ |
| 1,024 to 2,048 | 10 | $2^{-13} \approx 1.22 \times 10^{-4}$ |
| 65,536 to 131,072 | 16 | $2^{-7} = 0.0078125$ |
| 8,388,608 to 16,777,216 | 23 | 1 |
| 16,777,216 to 33,554,432 | 24 | 2 |

**Consecutive integers are exactly representable in a `REAL` only up to $2^{24} = 16{,}777{,}216$.** Above that, the gap between neighbors is 2 or more, so not every integer is available.

**Example**

Add 1.0 to 16,777,216.0 in 32-bit `REAL` arithmetic.

**Output**

- The exact sum is 16,777,217, which lies between the representable neighbors 16,777,216 and 16,777,218.
- Round-to-nearest-even selects 16,777,216, so the sum equals the original value, and the increment is **lost**.
- A `REAL` totalizer that adds small increments to a large accumulator stops growing once the increment falls below about half an ULP of the total.

#### Impact on Totalizers

**Example**

A flow totalizer adds 0.05 m³ per scan to a `REAL` accumulator.

**Output**

- The increment is lost when it falls below half the ULP of the accumulated total.
- At a total of about 524,288 (which is $2^{19}$), the ULP is $2^{19-23} = 2^{-4} = 0.0625$, and half of that is 0.03125.
- Increments of 0.05 still register (with rounding error), but once the total passes about 1,048,576 ($2^{20}$) the ULP is 0.125, half-ULP is 0.0625, and increments of 0.05 are **rounded away completely**.
- The totalizer stalls near 1,048,576 m³ even though flow continues.

Remedies include using `LREAL`, splitting the total into an integer part (`DINT` or `LINT`) and a fractional remainder, resetting periodically, or accumulating in a scaled integer.

#### Decimal Digits of Precision

| Format | Guaranteed decimal digits (decimal → binary → decimal) | Digits needed to uniquely identify a value (binary → decimal → binary) |
| --- | --- | --- |
| binary32 | 6 | 9 |
| binary64 | 15 | 17 |

The practical rule is that a `REAL` is reliable to about **6 or 7 significant digits**. A pressure of 1013.25 mbar is within reach, but a value such as 123,456,789 is not exactly representable.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 280" width="680" height="280" font-family="Arial, sans-serif" font-size="13">
<rect width="680" height="280" fill="#ffffff" />
<text x="340" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Spacing of Representable REAL Values Grows with Magnitude (svg_diagram)</text>
<line x1="40" y1="90" x2="640" y2="90" stroke="#333333" stroke-width="2" />
<text x="40" y="70" font-weight="bold" fill="#2e7d32">Near 1.0 (gap about 1.2e-7)</text>
<g stroke="#2e7d32" stroke-width="2">
<line x1="60" y1="80" x2="60" y2="100" /><line x1="72" y1="80" x2="72" y2="100" /><line x1="84" y1="80" x2="84" y2="100" />
<line x1="96" y1="80" x2="96" y2="100" /><line x1="108" y1="80" x2="108" y2="100" /><line x1="120" y1="80" x2="120" y2="100" />
<line x1="132" y1="80" x2="132" y2="100" /><line x1="144" y1="80" x2="144" y2="100" /><line x1="156" y1="80" x2="156" y2="100" />
</g>
<line x1="40" y1="190" x2="640" y2="190" stroke="#333333" stroke-width="2" />
<text x="40" y="170" font-weight="bold" fill="#c62828">Near 16,777,216 (gap 2)</text>
<g stroke="#c62828" stroke-width="2">
<line x1="60" y1="180" x2="60" y2="200" /><line x1="140" y1="180" x2="140" y2="200" /><line x1="220" y1="180" x2="220" y2="200" />
<line x1="300" y1="180" x2="300" y2="200" /><line x1="380" y1="180" x2="380" y2="200" />
</g>
<text x="340" y="236" text-anchor="middle" fill="#333333">Each binade [2^e, 2^(e+1)) holds the same count of values (2^23), so the gap doubles with each increase in e</text>
<text x="340" y="258" text-anchor="middle" font-size="12" fill="#333333">Tick marks are schematic, not to scale</text>
</svg>

---

### Rounding and Error

#### Rounding Modes

IEEE 754 defines four rounding directions. The default is **round to nearest, ties to even**.

| Mode | Behavior |
| --- | --- |
| Round to nearest, ties to even (default) | Chooses the closest representable value, and picks the even least-significant bit in a tie |
| Round toward zero (truncate) | Discards excess bits |
| Round toward +∞ | Always rounds up |
| Round toward −∞ | Always rounds down |

PLC runtimes normally use the default mode and do not expose the others.

#### Representation Error

A decimal fraction is exactly representable in binary only if its denominator (in lowest terms) is a power of 2. So 0.5, 0.25, and 0.125 are exact, while 0.1, 0.2, 0.3, and 0.45 are not.

**Example**

Represent 0.1 as a 32-bit `REAL`.

**Output**

- $0.1 = 1.6 \times 2^{-4}$, so $e = -4$ and $E = 123$ = `01111011`.
- The fraction of 1.6 is 0.6, which in binary is the repeating pattern `0.1001 1001 1001...`.
- Rounded to 23 bits, the fraction is `10011001100110011001101`, giving `16#3DCCCCCD`.
- The stored value is $0.100000001490116...$, a relative error near $1.5 \times 10^{-8}$.

In a 64-bit `LREAL`, 0.1 is stored as `16#3FB999999999999A`, which is about $0.1000000000000000055511...$.

#### Accumulated Error

Each operation adds a rounding error of up to half an ULP. Repeated operations accumulate error, which grows with the number of operations and with cancellation.

**Example**

Add 0.1 ten times in `REAL` arithmetic.

**Output**

- The exact result would be 1.0.
- Each addition rounds, so the final value is typically close to, but not necessarily exactly, 1.0 (for example, `1.0000001`). The exact outcome depends on the platform's arithmetic.
- A test such as `Sum = 1.0` can therefore fail even though the logic is correct.

#### Catastrophic Cancellation

Subtracting two nearly equal numbers cancels the leading digits and leaves a result dominated by rounding error.

**Example**

Compute $1{,}000{,}000.1 - 1{,}000{,}000.0$ in `REAL` arithmetic.

**Output**

- Near $10^6$, the ULP is $2^{19-23} = 0.0625$, so 1,000,000.1 is stored as 1,000,000.125.
- The difference is 0.125 instead of 0.1, a 25 percent error.
- The remedy is to keep differences small by design (for example, measure deviations from a reference), or use `LREAL`.

#### Absorption and Order of Operations

Floating-point addition is **not associative**: $(a + b) + c$ can differ from $a + (b + c)$.

**Example**

Let $a = 1{,}000{,}000$, $b = -1{,}000{,}000$, and $c = 0.03125$ in `REAL`.

**Output**

- $(a + b) + c = 0 + 0.03125 = 0.03125$.
- If $c$ is first added to a large partial sum that absorbs it, the small value can disappear. For example, $a + c$ at $10^6$ (ULP 0.0625) rounds to 1,000,000.0 by ties-to-even (since 0.03125 is exactly half a ULP), and then adding $b$ gives 0.

Summing many values is more accurate if the smallest magnitudes are added first, or if a compensated (Kahan) summation is used.

```mermaid
flowchart TD
    A["Floating-point result looks wrong"] --> B{"Exact equality test failing?"}
    B -->|Yes| C["Use tolerance: ABS(a - b) less than epsilon"]
    B -->|No| D{"Value stuck or not growing?"}
    D -->|Yes| E["Absorption: increment below half ULP, use LREAL or integer accumulation"]
    D -->|No| F{"Value is NaN or Infinity?"}
    F -->|Yes| G["Check divisions, square roots, logarithms, and uninitialized or scrambled data"]
    F -->|No| H{"Value huge, tiny, or garbled?"}
    H -->|Yes| I["Check byte order, word order, and data type"]
    H -->|No| J["Check scaling, units, and rounding accumulation"]
```

---

### Comparing Floating-Point Values

Direct equality is unreliable because small rounding differences are normal.

#### Absolute Tolerance

$$|a - b| < \varepsilon$$

Suitable when the expected magnitude is known (for example, comparing a temperature to a setpoint within 0.01 °C).

#### Relative Tolerance

$$|a - b| \le \varepsilon \cdot \max(|a|, |b|)$$

Suitable when magnitudes vary widely.

#### Combined Tolerance

$$|a - b| \le \max\left(\varepsilon_{abs},\ \varepsilon_{rel}\cdot\max(|a|,|b|)\right)$$

This handles comparisons near zero (where relative tolerance fails) and for large values.

```iecst
(* Floating-point comparison helpers *)
FUNCTION NearlyEqual : BOOL
VAR_INPUT
    A       : REAL;
    B       : REAL;
    AbsTol  : REAL;    (* for example 0.001 *)
    RelTol  : REAL;    (* for example 0.0001 *)
END_VAR
VAR
    Diff    : REAL;
    Limit   : REAL;
END_VAR

Diff  := ABS(A - B);
Limit := MAX(AbsTol, RelTol * MAX(ABS(A), ABS(B)));
NearlyEqual := Diff <= Limit;
END_FUNCTION
```

#### Comparing in Control Logic

- Use `>=` and `<=` for threshold detection and add **hysteresis** (a deadband) so that noise and rounding do not cause chatter.
- Avoid `=` and `<>` on `REAL` values wherever a range test works.
- A `REAL` that accumulates (a ramp, a timer-like integrator) should be tested with `>=` against its limit, never `=`.

```iecst
(* Hysteresis threshold on a REAL process value *)
IF Level >= HighOn THEN
    HighAlarm := TRUE;
ELSIF Level <= HighOff THEN       (* HighOff is lower than HighOn *)
    HighAlarm := FALSE;
END_IF;
```

---

### Converting Between Integers and `REAL`

#### Integer to `REAL`

- `INT` (16-bit) converts to `REAL` **exactly**, because 16 bits fit within the 24-bit significand.
- `DINT` (32-bit) converts exactly only if the magnitude is at most $2^{24} = 16{,}777{,}216$. Larger values are **rounded**.

**Example**

Convert the `DINT` value 123,456,789 to `REAL`.

**Output**

- Magnitude exceeds $2^{24}$, so the ULP at this scale is 8 (the value lies between $2^{26}$ and $2^{27}$, so $e = 26$ and ULP $= 2^{3} = 8$).
- The nearest `REAL` is 123,456,792, an error of 3.

#### `REAL` to Integer

Conversion to an integer requires a rounding rule, and platforms differ.

| Operation | Example input | Result |
| --- | --- | --- |
| Truncate toward zero (`TRUNC`) | 2.9 | 2 |
| Truncate toward zero | −2.9 | −2 |
| Round to nearest (common `REAL_TO_INT`) | 2.5 | 2 or 3, depending on platform |
| Round half away from zero | 2.5 | 3 |
| Round to nearest even ("banker's rounding") | 2.5 | 2 |
| Floor | −2.1 | −3 |
| Ceiling | −2.1 | −2 |

[Unverified] IEC 61131-3 `REAL_TO_INT` is specified to round to nearest, but the behavior for exactly half values (2.5) and for out-of-range inputs is implementation dependent. Some platforms use `TRUNC` semantics for the plain conversion. Test with 2.5, −2.5, and out-of-range values.

**Example**

A scaled analog value is 49.999996 in a `REAL`, and the program converts it to an integer percentage.

**Output**

- Truncation gives 49, while rounding gives 50. A representation error of $4 \times 10^{-6}$ has changed the integer result by one unit.
- Decide on the rounding rule explicitly, and add 0.5 before truncation for positive values if round-half-up is intended.

#### Range Check Before Converting

A `REAL` greater than 32,767 or less than −32,768 cannot become an `INT`. The result may saturate, wrap, produce a fault, or be undefined.

```iecst
(* Safe REAL to INT conversion with rounding and range limiting *)
FUNCTION RealToIntSafe : INT
VAR_INPUT
    X : REAL;
END_VAR
VAR
    Y : REAL;
END_VAR

IF X <> X THEN                       (* NaN test: NaN is not equal to itself *)
    RealToIntSafe := 0;
ELSE
    Y := LIMIT(-32768.0, X, 32767.0);
    IF Y >= 0.0 THEN
        RealToIntSafe := REAL_TO_INT(Y + 0.5);
    ELSE
        RealToIntSafe := REAL_TO_INT(Y - 0.5);
    END_IF;
END_IF;
END_FUNCTION
```

[Unverified] The `X <> X` NaN test works on IEEE-conforming runtimes, but some compilers or controllers optimize it away or raise a fault. Check for a dedicated function such as `IS_NAN` in the platform library.

---

### Analog Scaling with Floating Point

The linear scaling formula converts a raw count to engineering units:

$$EU = EU_{min} + \frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}} \times (EU_{max} - EU_{min})$$

**Example**

A 4–20 mA transmitter spans 0 to 250 °C, and the module reports raw counts 6,400 to 32,000 (typical for some vendors, but module specific). The raw value read is 21,200.

**Output**

- Fraction: $\dfrac{21200 - 6400}{32000 - 6400} = \dfrac{14800}{25600} = 0.578125$
- Temperature: $0 + 0.578125 \times 250 = 144.53125\ °\text{C}$
- The fraction $0.578125 = 37/64$ is exactly representable, so this particular result is exact in `REAL`. Most other raw values give a rounded result.

```iecst
(* Linear scaling of a raw INT count to REAL engineering units *)
FUNCTION ScaleToEU : REAL
VAR_INPUT
    Raw    : INT;
    RawMin : INT;
    RawMax : INT;
    EuMin  : REAL;
    EuMax  : REAL;
END_VAR
VAR
    Span   : REAL;
END_VAR

Span := INT_TO_REAL(RawMax - RawMin);
IF Span = 0.0 THEN
    ScaleToEU := EuMin;               (* guard against division by zero *)
ELSE
    ScaleToEU := EuMin + (INT_TO_REAL(Raw - RawMin) / Span) * (EuMax - EuMin);
END_IF;
END_FUNCTION
```

#### Order of Operations in Scaling

Multiply-then-divide versus divide-then-multiply produces slightly different rounding. In integer math the order matters greatly because of truncation, but in `REAL` math the effect is small and the main concern is intermediate overflow or loss of precision. Convert to `REAL` first, and then do the arithmetic.

#### Fixed-Point Alternative

When exactness or deterministic cost matters, scaled integers give predictable results.

**Example**

Hold a temperature in hundredths of a degree as a `DINT`: 144.53 °C becomes 14453. Arithmetic is exact, and conversion to a displayed value is a single division by 100.0.

---

### Floating Point in Communications

#### Modbus and Two-Register Floats

A Modbus register holds 16 bits. A 32-bit `REAL` occupies two consecutive registers. The Modbus standard fixes big-endian byte order within a register, but the **order of the two words** and the byte order within them vary by device.

| Name (common convention) | Byte order sent | Register N | Register N+1 | For 25.0 (`16#41C80000`) |
| --- | --- | --- | --- | --- |
| Big-endian (ABCD) | A B C D | `16#41C8` | `16#0000` | `41C8`, `0000` |
| Word-swapped (CDAB) | C D A B | `16#0000` | `16#41C8` | `0000`, `41C8` |
| Byte-swapped (BADC) | B A D C | `16#C841` | `16#0000` | `C841`, `0000` |
| Fully reversed (DCBA) | D C B A | `16#0000` | `16#C841` | `0000`, `C841` |

The labels A, B, C, D refer to the bytes of the big-endian value (A = most significant byte). Naming conventions differ between vendors and tools, so confirm against the device manual and verify with a known test value.

**Example**

Registers read `16#0000` then `16#41C8`, from a device documented as word-swapped.

**Output**

- Swap the words: `16#41C8_0000` = 25.0.
- Interpreting without swapping gives `16#0000_41C8`, a subnormal near $2.4 \times 10^{-41}$, which looks like zero.

A useful commissioning technique is to write or read a **known reference value** (for example 1.0, 25.0, or 123.456) and observe the raw registers to determine the order.

```iecst
(* Combine two 16-bit registers into a REAL, assuming the low word arrives first (CDAB) *)
VAR
    RegLow, RegHigh : WORD;
    Combined        : DWORD;
    Value           : REAL;
END_VAR

Combined := SHL(WORD_TO_DWORD(RegHigh), 16) OR WORD_TO_DWORD(RegLow);
Value    := DWORD_AS_REAL(Combined);     (* reinterpret the bits, do not convert *)
```

[Unverified] A bit-level reinterpretation (not a numeric conversion) is required. The function name varies by vendor (for example a union, pointer cast, `MOVE` with overlaid addresses, `DWORD_TO_REAL` with bit-copy semantics, or a dedicated "copy bits" function). Using a numeric conversion function such as `DWORD_TO_REAL` converts the integer value, not the bit pattern, and gives wrong results on many platforms.

#### Bit Reinterpretation vs. Numeric Conversion

| Operation | Effect on `16#41C80000` |
| --- | --- |
| Reinterpret bits as `REAL` | 25.0 |
| Numeric conversion of the `DWORD` integer value to `REAL` | 1,103,626,240.0 |

This distinction is a frequent source of errors.

#### Other Protocols

- **EtherNet/IP, PROFINET, and EtherCAT** carry `REAL` values in process data as 32-bit IEEE 754, usually in little-endian byte order on the wire, with endianness handled by the controller configuration or the device profile.
- **OPC UA** defines `Float` and `Double` types explicitly, so the client handles byte order.
- **HART** digital values are IEEE 754 binary32 in big-endian order.
- Some drives use **16-bit fixed-point or half-precision** formats for parameters, which require a scale factor.

---

### Floating Point in PLC Platforms

| Aspect | Typical situation | What to verify |
| --- | --- | --- |
| Format | IEEE 754 binary32 for `REAL`, binary64 for `LREAL` | Whether `LREAL` is supported, and whether it is emulated slowly |
| FPU | Higher-end CPUs have hardware floating point, entry-level CPUs use software emulation | Execution time of `REAL` instructions in the CPU manual |
| Overflow and invalid operations | Result may be infinity or NaN, or may raise a minor fault | Fault behavior and status bits |
| Division by zero | Infinity, NaN, or a fault | Instruction documentation, and always guard the divisor |
| `REAL_TO_INT` rounding | Round to nearest, or truncate | Test with half values |
| Function accuracy | Trig, exponential, and logarithm accuracy can differ by platform | Accuracy statements, and test critical calculations |
| Literal syntax | `1.5`, `1.5E3`, `REAL#1.5` | Compiler documentation |
| Legacy formats | Some older controllers use non-IEEE or proprietary float formats | Data format documentation when migrating or exchanging data |

**Example**

A program ported from one PLC family to another gives slightly different PID outputs.

**Output**

Differences in accumulated rounding, function implementation, execution order of operations, or `REAL`/`LREAL` handling can produce small differences. [Inference] Results that depend on exact floating-point reproducibility are fragile, and tolerances in verification tests help.

#### Execution Time

On CPUs without a hardware FPU, a floating-point multiply or divide can take many times longer than an integer operation. In a fast task (for example a 1 ms motion loop), a long chain of `REAL` math, trigonometry, or square roots can lengthen the scan. Measure the actual execution time on the target controller, because the figures vary widely between models.

---

### Single vs. Double Precision

| Consideration | `REAL` (32-bit) | `LREAL` (64-bit) |
| --- | --- | --- |
| Memory | 4 bytes | 8 bytes |
| Typical precision | About 7 digits | About 15 to 16 digits |
| Speed on small CPUs | Often faster | Often slower, sometimes software emulated |
| Totalizers and long accumulations | Prone to absorption | Much safer |
| Time, date, and large counters | Poor | Better |
| Process values from 12 to 16-bit sensors | Adequate | Not needed |
| Communication size | 2 Modbus registers | 4 Modbus registers |

**Guideline:** use `REAL` for ordinary process values and control math, and use `LREAL` (or integer accumulation) for totalizers, long-running integrators, absolute positions in fine units, and numerically sensitive calculations. Confirm the actual support and performance of `LREAL` on the target controller.

**Example**

A machine tracks absolute position in millimeters with 0.001 mm resolution along 5,000 mm of travel.

**Output**

- Required: 5,000,000 distinct steps, below $2^{24} = 16{,}777{,}216$, so a `REAL` represents each step near the end of travel only marginally.
- At 5,000 mm the ULP is $2^{12-23} = 2^{-11} \approx 0.00049$ mm (since 4,096 ≤ 5,000 < 8,192, $e = 12$), which is fine for 0.001 mm resolution but leaves little margin once arithmetic errors accumulate.
- A `DINT` count of micrometers (exact) or an `LREAL` provides comfortable margin.

---

### Numerical Good Practice for Control Programs

#### Totalizers and Integrators

```iecst
(* Totalizer split into a whole-unit integer and a fractional remainder *)
VAR
    FlowPerSecond : REAL;      (* m3/s, from the flow meter *)
    ScanTime      : REAL;      (* seconds *)
    Remainder     : REAL;
    WholeUnits    : LINT;
    Increment     : REAL;
    WholePart     : DINT;
END_VAR

Increment := FlowPerSecond * ScanTime;
Remainder := Remainder + Increment;
WholePart := REAL_TO_DINT(TRUNC(Remainder));
WholeUnits := WholeUnits + DINT_TO_LINT(WholePart);
Remainder  := Remainder - DINT_TO_REAL(WholePart);   (* stays small, so precision is preserved *)
```

The remainder never grows large, so no increment is absorbed, and the whole-unit counter is an exact integer.

#### PID Controllers

- Clamp the integral term (anti-windup) so that it never grows large enough to lose precision or reach infinity.
- Reject NaN and infinity at the input of the loop, and substitute a safe value with an alarm.
- Keep gains and time constants in sensible ranges, since extreme ratios amplify rounding errors.

#### Defensive Checks

1. **Validate inputs** from sensors and communications for NaN, infinity, and range before using them.
2. **Guard every division** by testing the divisor against a small tolerance.
3. **Guard `SQRT` and `LN`** against negative or zero arguments.
4. **Limit outputs** to physically meaningful ranges before writing them to hardware.
5. **Reset latched NaN** states (integrators, filters) explicitly after a fault clears.

```iecst
(* Defensive division returning a safe value when the denominator is too small *)
FUNCTION SafeDiv : REAL
VAR_INPUT
    Num      : REAL;
    Den      : REAL;
    Fallback : REAL;
END_VAR

IF ABS(Den) < 1.0E-9 THEN
    SafeDiv := Fallback;
ELSE
    SafeDiv := Num / Den;
END_IF;
END_FUNCTION
```

#### Use Scaled Integers When Appropriate

For counts, positions, currency-like values, and anything requiring exactness, prefer scaled integers. Use `REAL` where a wide range or fractional engineering values are natural, and where small errors are acceptable.

---

### Worked Examples

#### Example 1: Decode a Register Pair

A temperature transmitter returns registers `16#4248` and `16#0000` in big-endian word order. Decode it as a `REAL`.

**Output**

- Combined: `16#4248_0000` = `0100 0010 0100 1000 0000 0000 0000 0000`
- Sign 0, exponent `10000100` = 132, so $e = 5$
- Fraction `10010000000000000000000` = $1/2 + 1/16 = 0.5625$
- Value: $1.5625 \times 2^{5} = 1.5625 \times 32 = 50.0$

The temperature is 50.0 degrees.

#### Example 2: Detect an Absorption Problem

A flow totalizer in a `REAL` stops increasing at 2,097,152. The flow is 0.1 per scan.

**Output**

- $2{,}097{,}152 = 2^{21}$, so the ULP is $2^{21-23} = 0.25$ and half-ULP is 0.125.
- An increment of 0.1 is below half-ULP, so each addition rounds back to the same value, and the total stalls.
- Remedy: use `LREAL`, or the integer-plus-remainder method shown above.

#### Example 3: Tolerance Selection

A level controller compares a `REAL` level of about 3.2 m with a setpoint of 3.2 m. Choose a tolerance.

**Output**

- The ULP near 3.2 is $2^{1-23} \approx 2.4 \times 10^{-7}$ m, far below any instrument resolution.
- A practical tolerance reflects the sensor's accuracy and the control requirement (for example 0.005 m), not the floating-point limit. A hysteresis band is usually better than a pure equality test.

#### Example 4: Reinterpretation Error

A program reads the `DWORD` `16#42C80000` from a gateway and applies `DWORD_TO_REAL` with numeric-conversion semantics.

**Output**

- Numeric conversion gives 1,120,403,456.0.
- Bit reinterpretation gives 100.0 (`16#42C80000` is the `REAL` pattern for 100.0).
- Use a bit-level reinterpretation method for the platform.

#### Example 5: Subtraction Precision

Two pressure readings of 1013.25 and 1013.20 (units of mbar) are subtracted in `REAL`.

**Output**

- The ULP near 1,013 is $2^{9-23} = 2^{-14} \approx 6.1 \times 10^{-5}$.
- Each value carries up to about $3 \times 10^{-5}$ error, so the difference 0.05 is accurate to about $6 \times 10^{-5}$, or roughly 0.1 percent. That is acceptable here.
- For far smaller differences relative to the operands, precision drops quickly, so consider measuring the difference directly with a differential sensor.

---

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Testing `REAL` values with `=` | Comparison fails unexpectedly | Use tolerance or inequality with hysteresis |
| Accumulating small increments in a large `REAL` | The total stalls (absorption) | Use `LREAL`, an integer total, or integer plus remainder |
| Assuming 0.1 is exact | Small errors, failed equality tests | Remember that most decimal fractions are approximate |
| Dividing without checking the denominator | Infinity or NaN poisons later logic | Guard divisors and validate results |
| NaN stuck in an integrator or filter | Outputs remain invalid | Detect NaN, and reinitialize state variables |
| Using numeric conversion instead of bit reinterpretation | Large wrong values | Use the platform's bit-copy method |
| Wrong word or byte order from a device | Garbled or tiny values | Confirm with a known reference value |
| `REAL_TO_INT` rounding differences | Off-by-one outputs, percentage errors | Specify and test the rounding rule |
| Converting a large `DINT` to `REAL` | Silent rounding above $2^{24}$ | Use `LREAL`, or keep integer values as integers |
| Narrowing `REAL` to `INT` without range checks | Wrap, saturation, or fault | Limit the value before converting |
| Subtracting nearly equal values | Loss of significant digits | Restructure calculations, or use `LREAL` |
| Assuming identical results across platforms | Small numeric differences | Compare with tolerances and document expectations |
| Ignoring execution time of `REAL` math on slow CPUs | Scan overruns | Measure, and move heavy math to slower tasks |

---

### Good Practice

1. **Choose the type deliberately.** Use `REAL` for general engineering values and `LREAL` or scaled integers for totalizers, long integrations, and fine-resolution absolute positions.
2. **Compare with tolerance.** Use `>=`, `<=`, hysteresis, or an epsilon test instead of equality.
3. **Protect against exceptional values.** Check for NaN, infinity, and division by zero at inputs and before critical calculations.
4. **Convert explicitly.** Decide the rounding rule for `REAL` to integer conversions, and range-limit before narrowing.
5. **Verify communication formats.** Test byte order and word order using a known value, and document the result in the I/O list.
6. **Keep accumulations small.** Separate large totals into integer and fractional parts to preserve precision.
7. **Document scaling and units.** Record engineering units, ranges, and resolutions beside each `REAL` tag.
8. **Check vendor documentation.** Floating-point exception handling, instruction accuracy, rounding behavior, and execution time vary by platform and software version.

---

### Summary Reference

| Topic | Key Fact |
| --- | --- |
| binary32 layout | 1 sign bit, 8 exponent bits (bias 127), 23 fraction bits |
| binary64 layout | 1 sign bit, 11 exponent bits (bias 1023), 52 fraction bits |
| Normalized value | $(-1)^{s}(1 + f/2^{23})\,2^{e-127}$ |
| Decimal precision | About 7 digits for `REAL`, about 15 to 16 for `LREAL` |
| Exact integers in `REAL` | Up to $2^{24} = 16{,}777{,}216$ |
| Exact integers in `LREAL` | Up to $2^{53} = 9{,}007{,}199{,}254{,}740{,}992$ |
| Special exponent codes | 0 for zero and subnormals, all ones for infinity and NaN |
| Machine epsilon (`REAL`) | About $1.19 \times 10^{-7}$ |
| Equality testing | Avoid, use tolerance |
| NaN property | Not equal to itself, and propagates through arithmetic |
| Reading a `REAL` from registers | Reinterpret bits, and confirm word and byte order |

---

**Conclusion**

Floating-point representation stores numbers as a sign, a biased exponent, and a fractional significand, which gives a very wide range with roughly constant relative precision. The price is approximation: most decimal fractions are rounded, small increments can be absorbed by large totals, and exceptional values such as infinity and NaN can spread through a calculation. In PLC programs, reliable floating-point work comes from choosing `REAL` or `LREAL` appropriately, comparing with tolerances, guarding divisions and conversions, keeping accumulators small, and verifying the data format, byte order, and word order of every external value. Checking the controller's documentation for exception handling, rounding, and performance completes the picture.

**Related Topics**

- Binary, octal, decimal, and hexadecimal number systems
- Signed integers and two's complement
- Fixed-point arithmetic and integer scaling
- Analog input scaling, resolution, and quantization error
- Modbus, EtherNet/IP, and PROFINET data encoding and endianness
- PID control: anti-windup, filtering, and numerical stability
- Math instructions and status flags in PLC runtimes
- Half-precision and other reduced-precision floating-point formats
- Kahan summation and numerically robust accumulation
- Execution time analysis and task scheduling for math-heavy programs
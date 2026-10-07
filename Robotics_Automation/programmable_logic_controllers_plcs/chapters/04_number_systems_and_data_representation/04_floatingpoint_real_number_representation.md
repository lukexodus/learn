## Floating-Point Real Number Representation


### Overview

Programmable Logic Controllers (PLCs) store real (fractional) numbers using **floating-point** formats. A floating-point number encodes a value as a sign, a scaling exponent, and a set of significant digits, much like scientific notation in binary. This allows a fixed number of bits to represent both very small and very large magnitudes, which is essential for analog processing, PID control, engineering-unit scaling, and math functions.

PLCs conforming to **IEC 61131-3** use the **IEEE 754** binary floating-point standard for the `REAL` (32-bit) and `LREAL` (64-bit) data types. Some legacy or proprietary platforms use different internal formats, so always confirm against the vendor documentation (behavior may vary by manufacturer, model, and firmware).

**Key Points**

- Floating-point trades exact precision for wide dynamic range.
- `REAL` = 32-bit single precision; `LREAL` = 64-bit double precision.
- Most real values cannot be represented exactly in binary.
- Comparisons, accumulations, and conversions to integers require deliberate handling.

---

### Why Floating-Point Is Needed

Fixed-point and integer types (`INT`, `DINT`) cannot store fractions without manual scaling. Consider the following:

| Requirement | Integer approach | Floating-point approach |
| --- | --- | --- |
| Temperature 72.35 °C | Store 7235 (scaled ×100) | Store 72.35 directly |
| Very small flow 0.00042 m³/s | Large scaling factors, risk of loss | Native representation |
| Very large totals 1.5 × 10⁹ | Overflow risk in `INT` | Wide exponent range |
| PID gains (e.g., Kp = 0.85) | Awkward scaling | Native |

---

### Scientific Notation Analogy

In decimal, a number is written as:

$$N = (-1)^s \times m \times 10^e$$

For example, $-6.25 \times 10^{2} = -625$. Binary floating-point uses the same idea with base 2:

$$N = (-1)^s \times m \times 2^e$$

where $s$ is the sign, $m$ is the mantissa (significand), and $e$ is the exponent.

---

### IEEE 754 Single Precision (`REAL`, 32-bit)

A 32-bit `REAL` is divided into three fields:

| Field | Bits | Width | Purpose |
| --- | --- | --- | --- |
| Sign (S) | 31 | 1 bit | 0 = positive, 1 = negative |
| Exponent (E) | 30–23 | 8 bits | Biased exponent |
| Fraction (F) | 22–0 | 23 bits | Fractional part of mantissa |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 170" width="640" height="170" font-family="monospace" font-size="13">
<text x="320" y="22" text-anchor="middle" font-weight="bold">IEEE 754 Single Precision REAL Layout (svg_diagram)</text>
<rect x="20" y="45" width="40" height="50" fill="#f4b6b6" stroke="#333" />
<rect x="60" y="45" width="200" height="50" fill="#b6d4f4" stroke="#333" />
<rect x="260" y="45" width="360" height="50" fill="#b6f4c6" stroke="#333" />
<text x="40" y="75" text-anchor="middle">S</text>
<text x="160" y="75" text-anchor="middle">Exponent (8 bits)</text>
<text x="440" y="75" text-anchor="middle">Fraction (23 bits)</text>
<text x="40" y="115" text-anchor="middle">bit 31</text>
<text x="160" y="115" text-anchor="middle">bits 30 - 23</text>
<text x="440" y="115" text-anchor="middle">bits 22 - 0</text>
<text x="320" y="150" text-anchor="middle">Value = (-1)^S x 1.F x 2^(E - 127)</text>
</svg>

**Value formula (normalized numbers):**

$$N = (-1)^S \times (1 + F) \times 2^{E - 127}$$

Where:

- $S$ is the sign bit.
- $E$ is the stored 8-bit exponent interpreted as an unsigned integer (0–255).
- $127$ is the **exponent bias**, which allows negative exponents to be stored without a separate sign.
- $F$ is the 23-bit fraction interpreted as a value in $[0, 1)$.
- The leading `1` is **implicit** (the "hidden bit"), giving 24 bits of effective precision.

---

### IEEE 754 Double Precision (`LREAL`, 64-bit)

| Field | Bits | Width | Purpose |
| --- | --- | --- | --- |
| Sign (S) | 63 | 1 bit | 0 = positive, 1 = negative |
| Exponent (E) | 62–52 | 11 bits | Biased exponent (bias = 1023) |
| Fraction (F) | 51–0 | 52 bits | Fractional part of mantissa |

$$N = (-1)^S \times (1 + F) \times 2^{E - 1023}$$

**Comparison of formats:**

| Property | `REAL` (32-bit) | `LREAL` (64-bit) |
| --- | --- | --- |
| Total bits | 32 | 64 |
| Exponent bits / bias | 8 / 127 | 11 / 1023 |
| Fraction bits | 23 | 52 |
| Effective precision | 24 bits | 53 bits |
| Approx. decimal digits | 6–7 | 15–16 |
| Approx. max magnitude | $3.4 \times 10^{38}$ | $1.8 \times 10^{308}$ |
| Approx. min normalized magnitude | $1.18 \times 10^{-38}$ | $2.23 \times 10^{-308}$ |
| Typical PLC memory use | 2 words (4 bytes) | 4 words (8 bytes) |

Note: `LREAL` support is platform-dependent. Some compact PLCs offer only `REAL`.

---

### Special Encodings

The exponent field's extreme values are reserved for special cases.

| Exponent field | Fraction field | Meaning |
| --- | --- | --- |
| All 0s (0) | 0 | Signed zero (+0 or −0) |
| All 0s (0) | Non-zero | **Denormalized (subnormal)** number |
| 1 to 254 (`REAL`) | Any | Normalized number |
| All 1s (255) | 0 | Signed infinity (±∞) |
| All 1s (255) | Non-zero | **NaN** (Not a Number) |

**Denormalized numbers** have no hidden leading 1 and use the value:

$$N = (-1)^S \times F \times 2^{-126} \quad (\text{for } \texttt{REAL})$$

They provide gradual underflow near zero at reduced precision.

**Practical PLC consequences:**

- Division by zero, `SQRT` of a negative number, or `LN` of zero/negative can generate ±∞ or NaN (behavior varies by platform; some PLCs raise a math fault instead).
- NaN propagates through arithmetic and fails all ordinary comparisons.
- Feeding NaN or ∞ into a PID loop can drive outputs to unexpected values. Guard inputs before use.

---

### Worked Example 1: Encoding a Decimal to `REAL`

**Task:** Encode $-6.25$ as a 32-bit `REAL`.

**Step 1 — Determine the sign.** The number is negative, so $S = 1$.

**Step 2 — Convert the magnitude to binary.**

- Integer part: $6 = 110_2$
- Fractional part: $0.25 = 0.01_2$ (since $0.25 = 2^{-2}$)
- Combined: $6.25 = 110.01_2$

**Step 3 — Normalize to $1.xxx \times 2^e$.**

$$110.01_2 = 1.1001_2 \times 2^2$$

So the unbiased exponent is $2$, and the fraction bits are `1001` followed by zeros.

**Step 4 — Compute the biased exponent.**

$$E = 2 + 127 = 129 = 10000001_2$$

**Step 5 — Assemble the fields.**

| Field | Value |
| --- | --- |
| Sign | `1` |
| Exponent | `10000001` |
| Fraction (23 bits) | `10010000000000000000000` |

**Result (binary):**



```
1 10000001 10010000000000000000000
```

Grouped in nibbles: `1100 0000 1100 1000 0000 0000 0000 0000`

**Result (hexadecimal):** `16#C0C80000`

---

### Worked Example 2: Decoding a `REAL` to Decimal

**Task:** Decode `16#41A40000`.

**Step 1 — Convert to binary.**



```
0100 0001 1010 0100 0000 0000 0000 0000
```

**Step 2 — Split into fields.**

| Field | Bits | Value |
| --- | --- | --- |
| Sign | `0` | Positive |
| Exponent | `10000011` | 131 |
| Fraction | `01001000000000000000000` | see below |

**Step 3 — Compute the unbiased exponent.**

$$e = 131 - 127 = 4$$

**Step 4 — Compute the mantissa.**

Fraction `0100100...` means $0.25 + 0.03125 = 0.28125$, so the mantissa is $1.28125$.

**Step 5 — Compute the value.**

$$N = 1.28125 \times 2^4 = 1.28125 \times 16 = 20.5$$

**Output:** `16#41A40000` decodes to `20.5`.

---

### Worked Example 3: A Value That Cannot Be Represented Exactly

The decimal `0.1` has a non-terminating binary expansion:

$$0.1_{10} = 0.0001100110011\ldots_2$$

When stored as a `REAL`, it is rounded to 24 significant bits. The stored value is approximately:

$$0.100000001490116\ldots$$

This is the source of many "unexpected" results in PLC logic.

**Structured Text example:**

```pascal
PROGRAM RealPrecisionDemo
VAR
    rSum      : REAL := 0.0;
    i         : INT;
    bIsExact  : BOOL;
END_VAR

// Add 0.1 ten times
FOR i := 1 TO 10 DO
    rSum := rSum + 0.1;
END_FOR;

// Direct equality is unreliable
bIsExact := (rSum = 1.0);   // May be FALSE depending on rounding
END_PROGRAM
```

**Output (typical):** `rSum` is very close to, but may not equal, `1.0`. The result of `bIsExact` can vary by platform and rounding behavior.

---

### Precision, Resolution, and Machine Epsilon

**Machine epsilon** is the gap between `1.0` and the next representable number.

| Type | Machine epsilon |
| --- | --- |
| `REAL` | $2^{-23} \approx 1.19 \times 10^{-7}$ |
| `LREAL` | $2^{-52} \approx 2.22 \times 10^{-16}$ |

The spacing between adjacent representable numbers **grows with magnitude**. For a `REAL`, the spacing near a value $x$ is approximately:

$$\Delta x \approx x \times 2^{-23}$$

**Practical implication:** A `REAL` can represent integers exactly only up to $2^{24} = 16{,}777{,}216$. Above this, not every integer is representable.

| Value | Approximate spacing in `REAL` |
| --- | --- |
| ~1.0 | $1.19 \times 10^{-7}$ |
| ~1,000 | $6.10 \times 10^{-5}$ |
| ~1,000,000 | $0.0625$ |
| ~16,777,216 | $2$ (integers begin to skip) |

---

### Rounding

IEEE 754 defines several rounding modes. The default is **round to nearest, ties to even**. When a computed result falls between two representable values, the nearest one is chosen; if exactly halfway, the one with an even (0) least-significant fraction bit is chosen.

**Key Points**

- Every arithmetic operation may introduce a rounding error up to half a unit in the last place (0.5 ULP).
- Errors accumulate across repeated operations (integrators, totalizers, filters).

---

### Common Floating-Point Hazards in PLC Programming

#### 1. Equality Comparison

Never test two computed `REAL` values with `=`. Use a tolerance band.

```pascal
FUNCTION_BLOCK FB_RealEquals
VAR_INPUT
    rA   : REAL;
    rB   : REAL;
    rTol : REAL := 0.0001;
END_VAR
VAR_OUTPUT
    bEqual : BOOL;
END_VAR

bEqual := ABS(rA - rB) <= rTol;
END_FUNCTION_BLOCK
```

For a scale-aware comparison, use a relative tolerance:

$$|a - b| \le \epsilon \times \max(|a|, |b|)$$

#### 2. Accumulation Error (Totalizers)

Adding a very small increment to a very large accumulated `REAL` can result in the increment being lost entirely.

```pascal
VAR
    rTotal : REAL := 16777216.0;  // 2^24
END_VAR

rTotal := rTotal + 1.0;  // Result may remain 16777216.0 in a 32-bit REAL
```

**Mitigations:**

- Use `LREAL` for long-running totalizers.
- Accumulate in a `DINT`/`LINT` of scaled units (e.g., milliliters) and convert for display.
- Periodically split totals into a high-order integer part and a low-order remainder.

#### 3. Catastrophic Cancellation

Subtracting two nearly equal large numbers discards most significant digits.

```pascal
rDiff := (rLargeA + 0.001) - rLargeA;  // Result may be 0.0 or imprecise
```

#### 4. Loss of Precision When Converting Integer to REAL

A `DINT` has 32 bits of integer precision, but a `REAL` has only 24 bits. Converting large `DINT` values to `REAL` can lose the low-order bits.

```pascal
VAR
    dValue : DINT := 16777217;
    rValue : REAL;
END_VAR

rValue := DINT_TO_REAL(dValue);  // rValue may be 16777216.0 (rounded)
```

#### 5. REAL to Integer Conversion

Conversion functions differ in rounding behavior. In IEC 61131-3, `REAL_TO_INT` rounds to nearest, whereas `TRUNC` truncates toward zero. Vendor implementations may vary.

| Function | Input | Result |
| --- | --- | --- |
| `REAL_TO_INT(2.5)` | 2.5 | 2 or 3 (platform-dependent tie handling) |
| `REAL_TO_INT(-2.7)` | −2.7 | −3 |
| `TRUNC(2.9)` | 2.9 | 2 |
| `TRUNC(-2.9)` | −2.9 | −2 |

Out-of-range conversions (for example, a `REAL` of 40000.0 into a 16-bit `INT`) produce undefined or faulting behavior on many platforms. Range-check first.

```pascal
IF (rValue >= -32768.0) AND (rValue <= 32767.0) THEN
    iResult := REAL_TO_INT(rValue);
ELSE
    // Handle out-of-range condition
    bRangeFault := TRUE;
END_IF;
```

#### 6. NaN and Infinity Handling

NaN is unordered: `NaN = NaN` is FALSE, and `NaN <> NaN` is TRUE. A NaN-detection trick relies on this property, though platform-specific functions (such as `IS_NAN` in some libraries) are preferable where available.

```pascal
// Self-inequality test for NaN (works on IEEE 754-compliant targets)
bIsNaN := (rValue <> rValue);
```

---

### Bit-Level Access in a PLC

Many controllers let you view the raw bit pattern of a `REAL`. This is useful for diagnostics, Modbus communication, and protocol conversion.

#### Reinterpreting Memory (Structured Text, CODESYS-style)

```pascal
VAR
    rValue  : REAL := 20.5;
    dwBits  : DWORD;
    pReal   : POINTER TO REAL;
    pDword  : POINTER TO DWORD;
END_VAR

pReal  := ADR(rValue);
pDword := pReal;              // Pointer reinterpretation (platform-specific)
dwBits := pDword^;            // Expected: 16#41A40000
```

Alternatively, use a `UNION`:

```pascal
TYPE U_RealBits :
UNION
    rVal  : REAL;
    dwVal : DWORD;
END_UNION
END_TYPE
```

Pointer and union syntax varies by vendor; consult the target platform's manual.

#### Extracting Fields

```pascal
VAR
    dwBits   : DWORD;
    bSign    : BOOL;
    byExp    : BYTE;
    dwFrac   : DWORD;
END_VAR

bSign  := (dwBits AND 16#80000000) <> 0;
byExp  := DWORD_TO_BYTE(SHR(dwBits, 23) AND 16#FF);
dwFrac := dwBits AND 16#007FFFFF;
```

---

### Communicating REAL Values Over Fieldbuses

Because most industrial protocols transfer 16-bit registers, a 32-bit `REAL` spans **two consecutive registers**. The order in which the two words (and the bytes within each word) are arranged is a frequent source of integration errors.

**Example:** The value `20.5` = `16#41A40000`

| Byte/word order | Register 1 | Register 2 |
| --- | --- | --- |
| Big-endian (AB CD) | `16#41A4` | `16#0000` |
| Word-swapped (CD AB) | `16#0000` | `16#41A4` |
| Byte-swapped (BA DC) | `16#A441` | `16#0000` |
| Byte and word swapped (DC BA) | `16#0000` | `16#A441` |

**Structured Text example — combining two Modbus registers into a `REAL` (big-endian words):**

```pascal
FUNCTION RegistersToReal : REAL
VAR_INPUT
    wHigh : WORD;   // Register 1
    wLow  : WORD;   // Register 2
END_VAR
VAR
    dwCombined : DWORD;
    uConv      : U_RealBits;
END_VAR

dwCombined  := SHL(WORD_TO_DWORD(wHigh), 16) OR WORD_TO_DWORD(wLow);
uConv.dwVal := dwCombined;
RegistersToReal := uConv.rVal;
END_FUNCTION
```

Always verify the device's documented word/byte order using a known test value (such as `20.5` or `1.0` = `16#3F800000`).

---

### Analog Scaling with REAL

A frequent PLC task is converting a raw analog-input count into engineering units.

**Linear scaling equation:**

$$y = y_{\min} + \frac{(x - x_{\min})}{(x_{\max} - x_{\min})} \times (y_{\max} - y_{\min})$$

**Example:** A 4–20 mA transmitter is read as a 16-bit count from 0 to 27648 (typical of some Siemens modules; other vendors differ). The process range is 0–150 psi.

```pascal
FUNCTION ScaleAnalog : REAL
VAR_INPUT
    iRaw   : INT;
    rXMin  : REAL := 0.0;
    rXMax  : REAL := 27648.0;
    rYMin  : REAL := 0.0;
    rYMax  : REAL := 150.0;
END_VAR

ScaleAnalog := rYMin +
    ((INT_TO_REAL(iRaw) - rXMin) / (rXMax - rXMin)) * (rYMax - rYMin);
END_FUNCTION
```

**Example calculation:** For `iRaw = 13824` (half scale):

$$y = 0 + \frac{13824 - 0}{27648 - 0} \times (150 - 0) = 0.5 \times 150 = 75.0 \text{ psi}$$

**Guidance:**

- Guard against `rXMax = rXMin` (division by zero).
- Multiply before dividing only when it does not risk overflow; otherwise the order above is generally safe for `REAL`.
- Clamp the output to the physical range if the input can exceed it.

---

### Floating-Point in Control Algorithms

**PID controllers** typically operate on `REAL` values for process variable, setpoint, gains, and output. Points to consider:

- **Integral windup and precision:** The integral term accumulates small products; `REAL` precision is normally adequate, but extremely long integration with tiny error terms can stall.
- **Derivative noise:** Computing $\frac{de}{dt}$ from noisy `REAL` inputs amplifies quantization noise; apply a filter.
- **Time base:** Use a consistent scan time, converted from `TIME` to `REAL` seconds, e.g., `TIME_TO_REAL(tScan) / 1000.0`.

**Filtering (first-order low-pass):**

$$y_n = y_{n-1} + \alpha (x_n - y_{n-1}), \quad \alpha = \frac{\Delta t}{T_f + \Delta t}$$

```pascal
rFiltered := rFiltered + rAlpha * (rInput - rFiltered);
```

---

### Vendor Representations (Overview)

| Platform family | REAL / floating-point notes |
| --- | --- |
| IEC 61131-3 compliant (CODESYS, TwinCAT, etc.) | `REAL` (32-bit) and `LREAL` (64-bit) IEEE 754 |
| Siemens S7-300/400/1200/1500 | `Real` (32-bit) and `LReal` (64-bit, S7-1200/1500) IEEE 754 |
| Allen-Bradley Logix (ControlLogix/CompactLogix) | `REAL` (32-bit) and `LREAL` (64-bit) IEEE 754 |
| Allen-Bradley SLC 500 / PLC-5 | `F` files: 32-bit float (PLC-5 historically used its own layout in some contexts; verify) |
| Mitsubishi iQ-R / Q series | Single-precision (2 words) and double-precision (4 words) |
| Omron (CJ/CP, NJ/NX) | Single/double precision; NJ/NX use `REAL`/`LREAL` |

This table is a general summary; exact capabilities and formats depend on model and firmware version. Confirm with the vendor manual before relying on any detail.

---

### Decision Guide: Choosing a Numeric Type

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="13">
<text x="320" y="22" text-anchor="middle" font-weight="bold">Numeric Type Selection (svg_diagram)</text>
<rect x="220" y="40" width="200" height="40" rx="6" fill="#e8e8e8" stroke="#333" />
<text x="320" y="65" text-anchor="middle">Need fractional values?</text>
<line x1="270" y1="80" x2="140" y2="120" stroke="#333" />
<line x1="370" y1="80" x2="500" y2="120" stroke="#333" />
<text x="185" y="98" text-anchor="middle">No</text>
<text x="455" y="98" text-anchor="middle">Yes</text>
<rect x="50" y="120" width="180" height="40" rx="6" fill="#b6d4f4" stroke="#333" />
<text x="140" y="145" text-anchor="middle">INT / DINT / LINT</text>
<rect x="400" y="120" width="200" height="40" rx="6" fill="#e8e8e8" stroke="#333" />
<text x="500" y="145" text-anchor="middle">More than ~7 digits?</text>
<line x1="450" y1="160" x2="380" y2="200" stroke="#333" />
<line x1="550" y1="160" x2="560" y2="200" stroke="#333" />
<text x="400" y="182" text-anchor="middle">No</text>
<text x="565" y="182" text-anchor="middle">Yes</text>
<rect x="300" y="200" width="150" height="40" rx="6" fill="#b6f4c6" stroke="#333" />
<text x="375" y="225" text-anchor="middle">REAL (32-bit)</text>
<rect x="490" y="200" width="140" height="40" rx="6" fill="#f4e0b6" stroke="#333" />
<text x="560" y="225" text-anchor="middle">LREAL (64-bit)</text>
</svg>

Alternative: when exact decimal fractions matter (for example, currency or fixed batch quantities), use **scaled integers** (e.g., store 12.34 as 1234) rather than floating-point.

---

### Best Practices

1. Use `REAL` for general analog processing and `LREAL` where precision or long accumulation demands it and the platform supports it.
2. Never compare computed `REAL` values with `=`; use tolerance-based comparison.
3. Validate inputs against NaN and ±∞ before they reach control loops or outputs.
4. Range-check before converting `REAL` to an integer type.
5. Keep totalizers in integer or `LREAL` form to avoid stagnation.
6. Document and test word/byte order for every fieldbus `REAL` exchange.
7. Avoid mixing very large and very small magnitudes in a single expression.
8. Prefer scaled integers when deterministic, exact decimal behavior is required.
9. Test boundary values (0, tiny, huge, negative, NaN) during commissioning.

---

### Summary Table of Key Values (REAL)

| Quantity | Hexadecimal | Decimal |
| --- | --- | --- |
| +0.0 | `16#00000000` | 0.0 |
| −0.0 | `16#80000000` | −0.0 |
| 1.0 | `16#3F800000` | 1.0 |
| −1.0 | `16#BF800000` | −1.0 |
| 2.0 | `16#40000000` | 2.0 |
| 0.5 | `16#3F000000` | 0.5 |
| 20.5 | `16#41A40000` | 20.5 |
| +∞ | `16#7F800000` | Infinity |
| −∞ | `16#FF800000` | −Infinity |
| Quiet NaN (typical) | `16#7FC00000` | NaN |
| Max finite | `16#7F7FFFFF` | ≈ 3.4028235 × 10³⁸ |
| Min normalized positive | `16#00800000` | ≈ 1.17549435 × 10⁻³⁸ |

---

**Conclusion**

Floating-point representation gives PLCs the range and flexibility required for analog processing, math, and control algorithms, but it is an approximation system. Understanding the sign/exponent/fraction structure, the limits of precision, the special values (zero, infinity, NaN), and the hazards of comparison, accumulation, and conversion allows programmers to write robust logic and to diagnose otherwise puzzling numerical behavior. Exact behavior and supported types depend on the specific PLC platform and firmware.

**Related Topics**

- Integer number formats (signed, unsigned, two's complement)
- Binary-Coded Decimal (BCD) representation
- Fixed-point arithmetic and scaled integers in PLCs
- Analog input/output scaling and normalization
- Endianness and word/byte ordering in industrial protocols (Modbus, EtherNet/IP, PROFINET)
- IEEE 754 rounding modes and exception flags
- Data type conversion functions in IEC 61131-3
- PID control and numerical considerations
- Numerical stability in totalizers and integrators
## Signed Integers and Two's Complement Representation


### Overview

A Programmable Logic Controller (PLC) stores all data as fixed-width patterns of bits. A pattern by itself has no inherent meaning: the same 16 bits can be an unsigned count, a signed temperature error, a Binary Coded Decimal (BCD) thumbwheel value, or a bit-packed status word. **Signed integer representation** defines how a bit pattern encodes both positive and negative whole numbers. Virtually all modern PLCs, and the IEC 61131-3 standard data types `SINT`, `INT`, `DINT`, and `LINT`, use **two's complement** for signed integers.

Understanding two's complement is essential for PLC work because it governs analog input scaling (bipolar ranges such as ±10 V), PID error terms, motion and position deltas, overflow behavior in counters and accumulators, the interpretation of raw hex data in fieldbus diagnostics, and the correctness of type conversions between `INT`, `UINT`, `DINT`, and `WORD`.

**Key Points**

- **Two's complement** encodes negative numbers so that the same binary adder hardware performs both addition and subtraction.
- For an $n$-bit signed integer, the range is $-2^{n-1}$ to $2^{n-1}-1$, which is asymmetric: there is one more negative value than positive.
- The **most significant bit (MSB)** acts as the sign indicator (1 means negative), but it is also a weighted bit, not a separate flag.
- Negation is performed by inverting all bits and adding 1.
- **Sign extension** (replicating the MSB) preserves value when widening a signed integer, for example `INT` to `DINT`.
- Overflow occurs when a result falls outside the representable range; PLC behavior on overflow (wrap-around, saturation, or fault) is platform- and instruction-dependent.
- A hexadecimal display of a signed value shows the raw two's complement pattern, not a "negative hex number."

---

### Why Signed Representations Are Needed

Unsigned binary represents only non-negative values. Industrial signals frequently need both polarities:

- Bipolar analog inputs: −10 V to +10 V, ±20 mA, thermocouple millivolt ranges
- Process error: setpoint minus process variable (can be positive or negative)
- Velocity and direction: forward and reverse speed commands
- Position deltas and encoder counts relative to a reference
- Temperature below zero, pressure differentials, and offsets

Several schemes exist to encode sign. Two's complement is the dominant one in hardware and PLC platforms.

---

### Signed Number Encoding Schemes

#### 1. Sign-Magnitude

The MSB is a sign bit (0 for positive, 1 for negative) and the remaining bits hold the absolute value.

| Value | 8-bit Sign-Magnitude |
| --- | --- |
| +5 | `0000 0101` |
| −5 | `1000 0101` |
| +0 | `0000 0000` |
| −0 | `1000 0000` |

Drawbacks: two representations of zero, and addition requires separate logic for sign handling.

Sign-magnitude still appears in some instrument and analog-to-digital converter outputs, and in some thumbwheel and panel meter interfaces, where a dedicated sign bit accompanies a magnitude field.

#### 2. One's Complement

Negative numbers are formed by inverting every bit of the positive value.

| Value | 8-bit One's Complement |
| --- | --- |
| +5 | `0000 0101` |
| −5 | `1111 1010` |
| +0 | `0000 0000` |
| −0 | `1111 1111` |

Drawbacks: two zeros and an "end-around carry" needed in addition. It is largely historical, though one's complement arithmetic survives in some checksum algorithms (for example, Internet checksums).

#### 3. Two's Complement

Negative numbers are formed by inverting every bit of the positive value and adding 1. There is a single zero, and ordinary binary addition works for signed and unsigned operands alike.

| Value | 8-bit Two's Complement |
| --- | --- |
| +5 | `0000 0101` |
| −5 | `1111 1011` |
| 0 | `0000 0000` |
| −128 | `1000 0000` |
| +127 | `0111 1111` |

#### Comparison

| Property | Sign-Magnitude | One's Complement | Two's Complement |
| --- | --- | --- | --- |
| Representations of zero | 2 | 2 | 1 |
| Range for $n$ bits | $-(2^{n-1}-1)$ to $2^{n-1}-1$ | $-(2^{n-1}-1)$ to $2^{n-1}-1$ | $-2^{n-1}$ to $2^{n-1}-1$ |
| Addition hardware | Separate sign logic | End-around carry | Same as unsigned |
| Subtraction | Complex | Add complement + carry | Add negation |
| Use in modern PLCs | Rare (device-specific fields) | Rare | Standard |

---

### Two's Complement Fundamentals

#### Weighted Interpretation

In an $n$-bit two's complement integer with bits $b_{n-1} b_{n-2} \dots b_1 b_0$, the value is:

$$N = -b_{n-1} \cdot 2^{n-1} + \sum_{i=0}^{n-2} b_i \cdot 2^i$$

The MSB carries a **negative weight** of $-2^{n-1}$, while all other bits carry ordinary positive weights. This single formula covers both positive and negative values.

**Example (8-bit)**: `1111 1011`

$$N = -1\cdot128 + 1\cdot64 + 1\cdot32 + 1\cdot16 + 1\cdot8 + 0\cdot4 + 1\cdot2 + 1\cdot1 = -128 + 123 = -5$$

**Example (8-bit)**: `0111 1111`

$$N = -0\cdot128 + 64 + 32 + 16 + 8 + 4 + 2 + 1 = 127$$

#### Bit Weights for 16-Bit `INT`

| Bit | 15 | 14 | 13 | 12 | 11 | 10 | 9 | 8 | 7 | 6 | 5 | 4 | 3 | 2 | 1 | 0 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Weight | −32768 | 16384 | 8192 | 4096 | 2048 | 1024 | 512 | 256 | 128 | 64 | 32 | 16 | 8 | 4 | 2 | 1 |

#### Range Formula

$$-2^{n-1} \le N \le 2^{n-1} - 1$$

| IEC 61131-3 Type | Width | Minimum | Maximum |
| --- | --- | --- | --- |
| `SINT` | 8 bits | −128 | 127 |
| `INT` | 16 bits | −32,768 | 32,767 |
| `DINT` | 32 bits | −2,147,483,648 | 2,147,483,647 |
| `LINT` | 64 bits | −9,223,372,036,854,775,808 | 9,223,372,036,854,775,807 |

Corresponding unsigned types (`USINT`, `UINT`, `UDINT`, `ULINT`) have the ranges 0 to $2^n - 1$ and use the same bit patterns interpreted without the negative MSB weight.

**Asymmetry**: the most negative value (for example −32,768 for `INT`) has no positive counterpart. Negating it overflows and returns the same value, a subtle source of bugs (see the Pitfalls section).

---

### Negation: Forming the Two's Complement

To negate a two's complement number, **invert all bits and add 1**:

$$-N = \overline{N} + 1$$

where $\overline{N}$ is the bitwise complement.

**Example**: Negate +37 in 8 bits.



```
+37:        0010 0101
Invert:     1101 1010
Add 1:      1101 1011   = −37
```

Check: $-128 + 64 + 16 + 8 + 2 + 1 = -37$ ✓.

**Example**: Negate −37 (return to +37).



```
−37:        1101 1011
Invert:     0010 0100
Add 1:      0010 0101   = +37 ✓
```

#### Alternative Method: Copy Until First 1

Scan from the LSB; copy bits up to and including the first `1`, then invert every remaining bit to the left.



```
+40:        0010 1000
Copy right through first 1 (bit 3): ...1000
Invert bits to the left:            1101 1000  = −40
```

Check: $-128 + 64 + 16 + 8 = -40$ ✓.

---

### Conversion Procedures

#### Decimal to Two's Complement

1. If the value is non-negative, convert it to binary and pad with leading zeros to $n$ bits.
2. If the value is negative, convert its absolute value to binary, pad to $n$ bits, then negate (invert and add 1).

**Example**: Convert −100 to 8-bit two's complement.



```
|−100| = 100 = 0110 0100
Invert:        1001 1011
Add 1:         1001 1100   → 16#9C
```

Check: $-128 + 16 + 8 + 4 = -100$ ✓.

**Alternative method (add 2ⁿ)**: for a negative value $N$, the unsigned bit pattern equals $N + 2^n$.

$$-100 + 256 = 156 = 16\#9C = 1001\ 1100_2 \;\checkmark$$

**Example**: Convert −1234 to 16-bit two's complement.

$$-1234 + 65536 = 64302$$



$$64302 = 15\cdot4096 + 12\cdot256 + 11\cdot16 + 14 \;\Rightarrow\; 16\#FB2E$$

Verification: $16\#04D2 = 1234$; invert → `16#FB2D`; add 1 → `16#FB2E` ✓.

#### Two's Complement to Decimal

1. Examine the MSB. If it is 0, read the value as ordinary unsigned binary.
2. If the MSB is 1, either apply the weighted formula, or compute the unsigned value and subtract $2^n$.

**Example**: 16-bit `16#FF38`.

Unsigned value: $255\cdot256 + 56 = 65336$.

$$N = 65336 - 65536 = -200$$

Alternatively negate: invert `FF38` → `00C7`, add 1 → `00C8` = 200, so the value is −200 ✓.

#### Quick Hex Test for 16-Bit Values

For a 16-bit value in hexadecimal, if the leading hex digit is `8` through `F`, the value is negative as a signed `INT`. If it is `0` through `7`, the value is non-negative.

| 16-bit Hex | Signed `INT` | Unsigned `UINT` |
| --- | --- | --- |
| `16#0000` | 0 | 0 |
| `16#0001` | 1 | 1 |
| `16#7FFF` | 32,767 | 32,767 |
| `16#8000` | −32,768 | 32,768 |
| `16#8001` | −32,767 | 32,769 |
| `16#FF00` | −256 | 65,280 |
| `16#FFFE` | −2 | 65,534 |
| `16#FFFF` | −1 | 65,535 |

---

### Two's Complement Number Circle (4-bit Illustration)

A 4-bit example shows how the patterns wrap around. The same 16 patterns represent 0 to 15 (unsigned) or −8 to +7 (signed).

| Bit Pattern | Hex | Unsigned | Signed (two's complement) |
| --- | --- | --- | --- |
| `0000` | 0 | 0 | 0 |
| `0001` | 1 | 1 | 1 |
| `0010` | 2 | 2 | 2 |
| `0011` | 3 | 3 | 3 |
| `0100` | 4 | 4 | 4 |
| `0101` | 5 | 5 | 5 |
| `0110` | 6 | 6 | 6 |
| `0111` | 7 | 7 | 7 |
| `1000` | 8 | 8 | −8 |
| `1001` | 9 | 9 | −7 |
| `1010` | A | 10 | −6 |
| `1011` | B | 11 | −5 |
| `1100` | C | 12 | −4 |
| `1101` | D | 13 | −3 |
| `1110` | E | 14 | −2 |
| `1111` | F | 15 | −1 |

Counting up from `0111` (+7) by one wraps to `1000` (−8), which is the overflow point.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 460" width="640" height="460" font-family="Arial, Helvetica, sans-serif">
<title>4-bit Two's Complement Number Circle (svg_diagram)</title>
<rect x="0" y="0" width="640" height="460" fill="#ffffff" stroke="#cccccc" />
<text x="320" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">4-bit Two's Complement Number Circle (svg_diagram)</text>
<text x="320" y="48" text-anchor="middle" font-size="12" fill="#555555">Inner ring: bit pattern. Outer ring: signed value. Green = non-negative, red = negative.</text>
<circle cx="320" cy="250" r="150" fill="none" stroke="#999999" stroke-width="1.5" stroke-dasharray="4,4" />



<circle cx="320" cy="100" r="20" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="320" y="97" text-anchor="middle" font-size="10" font-family="monospace" fill="#14532d">0000</text>
<text x="320" y="110" text-anchor="middle" font-size="11" font-weight="bold" fill="#14532d">0</text>

<circle cx="378" cy="112" r="20" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="378" y="109" text-anchor="middle" font-size="10" font-family="monospace" fill="#14532d">0001</text>
<text x="378" y="122" text-anchor="middle" font-size="11" font-weight="bold" fill="#14532d">+1</text>

<circle cx="427" cy="144" r="20" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="427" y="141" text-anchor="middle" font-size="10" font-family="monospace" fill="#14532d">0010</text>
<text x="427" y="154" text-anchor="middle" font-size="11" font-weight="bold" fill="#14532d">+2</text>

<circle cx="459" cy="193" r="20" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="459" y="190" text-anchor="middle" font-size="10" font-family="monospace" fill="#14532d">0011</text>
<text x="459" y="203" text-anchor="middle" font-size="11" font-weight="bold" fill="#14532d">+3</text>

<circle cx="470" cy="250" r="20" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="470" y="247" text-anchor="middle" font-size="10" font-family="monospace" fill="#14532d">0100</text>
<text x="470" y="260" text-anchor="middle" font-size="11" font-weight="bold" fill="#14532d">+4</text>

<circle cx="459" cy="307" r="20" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="459" y="304" text-anchor="middle" font-size="10" font-family="monospace" fill="#14532d">0101</text>
<text x="459" y="317" text-anchor="middle" font-size="11" font-weight="bold" fill="#14532d">+5</text>

<circle cx="427" cy="356" r="20" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="427" y="353" text-anchor="middle" font-size="10" font-family="monospace" fill="#14532d">0110</text>
<text x="427" y="366" text-anchor="middle" font-size="11" font-weight="bold" fill="#14532d">+6</text>

<circle cx="378" cy="388" r="20" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="378" y="385" text-anchor="middle" font-size="10" font-family="monospace" fill="#14532d">0111</text>
<text x="378" y="398" text-anchor="middle" font-size="11" font-weight="bold" fill="#14532d">+7</text>

<circle cx="320" cy="400" r="20" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="320" y="397" text-anchor="middle" font-size="10" font-family="monospace" fill="#7f1d1d">1000</text>
<text x="320" y="410" text-anchor="middle" font-size="11" font-weight="bold" fill="#7f1d1d">−8</text>

<circle cx="262" cy="388" r="20" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="262" y="385" text-anchor="middle" font-size="10" font-family="monospace" fill="#7f1d1d">1001</text>
<text x="262" y="398" text-anchor="middle" font-size="11" font-weight="bold" fill="#7f1d1d">−7</text>

<circle cx="213" cy="356" r="20" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="213" y="353" text-anchor="middle" font-size="10" font-family="monospace" fill="#7f1d1d">1010</text>
<text x="213" y="366" text-anchor="middle" font-size="11" font-weight="bold" fill="#7f1d1d">−6</text>

<circle cx="181" cy="307" r="20" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="181" y="304" text-anchor="middle" font-size="10" font-family="monospace" fill="#7f1d1d">1011</text>
<text x="181" y="317" text-anchor="middle" font-size="11" font-weight="bold" fill="#7f1d1d">−5</text>

<circle cx="170" cy="250" r="20" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="170" y="247" text-anchor="middle" font-size="10" font-family="monospace" fill="#7f1d1d">1100</text>
<text x="170" y="260" text-anchor="middle" font-size="11" font-weight="bold" fill="#7f1d1d">−4</text>

<circle cx="181" cy="193" r="20" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="181" y="190" text-anchor="middle" font-size="10" font-family="monospace" fill="#7f1d1d">1101</text>
<text x="181" y="203" text-anchor="middle" font-size="11" font-weight="bold" fill="#7f1d1d">−3</text>

<circle cx="213" cy="144" r="20" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="213" y="141" text-anchor="middle" font-size="10" font-family="monospace" fill="#7f1d1d">1110</text>
<text x="213" y="154" text-anchor="middle" font-size="11" font-weight="bold" fill="#7f1d1d">−2</text>

<circle cx="262" cy="112" r="20" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="262" y="109" text-anchor="middle" font-size="10" font-family="monospace" fill="#7f1d1d">1111</text>
<text x="262" y="122" text-anchor="middle" font-size="11" font-weight="bold" fill="#7f1d1d">−1</text>

<text x="320" y="240" text-anchor="middle" font-size="12" fill="`#333333`">Add +1: move clockwise</text>

<text x="320" y="258" text-anchor="middle" font-size="12" fill="`#333333`">Subtract 1: move counter-clockwise</text>

<text x="320" y="282" text-anchor="middle" font-size="12" font-weight="bold" fill="`#b91c1c`">Overflow boundary: +7 (0111) → −8 (1000)</text>

</svg>

---

### Arithmetic in Two's Complement

#### Addition

Two's complement addition uses the ordinary binary adder. The final carry out of the MSB is discarded. The result is correct as long as it lies within the representable range.

**Example**: 8-bit, (+25) + (−10)



```
+25:   0001 1001
−10:   1111 0110   (10 = 0000 1010 → invert 1111 0101 → +1 = 1111 0110)
       ---------
     1 0000 1111   → discard carry → 0000 1111 = +15 ✓
```

**Example**: 8-bit, (−30) + (−20)



```
−30:   1110 0010
−20:   1110 1100
       ---------
     1 1100 1110   → discard carry → 1100 1110 = −50 ✓
```

Check: $-128 + 64 + 8 + 4 + 2 = -50$ ✓.

#### Subtraction

Subtraction $A - B$ is computed as $A + (-B)$: negate $B$ (invert and add 1), then add.

**Example**: 8-bit, 40 − 75



```
75:      0100 1011
−75:     1011 0101   (invert 1011 0100, +1)
+40:     0010 1000
         ---------
         1101 1101   = −35 ✓
```

Check: $-128 + 64 + 16 + 8 + 4 + 1 = -35$ ✓.

#### Multiplication and Division

Two's complement multiplication and division are handled by the CPU's arithmetic instructions. Signed and unsigned multiplication produce different results in the upper half of a double-width product, so PLC instructions are type-specific (for example, `INT * INT` versus `UINT * UINT`). Signed division typically **truncates toward zero** in most PLC and IEC 61131-3 implementations, for example $-7 / 2 = -3$ with remainder $-1$ in truncating implementations. [Inference] Rounding direction and the sign of the remainder from `MOD` for negative operands can differ between platforms, so confirm the behavior in the target controller's instruction reference.

---

### Overflow

**Overflow** occurs when the true mathematical result of an operation lies outside the representable range for the data type.

#### Detection Rule for Addition

Signed overflow occurs in addition if and only if both operands have the **same sign** and the result has the **opposite sign**. Equivalently, the carry into the MSB differs from the carry out of the MSB.

| Operand A | Operand B | Result | Overflow? |
| --- | --- | --- | --- |
| Positive | Positive | Negative | Yes |
| Negative | Negative | Positive | Yes |
| Positive | Negative | Any | Never |

**Example (8-bit)**: +100 + +50



```
+100:   0110 0100
 +50:   0011 0010
        ---------
        1001 0110   = −106 (wrong; true result +150 exceeds +127)
```

**Example (16-bit)**: 30,000 + 5,000 = 35,000 exceeds 32,767, so a 16-bit `INT` result wraps to $35000 - 65536 = -30536$.

#### Overflow Behavior in PLCs

Behavior on overflow is platform- and instruction-dependent and may include:

- **Wrap-around**: the result silently wraps modulo $2^n$.
- **Overflow flag / status bit**: the controller sets a status bit (for example, an arithmetic overflow bit) that the program can test.
- **Minor or major fault**: some platforms fault the controller on arithmetic overflow unless the fault is handled or masked.
- **Saturation**: less common in general-purpose math, sometimes provided as a dedicated instruction or on specific modules.

[Inference] Some platforms provide a dedicated overflow bit that is latched and must be cleared by the program. Always consult the specific PLC's documentation. To avoid overflow, use a wider type (for example, `DINT` instead of `INT`) for intermediate calculations, especially in scaling operations.

---

### Sign Extension and Type Conversion

#### Sign Extension

To widen a signed value to more bits without changing its value, **replicate the MSB** into the new upper bits.

| Narrow Value | Widened Value |
| --- | --- |
| `SINT` −5 = `1111 1011` | `INT` = `1111 1111 1111 1011` = `16#FFFB` = −5 |
| `SINT` +5 = `0000 0101` | `INT` = `0000 0000 0000 0101` = `16#0005` = +5 |
| `INT` −2 = `16#FFFE` | `DINT` = `16#FFFF_FFFE` = −2 |
| `INT` +300 = `16#012C` | `DINT` = `16#0000_012C` = +300 |

**Zero extension** (padding with 0s) is used for unsigned types and is **wrong** for negative signed values: zero-extending `16#FFFE` (−2 as `INT`) yields `16#0000_FFFE` = 65,534 as a `DINT`.

#### Truncation (Narrowing)

Narrowing discards the upper bits. The value is preserved only if it fits in the smaller type.

- `DINT` 100,000 (`16#0001_86A0`) → `INT` truncation gives `16#86A0` = −31,072 (wrong).
- `DINT` 1,000 (`16#0000_03E8`) → `INT` truncation gives `16#03E8` = 1,000 (correct).

Many PLC platforms apply implicit or explicit conversion rules between `INT`, `UINT`, `DINT`, `UDINT`, and `WORD`/`DWORD`. Explicit conversion functions (`INT_TO_DINT`, `DINT_TO_INT`, and so on) are recommended, and conversion of out-of-range values is implementation-dependent.

#### `INT` versus `WORD` Semantics

`WORD` is an unsigned 16-bit bit-string type without arithmetic meaning; `INT` and `UINT` are numeric types. A common practice is to receive raw data as `WORD`, then convert to `INT` for signed interpretation. Mismatched interpretation is a classic bug: `16#FFFF` as `WORD` is a pattern; as `INT` it is −1; as `UINT` it is 65,535.

---

### Bit Shifts and Bitwise Operations on Signed Values

- **Logical shift left** (`SHL`) multiplies by 2 for values that do not overflow, since it fills vacated LSBs with 0. It can change the sign bit.
- **Logical shift right** (`SHR`) fills vacated MSBs with 0, which treats the value as unsigned and destroys the sign of a negative number.
- **Arithmetic shift right** replicates the MSB into vacated positions, so it divides by a power of 2 while preserving sign (rounding toward negative infinity for negative values).

**Example (8-bit)**: −20 (`1110 1100`)



```
Logical shift right by 1:    0111 0110  = +118  (sign destroyed)
Arithmetic shift right by 1: 1111 0110  = −10   (correct: −20 / 2)
```

IEC 61131-3 defines `SHL`, `SHR`, `ROL`, and `ROR` for bit-string types (`BYTE`, `WORD`, `DWORD`, `LWORD`). [Inference] These operate on bit patterns, and there is no standard arithmetic-shift function in the base standard, so an arithmetic right shift of a signed `INT` is commonly implemented by division by $2^k$ or by explicit sign handling. Confirm what the target platform provides.

**Sign test using masking**:

```iecst
VAR
    Raw      : WORD := 16#FFFE;
    IsNeg    : BOOL;
END_VAR

IsNeg := (Raw AND 16#8000) <> 0;   // TRUE when the MSB (bit 15) is set
```

---

### Practical PLC Examples

#### Example 1: Bipolar Analog Input Scaling (±10 V)

A bipolar analog input module returns a signed 16-bit `INT` raw value where −32,768 corresponds to −10 V and +32,767 corresponds to approximately +10 V. (Actual raw ranges, such as ±30,000 with headroom, or 12-bit left-justified formats, are module-specific; consult the datasheet.)

Assume the raw range is −32,768 to +32,767 and the engineering range is −10.0 to +10.0 V.

$$V = \frac{\text{Raw}}{32768} \times 10.0$$

For a raw value of `16#C000` (−16,384):

$$V = \frac{-16384}{32768} \times 10.0 = -5.0\ \text{V}$$

Structured Text:

```iecst
VAR
    RawIn   : INT;      // signed raw counts from the module
    Volts   : REAL;
END_VAR

Volts := INT_TO_REAL(RawIn) / 32768.0 * 10.0;
```

Reading the same word as `UINT` or `WORD` yields 49,152 for `16#C000`, giving a wrong positive voltage.

#### Example 2: PID Error Calculation

```iecst
VAR
    Setpoint : INT := 500;
    PV       : INT := 620;
    Error    : INT;
END_VAR

Error := Setpoint - PV;   // 500 - 620 = -120 → 16#FF88
```

The raw pattern of `Error` is `16#FF88`. If a monitoring tool shows the register in hex, the technician should recognize the leading `F` as a negative value and read −120, not 65,416.

To avoid overflow when subtracting large signed values, promote to `DINT` first:

```iecst
VAR
    A, B : INT;
    Diff : DINT;
END_VAR

Diff := INT_TO_DINT(A) - INT_TO_DINT(B);   // safe for full INT range
```

#### Example 3: Up/Down Counter and Position Counter Rollover

A 16-bit signed position counter incrementing past +32,767 wraps to −32,768 (behavior may vary by platform). For high-resolution encoders, a 32-bit `DINT` accumulator, or unwrapping logic that tracks the difference between successive samples, is standard practice.

**Delta with rollover handling**: the signed difference of two 16-bit samples, computed in 16-bit arithmetic with wrap-around, remains correct across a rollover as long as the true change per scan is less than 32,768 counts.



```
Previous = 16#7FF0 (+32,752)
Current  = 16#8010 (−32,752, after wrapping)
Delta (16-bit wrap-around) = 16#8010 − 16#7FF0 = 16#0020 = +32 ✓
```

This works only if the platform performs wrap-around subtraction on 16-bit operands (rather than promoting to a wider type or faulting). [Inference] Confirm the platform's overflow behavior before relying on it.

#### Example 4: Unsigned Versus Signed Display

A tag holds `16#FFF6`.

| Interpretation | Value |
| --- | --- |
| `WORD` (bit pattern) | `16#FFF6` |
| `UINT` | 65,526 |
| `INT` | −10 |

If an HMI faceplate displays the tag as unsigned, a −10 offset appears as 65,526. Match the HMI tag data type to the PLC tag type.

#### Example 5: Modbus 16-bit Signed Registers

Many Modbus devices return signed quantities in 16-bit holding or input registers, transmitted as raw 16-bit words. A register value of `0xFF9C` from a temperature sensor represents:

$$65436 - 65536 = -100$$

If the device documents a scale of 0.1 °C per count, the temperature is $-10.0\ ^\circ\text{C}$. Many master drivers deliver registers as unsigned by default, so the program must re-interpret the word as `INT`.

Structured Text conversion of an unsigned register to a signed value:

```iecst
VAR
    RegRaw   : UINT;   // as delivered by driver, 0..65535
    RegSigned: INT;
END_VAR

IF RegRaw >= 32768 THEN
    RegSigned := UINT_TO_INT(RegRaw - 32768) - 32767 - 1;   // equals RegRaw - 65536
ELSE
    RegSigned := UINT_TO_INT(RegRaw);
END_IF;
```

Alternatively, on platforms that reinterpret bit patterns directly, use a type-cast or a `WORD_TO_INT` conversion function. Behavior of direct conversion functions on out-of-range values varies by platform, so the branch above is the portable approach.

#### Example 6: Signed 32-Bit Value in Two Registers

A signed `DINT` value transmitted in two 16-bit registers must be reassembled with the correct word order, then interpreted as signed.

Given registers `HighWord = 16#FFFF` and `LowWord = 16#FF38` (high-word-first order):



```
Combined: 16#FFFF_FF38
As DINT:  16#FFFFFF38 − 16#1_0000_0000 = −200
```

If the device uses low-word-first order, swapping produces a completely different value, `16#FF38_FFFF` = −13,631,489. Word order is device-specific and must be confirmed from the device manual.

---

### Diagram: Decision Flow for Interpreting a Raw Word

```mermaid
flowchart TD
    A[Raw 16-bit word received] --> B{What does the device documentation say the format is?}
    B -->|Unsigned integer| C[Interpret as UINT 0 to 65535]
    B -->|Signed two's complement| D{Is bit 15 set?}
    B -->|BCD| E[Convert nibbles with BCD-to-integer]
    B -->|Bit flags / status word| F[Treat as WORD and test individual bits]
    D -->|No, MSB = 0| G[Value = unsigned value, 0 to 32767]
    D -->|Yes, MSB = 1| H[Value = unsigned value minus 65536, range -32768 to -1]
    G --> I[Scale to engineering units]
    H --> I
    C --> I
    E --> I
```

---

### Comparison Operations on Signed and Unsigned Values

Comparison instructions are type-sensitive. The same bit patterns compare differently depending on interpretation.

| Pattern A | Pattern B | Signed: A < B? | Unsigned: A < B? |
| --- | --- | --- | --- |
| `16#0001` | `16#FFFF` | No (1 < −1 is false) | Yes (1 < 65,535) |
| `16#8000` | `16#7FFF` | Yes (−32,768 < 32,767) | No (32,768 < 32,767 is false) |
| `16#FFFE` | `16#FFFF` | Yes (−2 < −1) | Yes (65,534 < 65,535) |

Mixed-type comparisons (for example, `INT` against `UINT`) can produce unexpected results because of implicit type promotion rules, which vary by platform. Convert both operands to a common wider signed type (`DINT`) before comparing when ranges may overlap.

---

### Special Values and Edge Cases

#### The Most Negative Value

For `INT`, −32,768 is `16#8000`. Its negation would be +32,768, which is not representable in 16 bits.



```
−32768:  1000 0000 0000 0000
Invert:  0111 1111 1111 1111
Add 1:   1000 0000 0000 0000   → −32768 again
```

Similarly, the absolute value function applied to −32,768 returns −32,768 in a 16-bit signed implementation [Inference: behavior of `ABS` on the minimum value can vary between platforms, with some raising an overflow indication]. Protect scaling and absolute-value code paths by using a wider type (`DINT`) or by clamping inputs to −32,767.

#### Zero and Minus One

- Zero is `0000...0` (a single representation).
- Minus one is always all 1s (`16#FFFF` for `INT`, `16#FFFF_FFFF` for `DINT`), regardless of width. This makes "all bits set" a convenient bit mask, but also a common accidental value when uninitialized memory or a fault fills a register with 1s.

#### Range Asymmetry in Scaling

Because the negative range extends one count further than the positive range, symmetric scaling from an engineering range can misalign by one count. Design scaling formulas explicitly around the documented raw range of the module.

---

### Formal Properties

#### Modular Arithmetic View

Two's complement arithmetic on $n$ bits is arithmetic **modulo $2^n$**. A negative value $-x$ is represented by the unsigned value $2^n - x$:

$$-x \equiv 2^n - x \pmod{2^n}$$

This is why the same adder works for signed and unsigned operands: the bit-level operation is identical, and only the interpretation of the result (and the overflow criterion) differs.

#### Negation Identity

$$x + \overline{x} = 2^n - 1 \quad\Rightarrow\quad x + (\overline{x} + 1) = 2^n \equiv 0 \pmod{2^n}$$

so $\overline{x} + 1$ is the additive inverse of $x$.

#### Sign Extension Proof Sketch

For an $n$-bit two's complement value with MSB $b_{n-1}$, extending to $n+1$ bits by replicating the MSB adds a bit of weight $-2^{n}$ and changes the old MSB's weight from $-2^{n-1}$ to $+2^{n-1}$. The net change is:

$$b_{n-1}\left(-2^{n} + 2^{n-1} + 2^{n-1}\right) = 0$$

so the value is unchanged.

---

### Common Pitfalls and Troubleshooting

**Key Points**

- **Reading signed data as unsigned**: raw analog and Modbus values that are negative appear as large positives (for example, 65,436 instead of −100). Confirm the data type at every stage: module, PLC tag, driver, and HMI.
- **Zero-extension instead of sign-extension** when widening manually: for example, combining `16#FFFE` into a `DINT` by simply placing it in the low word yields 65,534, not −2. Use type-conversion functions or extend the sign explicitly.
- **16-bit overflow in intermediate math**: multiplying two `INT` values, or computing `A * 1000 / B`, can exceed 32,767 in the intermediate result. Promote to `DINT` (or `REAL`) before the multiplication.
- **Negating or taking the absolute value of the minimum value** (−32,768 for `INT`).
- **Logical shift instead of arithmetic shift** on negative values.
- **Mixed signed/unsigned comparisons** giving wrong results.
- **Incorrect word order or byte order** when assembling 32-bit signed values from 16-bit registers.
- **Wrap-around masking real faults**: a counter that silently wraps from +32,767 to −32,768 can produce a bogus large negative error.
- **Hex display confusion**: a hex view of a signed value shows the raw pattern (`16#FF9C`), which is not "negative 9C".
- **Truncation on narrowing**: assigning a `DINT` to an `INT` destination without range checking.
- **Platform differences**: overflow flags, fault behavior, division rounding, and modulo semantics for negatives vary between vendors and instruction types. Verify against the controller's instruction reference.
- **Analog module formats**: some modules use offset-binary or left-justified formats (for example, a 12-bit value in the upper bits of a 16-bit word, or 0–65,535 for a bipolar range), which are not plain two's complement. Confirm the module's data format.

---

### Quick Mental-Math Techniques

1. **Sign check**: for 16-bit hex, a leading digit of 8–F means negative; 0–7 means non-negative.
2. **Magnitude of a negative hex value**: subtract from 16#10000 (that is, invert all hex digits by taking 15 minus each digit, then add 1). For `16#FF38`: digits inverted → `00C7`; add 1 → `00C8` = 200; value is −200.
3. **Add $2^n$**: to find the bit pattern for a negative decimal number $-x$, compute $2^n - x$ (for 16 bits, $65536 - x$).
4. **Anchors**: `16#7FFF` = 32,767; `16#8000` = −32,768; `16#FFFF` = −1; `16#FF00` = −256; `16#0000` = 0.
5. **Powers of two**: the negative-weight MSB is −128 (8-bit), −32,768 (16-bit), −2,147,483,648 (32-bit).

---

### Practice Exercises

1. Write −45 as an 8-bit two's complement number in binary and hex.
2. Interpret the 8-bit value `1010 0110` as a signed integer.
3. Convert −1,000 to 16-bit two's complement, giving the hex value.
4. Interpret `16#D8F0` as both `UINT` and `INT`.
5. Compute 8-bit: (+90) + (+50) and determine whether signed overflow occurs.
6. Sign-extend the 8-bit value `1100 1010` to 16 bits and state the decimal values before and after.
7. Compute 16-bit: `16#0064` − `16#00C8` (that is, 100 − 200) using two's complement addition and give the signed result.
8. A Modbus register reads `16#FED4` and the device documentation states "signed, 0.01 °C per count." Compute the temperature.
9. Explain why negating −128 in an 8-bit two's complement system does not produce +128.
10. State the range of a 24-bit two's complement integer.

**Answers**

1. +45 = `0010 1101`; invert → `1101 0010`; add 1 → `1101 0011` = `16#D3`.
2. MSB set, so negative: $-128 + 32 + 4 + 2 = -90$.
3. $1000 = 16\#03E8$; invert → `16#FC17`; add 1 → `16#FC18`. Check: $65536 - 1000 = 64536 = 16\#FC18$ ✓.
4. Unsigned: $13\cdot4096 + 8\cdot256 + 15\cdot16 + 0 = 53248 + 2048 + 240 = 55536$. Signed: $55536 - 65536 = -10000$.
5. `0101 1010` + `0011 0010` = `1000 1100` = −116 in signed 8-bit. Both operands are positive and the result is negative, so **overflow occurs** (true result +140 > +127).
6. `1100 1010` = $-128 + 64 + 8 + 2 = -54$. Sign extension → `1111 1111 1100 1010` = `16#FFCA` = −54. Value unchanged.
7. `16#0064` + `16#FF38` (−200) = `16#FF9C` = −100 ✓ (invert `FF9C` → `0063`, +1 → `0064` = 100, so −100).
8. $16\#FED4 = 65236$; $65236 - 65536 = -300$; $-300 \times 0.01 = -3.00\ ^\circ\text{C}$.
9. In 8 bits, −128 is `1000 0000`. Inverting gives `0111 1111`, and adding 1 gives `1000 0000` again, because +128 is outside the range −128 to +127. The result is −128 (overflow).
10. $-2^{23} = -8{,}388{,}608$ to $2^{23} - 1 = 8{,}388{,}607$.

---

### Conclusion

Two's complement is the universal representation for signed integers in PLCs and IEC 61131-3 types (`SINT`, `INT`, `DINT`, `LINT`). It gives a single zero, a range of $-2^{n-1}$ to $2^{n-1}-1$, and allows the same adder hardware to process signed and unsigned values. Reliable PLC programming with signed data depends on a few habits: always confirm the data type at each boundary (module, tag, network driver, HMI), promote to wider types before intermediate arithmetic that could overflow, use sign extension (never zero extension) when widening signed values, be careful with the asymmetric minimum value, and check the target platform's documented overflow, rounding, and conversion behavior.

**Next Steps**

Continue with floating-point representation (IEEE 754 `REAL` and `LREAL`), where sign, exponent, and mantissa fields replace two's complement for non-integer values, and with analog I/O scaling, which applies signed integer arithmetic directly to real-world signals.

**Related Topics**

- Binary, octal, and hexadecimal number systems
- Binary coded decimal (BCD)
- IEEE 754 floating-point representation (`REAL` and `LREAL`)
- IEC 61131-3 elementary data types and implicit/explicit type conversion
- Bitwise operations: AND, OR, XOR, NOT, shift, and rotate
- Analog input and output scaling, resolution, and raw count formats
- Offset binary and other bipolar converter output formats
- Fixed-point arithmetic and engineering-unit scaling
- Counter and accumulator rollover handling
- Byte order and word order in Modbus, PROFIBUS, PROFINET, and EtherNet/IP
- Overflow, underflow, and arithmetic status flags in PLC instruction sets
- Gray code and absolute encoder data formats
## Signed Integers and Twos Complement


### Overview

Hardware stores only bits, and a bit pattern has no inherent sign. To represent negative numbers, a convention must assign meaning to the patterns. Nearly all modern PLCs, CPUs, and fieldbus devices use **two's complement** for signed integers, because it lets the same adder circuit handle positive and negative values and has a single representation of zero.

In PLC work, signed integers appear in:

- **Analog scaling**, where bipolar inputs (for example −10 V to +10 V) return negative raw counts.
- **Position and velocity values** from servo drives, where direction is encoded by sign.
- **Error and deviation calculations** in PID loops, where the error can be negative.
- **Counters and accumulators** that count up and down.
- **Fieldbus and Modbus registers** that carry signed 16-bit or 32-bit values.
- **Temperature, offset, and trim values** that can fall below zero.

**Key Points**

- A signed integer of $n$ bits in two's complement covers the range $-2^{n-1}$ to $2^{n-1}-1$.
- The most significant bit (MSB) is the **sign bit**: 0 means non-negative, 1 means negative. It also carries a negative weight of $-2^{n-1}$.
- Negation is performed by **inverting all bits and adding 1**.
- Addition and subtraction use the same hardware as unsigned arithmetic. Only the interpretation of the result changes.
- The range is **asymmetric**: there is one more negative value than positive value, and negating the most negative value overflows.
- The same bit pattern is a different number as signed versus unsigned, so data type mismatches silently corrupt values.
- Converting to a wider type requires **sign extension**, not zero padding.
- Overflow handling varies by platform, so confirm instruction behavior in the vendor documentation.

---

### Why Signed Representations Are Needed

An unsigned $n$-bit word holds only 0 to $2^n - 1$. Any quantity that can go below zero needs a convention to mark negative values. Three historical schemes exist:

| Scheme | Negative number method | Zero representations | Arithmetic hardware | Modern use |
| --- | --- | --- | --- | --- |
| Sign-magnitude | Sign bit plus magnitude bits | Two (+0 and −0) | Needs separate sign logic | Floating-point sign, some device protocols |
| One's complement | Invert all bits of the positive value | Two (+0 and −0) | Needs end-around carry | Historical, checksums |
| **Two's complement** | Invert all bits and add 1 | **One** | **Same adder as unsigned** | **Standard for integers** |

#### Sign-Magnitude

The MSB is the sign, and the remaining bits hold the absolute value.

**Example**

Represent +5 and −5 in 8-bit sign-magnitude.

**Output**

- +5 = `0000 0101`
- −5 = `1000 0101`
- Two zeros exist: `0000 0000` (+0) and `1000 0000` (−0).

Some analog modules and encoders use sign-magnitude for their raw data, so check the datasheet before assuming two's complement.

#### One's Complement

A negative value is formed by inverting every bit of the positive value.

**Example**

Represent −5 in 8-bit one's complement.

**Output**

- +5 = `0000 0101`
- −5 = `1111 1010`
- Zero has two forms: `0000 0000` and `1111 1111`.

#### Two's Complement

Two's complement removes the double zero and allows ordinary binary addition to work for signed values. The rest of this reference concentrates on it.

---

### Two's Complement Fundamentals

#### Weighted Definition

For an $n$-bit two's complement integer with bits $d_{n-1} d_{n-2} \dots d_0$:

$$N = -d_{n-1}\cdot 2^{n-1} + \sum_{i=0}^{n-2} d_i \cdot 2^{i}$$

The MSB has weight $-2^{n-1}$ and every other bit has its usual positive weight.

**8-bit weights:**

| Bit position | 7 | 6 | 5 | 4 | 3 | 2 | 1 | 0 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Weight | −128 | 64 | 32 | 16 | 8 | 4 | 2 | 1 |

**Example**

Interpret `2#1101_0011` as an 8-bit two's complement value.

**Output**

$$-128 + 64 + 16 + 2 + 1 = -45$$

The value is −45.

#### Range

$$-2^{n-1} \le N \le 2^{n-1} - 1$$

| IEC 61131-3 Type | Bits | Minimum | Maximum |
| --- | --- | --- | --- |
| `SINT` | 8 | −128 | 127 |
| `INT` | 16 | −32,768 | 32,767 |
| `DINT` | 32 | −2,147,483,648 | 2,147,483,647 |
| `LINT` | 64 | $-2^{63}$ | $2^{63}-1$ |

The unsigned counterparts (`USINT`, `UINT`, `UDINT`, `ULINT`) cover 0 to $2^n - 1$ with the same number of bit patterns.

The range is **asymmetric**. There is no positive counterpart for −32,768 in a 16-bit `INT`, since +32,768 does not fit.

#### Sign Bit

| MSB | Meaning |
| --- | --- |
| 0 | Value is zero or positive |
| 1 | Value is negative |

The MSB works as a sign indicator, but it is also a weighted bit. Changing only the MSB of `0000 0101` (+5) gives `1000 0101`, which is −123 in 8-bit two's complement, not −5.

#### Pattern Layout (8-bit)

| Bit pattern | Hex | Value |
| --- | --- | --- |
| `0111 1111` | `16#7F` | +127 (maximum) |
| `0111 1110` | `16#7E` | +126 |
| `0000 0001` | `16#01` | +1 |
| `0000 0000` | `16#00` | 0 |
| `1111 1111` | `16#FF` | −1 |
| `1111 1110` | `16#FE` | −2 |
| `1000 0001` | `16#81` | −127 |
| `1000 0000` | `16#80` | −128 (minimum) |

A quick recognition rule: **`16#FF`, `16#FFFF`, and `16#FFFF_FFFF` are −1** in the matching signed type, and **`16#80`, `16#8000`, and `16#8000_0000` are the minimum value**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 330" width="680" height="330" font-family="Arial, sans-serif" font-size="13">
<rect width="680" height="330" fill="#ffffff" />
<text x="340" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">4-bit Two's Complement Number Circle (svg_diagram)</text>
<circle cx="340" cy="175" r="110" fill="none" stroke="#999999" stroke-width="1.5" />
<g font-size="12" font-weight="bold" text-anchor="middle">
<circle cx="340" cy="65" r="22" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="340" y="63" fill="#111111">0000</text><text x="340" y="76" fill="#2e7d32">0</text>
<circle cx="397" cy="75" r="22" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="397" y="73" fill="#111111">0001</text><text x="397" y="86" fill="#2e7d32">+1</text>
<circle cx="442" cy="106" r="22" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="442" y="104" fill="#111111">0010</text><text x="442" y="117" fill="#2e7d32">+2</text>
<circle cx="468" cy="152" r="22" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="468" y="150" fill="#111111">0011</text><text x="468" y="163" fill="#2e7d32">+3</text>
<circle cx="468" cy="205" r="22" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="468" y="203" fill="#111111">0100</text><text x="468" y="216" fill="#2e7d32">+4</text>
<circle cx="442" cy="250" r="22" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="442" y="248" fill="#111111">0101</text><text x="442" y="261" fill="#2e7d32">+5</text>
<circle cx="397" cy="280" r="22" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="397" y="278" fill="#111111">0110</text><text x="397" y="291" fill="#2e7d32">+6</text>
<circle cx="340" cy="290" r="22" fill="#fff8e1" stroke="#ef6c00" stroke-width="1.5" />
<text x="340" y="288" fill="#111111">0111</text><text x="340" y="301" fill="#ef6c00">+7</text>
<circle cx="283" cy="280" r="22" fill="#ffebee" stroke="#c62828" stroke-width="1.5" />
<text x="283" y="278" fill="#111111">1000</text><text x="283" y="291" fill="#c62828">−8</text>
<circle cx="238" cy="250" r="22" fill="#ffebee" stroke="#c62828" stroke-width="1.5" />
<text x="238" y="248" fill="#111111">1001</text><text x="238" y="261" fill="#c62828">−7</text>
<circle cx="212" cy="205" r="22" fill="#ffebee" stroke="#c62828" stroke-width="1.5" />
<text x="212" y="203" fill="#111111">1010</text><text x="212" y="216" fill="#c62828">−6</text>
<circle cx="212" cy="152" r="22" fill="#ffebee" stroke="#c62828" stroke-width="1.5" />
<text x="212" y="150" fill="#111111">1011</text><text x="212" y="163" fill="#c62828">−5</text>
<circle cx="238" cy="106" r="22" fill="#ffebee" stroke="#c62828" stroke-width="1.5" />
<text x="238" y="104" fill="#111111">1100</text><text x="238" y="117" fill="#c62828">−4</text>
<circle cx="283" cy="75" r="22" fill="#ffebee" stroke="#c62828" stroke-width="1.5" />
<text x="283" y="73" fill="#111111">1101</text><text x="283" y="86" fill="#c62828">−3</text>
</g>
<text x="340" y="180" text-anchor="middle" font-size="12" fill="#333333">Counting up past +7</text>
<text x="340" y="196" text-anchor="middle" font-size="12" fill="#c62828">wraps to −8</text>
<text x="90" y="170" text-anchor="middle" font-size="12" fill="#c62828">Negative half</text>
<text x="590" y="170" text-anchor="middle" font-size="12" fill="#2e7d32">Non-negative half</text>
</svg>

The circle shows why overflow wraps: adding 1 to +7 (`0111`) gives `1000`, which is −8. The patterns −2 and −1 are omitted from the figure for space; they sit between −3 (`1101`) and 0 (`0000`) as `1110` and `1111`.

---

### Negation: Invert and Add One

To negate a two's complement value, invert every bit, then add 1:

$$-N = \sim N + 1$$

An equivalent identity for an $n$-bit word is:

$$-N \equiv 2^{n} - N \pmod{2^{n}}$$

**Example**

Find the 8-bit two's complement of +45 (that is, −45).

**Output**

- +45 = `0010 1101`
- Invert: `1101 0010`
- Add 1: `1101 0011`
- Result: `2#1101_0011` = `16#D3`, which is −45.

Negating again returns to the original:

- `1101 0011` inverted is `0010 1100`, plus 1 gives `0010 1101` = +45.

#### Shortcut: Copy Up to the First 1

Scan from the LSB toward the MSB. Copy every bit up to and including the first 1, then invert all remaining bits.

**Example**

Negate `0010 1100` (+44).

**Output**

- From the right: `0` (copy), `0` (copy), `1` (copy, this is the first 1).
- The remaining bits `0 1 0 1 0` (reading left to right: `00101`) are inverted, so `00101` becomes `11010`.
- Result: `1101 0100` = −44.

#### Negating Zero and the Minimum Value

- Negating 0: `0000 0000` inverted is `1111 1111`, plus 1 gives `1 0000 0000`. The carry out of the MSB is discarded, leaving `0000 0000` = 0. Zero is its own negative.
- Negating the minimum value: `1000 0000` (−128) inverted is `0111 1111`, plus 1 gives `1000 0000`. The result is −128 again. **−(−128) cannot be represented in 8 bits**, so negation overflows.

The same issue occurs for `INT` (−32,768) and `DINT` (−2,147,483,648). Taking `ABS` of the most negative value may return the same negative number, and the behavior varies by platform and instruction.

---

### Converting Between Decimal and Two's Complement

#### Decimal to Two's Complement

1. If the value is non-negative, convert it to binary and pad with leading zeros to $n$ bits.
2. If the value is negative, convert its absolute value to binary, pad to $n$ bits, invert all bits, and add 1.

Alternatively, for a negative value, compute $N + 2^n$ and write the result in binary.

**Example**

Convert −1,000 to a 16-bit two's complement word.

**Output**

- Method 1: 1000 = `0000 0011 1110 1000` = `16#03E8`. Invert: `1111 1100 0001 0111` = `16#FC17`. Add 1: `16#FC18`.
- Method 2: $-1000 + 65536 = 64536 = 16\#FC18$. Both agree.

The 16-bit pattern is `1111 1100 0001 1000` = `16#FC18`.

#### Two's Complement to Decimal

1. If the MSB is 0, read the pattern as an ordinary unsigned binary number.
2. If the MSB is 1, either apply the weighted formula with the negative MSB, or negate the pattern (invert and add 1) and attach a minus sign.

**Example**

Interpret the 16-bit word `16#F830`.

**Output**

- MSB is 1, so the value is negative.
- Invert `1111 1000 0011 0000` to get `0000 0111 1100 1111`, then add 1 to get `0000 0111 1101 0000` = `16#07D0` = 2000.
- The value is −2000.
- Check by unsigned conversion: $16\#F830 = 63536$, and $63536 - 65536 = -2000$. ✔

#### Quick Rule Between Signed and Unsigned Interpretations

For an $n$-bit word with unsigned value $U$:

$$S = \begin{cases} U & U < 2^{n-1} \\ U - 2^{n} & U \ge 2^{n-1} \end{cases}$$

| 16-bit hex | Unsigned (`UINT`) | Signed (`INT`) |
| --- | --- | --- |
| `16#0000` | 0 | 0 |
| `16#7FFF` | 32,767 | 32,767 |
| `16#8000` | 32,768 | −32,768 |
| `16#8001` | 32,769 | −32,767 |
| `16#FFFE` | 65,534 | −2 |
| `16#FFFF` | 65,535 | −1 |

```mermaid
flowchart TD
    A["Decimal integer N, width n bits"] --> B{"N within range -2^(n-1) to 2^(n-1)-1?"}
    B -->|No| X["Does not fit: use a wider type or saturate"]
    B -->|Yes| C{"N negative?"}
    C -->|No| D["Convert N to binary, pad with leading zeros to n bits"]
    C -->|Yes| E["Convert |N| to binary, pad to n bits"]
    E --> F["Invert all bits"]
    F --> G["Add 1, discard any carry out of the MSB"]
    D --> H["Two's complement word"]
    G --> H
```

---

### Arithmetic with Two's Complement

#### Addition

Add as if the values were unsigned and **discard the carry out of the MSB**. The result is correct if it is within range.

**Example**

Add +25 and −45 in 8-bit two's complement.

**Output**

```plaintext
  0001 1001   (+25)
+ 1101 0011   (-45)
-----------
  1110 1100   (-20)
```

- `1110 1100`: $-128 + 64 + 32 + 8 + 4 = -20$. ✔

#### Subtraction

Subtraction is addition of the negated subtrahend:

$$A - B = A + (\sim B + 1)$$

**Example**

Compute 50 − 70 in 8-bit two's complement.

**Output**

- +50 = `0011 0010`
- +70 = `0100 0110`, so −70 = `1011 1010`
- `0011 0010 + 1011 1010 = 1110 1100` = −20. ✔

This is why a CPU needs no separate subtractor: one adder with an inverter on one input and a carry-in of 1 handles both operations.

#### Multiplication and Division

- Multiplication of signed values needs sign handling. A product of two $n$-bit numbers can need up to $2n$ bits, so PLC instructions often place the result in a wider destination or set an overflow flag when the result does not fit.
- Signed integer division in most PLCs **truncates toward zero**, so $-7 / 2 = -3$ (not −4). The remainder takes the sign of the dividend in many implementations, so $-7 \bmod 2$ may be −1. Modulo and rounding conventions vary by vendor and instruction, so check the manual.

**Example**

Divide −7 by 2 with integer truncation toward zero.

**Output**

- Quotient: −3
- Remainder: −1 (since $2\times(-3) + (-1) = -7$)
- A floor-division platform would give −4 with remainder +1, so confirm the platform's behavior.

#### Shifts

| Operation | Effect on a signed value |
| --- | --- |
| Shift left | Multiplies by 2 per place, if no overflow occurs |
| **Arithmetic** shift right | Divides by 2 per place, rounding toward negative infinity, and **copies the sign bit** into the vacated MSB |
| **Logical** shift right | Fills the vacated MSB with 0, which turns a negative value into a large positive value |

**Example**

Shift the 8-bit value −20 (`1110 1100`) right by 2 places.

**Output**

- Arithmetic: `1111 1011` = −5 (sign preserved).
- Logical: `0011 1011` = +59 (sign lost).

[Unverified] IEC 61131-3 `SHR` is defined for bit-string types (`BYTE`, `WORD`, `DWORD`), and whether a vendor's shift instruction is arithmetic or logical on signed integer types varies. Test the behavior on the target platform before relying on it for negative values.

---

### Overflow and Wrap-Around

**Overflow** occurs when a result cannot be represented in the destination width.

#### Overflow Rule

For addition, signed overflow happens when:

- Two **positive** operands give a **negative** result, or
- Two **negative** operands give a **positive** result.

Adding operands of opposite signs can never overflow. In hardware, the overflow flag is set when the carry into the MSB differs from the carry out of the MSB:

$$V = C_{in,\,MSB} \oplus C_{out,\,MSB}$$

**Example**

Add 100 and 50 in 8-bit signed arithmetic.

**Output**

```plaintext
  0110 0100   (+100)
+ 0011 0010   ( +50)
-----------
  1001 0110   (-106 as signed)
```

- True sum is 150, which exceeds 127. The stored result is `1001 0110` = −106, because $150 - 256 = -106$.
- Two positive operands produced a negative result, so overflow occurred.

#### Carry vs. Overflow

| Flag | Meaning | Applies to |
| --- | --- | --- |
| Carry | The unsigned result exceeded the width | Unsigned arithmetic |
| Overflow | The signed result exceeded the range | Signed arithmetic |

The same addition can set one, both, or neither flag. For example, `16#FF + 16#01` produces a carry (unsigned 255 + 1 = 256) but no signed overflow (−1 + 1 = 0).

#### PLC Behavior on Overflow

Behavior differs between platforms and instructions:

| Behavior | Description |
| --- | --- |
| Wrap-around | The result silently wraps modulo $2^n$ |
| Status bit set | A math-overflow or carry bit is set, and the program must test it |
| Saturation | The result clamps to the minimum or maximum value |
| Fault | The controller raises a minor or major fault |

[Unverified] Which behavior applies depends on the vendor, the instruction (`ADD`, `MUL`, `INC`, counters), and the configuration. Verify in the instruction reference and test the edge cases.

**Example**

A 16-bit `INT` counter holds 32,767 and increments once.

**Output**

- With wrap-around: the value becomes −32,768, and downstream logic sees a large negative number.
- A counter that must exceed 32,767 should use `DINT`, an unsigned type, or an explicit overflow guard.

```iecst
(* Guard an INT increment against signed overflow *)
IF Count < 32767 THEN
    Count := Count + 1;
ELSE
    CountSaturated := TRUE;   (* hold at maximum and flag it *)
END_IF;
```

#### Safe Intermediate Arithmetic

Intermediate results are the most frequent source of hidden overflow. Computing $A \times B / C$ with `INT` operands can overflow in the product even if the final answer fits.

**Example**

Scale a raw value of 20,000 by 100 and divide by 32,767 using `INT` math.

**Output**

- Product: $20000 \times 100 = 2{,}000{,}000$, which exceeds 32,767 and wraps in an `INT`.
- Converting to `DINT` before multiplying gives $2{,}000{,}000 / 32{,}767 \approx 61$ (integer result 61), which is correct.

```iecst
(* Widen before multiplying to avoid intermediate overflow *)
ScaledPct := DINT_TO_INT( (INT_TO_DINT(Raw) * 100) / 32767 );
```

---

### Sign Extension and Truncation

#### Sign Extension

When a signed value moves to a wider type, the sign bit must be replicated into the new upper bits so that the numeric value stays the same.

| Source (`INT`) | Hex (16-bit) | Correct `DINT` (sign-extended) | Incorrect (zero-extended) |
| --- | --- | --- | --- |
| +5 | `16#0005` | `16#0000_0005` = +5 | `16#0000_0005` = +5 |
| −2 | `16#FFFE` | `16#FFFF_FFFE` = −2 | `16#0000_FFFE` = +65,534 |
| −32,768 | `16#8000` | `16#FFFF_8000` = −32,768 | `16#0000_8000` = +32,768 |

**Example**

Two 16-bit registers are combined into a 32-bit value by a naive word concatenation of a single signed word.

**Output**

If a negative `INT` of −2 (`16#FFFE`) is moved into the low word of a `DWORD` with the high word set to 0, the result is `16#0000_FFFE` = 65,534, not −2. The high word should be `16#FFFF`. Using the platform's typed conversion `INT_TO_DINT` performs sign extension correctly, whereas copying raw words does not.

#### Truncation

Moving a value into a narrower type discards the upper bits. The result is correct only when the value fits.

**Example**

Convert `DINT` 70,000 to `INT`.

**Output**

- 70,000 = `16#0001_1170`. Keeping the low 16 bits gives `16#1170` = 4,464.
- The program receives 4,464 with no error, unless the platform raises a fault on out-of-range conversion.

Check range before narrowing conversions.

```iecst
(* Range-check before a narrowing conversion *)
IF (BigValue >= -32768) AND (BigValue <= 32767) THEN
    SmallValue := DINT_TO_INT(BigValue);
ELSE
    ConversionFault := TRUE;
END_IF;
```

---

### Signed vs. Unsigned Data Type Pitfalls

#### Comparisons

Comparing a signed and an unsigned value in the same expression can give surprising results if the platform converts implicitly.

**Example**

Compare an `INT` value −1 with a `UINT` value 5.

**Output**

- If −1 is reinterpreted as `UINT` (`16#FFFF` = 65,535), then `-1 < 5` evaluates FALSE.
- IEC 61131-3 is strongly typed and normally requires explicit conversion between signed and unsigned types, which helps, but some vendors permit implicit conversions. Always convert explicitly.

#### Analog Raw Values

Many analog input modules report raw counts as a signed 16-bit integer, so a bipolar input returns negative values. Others report unsigned counts.

| Module Mode | Typical Raw Range (vendor specific) | Type |
| --- | --- | --- |
| 4–20 mA | 0 to 32,767 (or a scaled range such as 6,400 to 32,000) | Often signed `INT` |
| 0–10 V | 0 to 32,767 | Often signed `INT` |
| ±10 V | −32,768 to +32,767 | Signed `INT` |
| Raw counts | 0 to 65,535 | Sometimes unsigned `UINT` |

[Unverified] Exact raw ranges and data types vary by module and configuration. Check the module data sheet.

**Example**

A ±10 V analog input returns −32,768 to 32,767 for −10 V to +10 V. The raw value read is `16#C000`.

**Output**

- `16#C000` as signed 16-bit: $49152 - 65536 = -16384$.
- Voltage: $\dfrac{-16384}{32768} \times 10\ \text{V} = -5.0\ \text{V}$.

```iecst
(* Scale a +/-10 V raw INT count to volts *)
VAR
    RawIn   AT %IW2 : INT;
    Volts           : REAL;
END_VAR

Volts := INT_TO_REAL(RawIn) * 10.0 / 32768.0;
```

#### Raw Words Read into the Wrong Type

If a bipolar value is read into a `WORD` or `UINT`, a negative value appears as a large positive number.

**Example**

A servo drive sends velocity −150 rpm as a 16-bit word. A program reads it into a `UINT`.

**Output**

- −150 = `16#FF6A` = 65,386 as unsigned.
- The motion logic sees 65,386 rpm. Declaring the variable as `INT` (or converting with `WORD_TO_INT`) restores −150.

#### Bit Strings vs. Integers

`BYTE`, `WORD`, and `DWORD` are **bit-string types** with no sign. `SINT`, `INT`, and `DINT` are signed numeric types. Arithmetic, comparison, and scaling belong on numeric types, and bit operations (AND, OR, shifts) belong on bit-string types. Conversion functions such as `WORD_TO_INT` reinterpret the pattern and do not change the bits.

```iecst
(* Reinterpret a raw WORD as a signed INT *)
VAR
    RawWord AT %IW0 : WORD;
    Signed          : INT;
END_VAR

Signed := WORD_TO_INT(RawWord);   (* 16#FFFE becomes -2 *)
```

[Unverified] Some vendors require a different function name or a type-cast operator for this reinterpretation. Use the platform's documented method.

---

### Signed Integers in Communication

#### Modbus and Register Data

A Modbus register is 16 bits with no inherent type. The device manual defines whether a register is signed or unsigned. A signed temperature of −5.0 °C stored with a scale factor of 10 is the integer −50, or `16#FFCE`.

**Example**

A temperature register reads `16#FFCE` with a documented scale of 0.1 °C per count and signed 16-bit encoding.

**Output**

- `16#FFCE` = $65486 - 65536 = -50$
- Temperature = $-50 \times 0.1 = -5.0\ °\text{C}$
- Read as unsigned, the same register would show 65,486 counts, or 6,548.6 °C.

#### 32-Bit Signed Values Across Two Registers

A 32-bit signed value occupies two registers. The **high word carries the sign**, and the word order varies by device.

**Example**

The value −100,000 is `16#FFFE_7960` as a 32-bit two's complement integer.

**Output**

- High word first: register N = `16#FFFE`, register N+1 = `16#7960`.
- Low word first: register N = `16#7960`, register N+1 = `16#FFFE`.
- A program that combines them in the wrong order reads `16#7960_FFFE` = 2,036,268,030 (positive and meaningless).

Always confirm the device's word order, along with its byte order.

#### Protocol Datatype Names

| Notation | Meaning |
| --- | --- |
| `INT16`, `S16`, `SWORD` | 16-bit signed |
| `UINT16`, `U16` | 16-bit unsigned |
| `INT32`, `S32`, `DINT` | 32-bit signed |
| `UINT32`, `U32`, `UDINT` | 32-bit unsigned |

---

### Two's Complement in PLC Applications

#### PID Error Calculation

The error signal is `SP - PV`, which is naturally signed. It must be held in a signed type.

```iecst
(* Signed error and clamped output *)
VAR
    SP, PV  : INT;
    Error   : DINT;      (* wider type avoids overflow when SP and PV have opposite signs *)
    Output  : INT;
END_VAR

Error := INT_TO_DINT(SP) - INT_TO_DINT(PV);
Output := DINT_TO_INT(LIMIT(-32768, Error * 2, 32767));
```

#### Up/Down Counting and Position

Position counters on bidirectional conveyors or axes need signed counters. A position that decrements below zero is valid, and it must not wrap to a large unsigned value.

**Example**

An axis position counter in an unsigned `UINT` is decremented from 0.

**Output**

- Result: 65,535 instead of −1, and the motion control treats this as a very large forward position.
- Use a signed type (`INT` or `DINT`) for position, and consider `DINT` or `LINT` for long travel at fine resolution.

#### Deviation and Alarm Limits

Low-low and high-high limit comparisons for temperature or level can involve negative setpoints. Make sure the limits and process values are the same signed type.

#### Rollover Handling for Free-Running Counters

Free-running unsigned counters (for timing or encoder wrap) are often subtracted using modular arithmetic. Because two's complement arithmetic is modulo $2^n$, the difference of two wrapping counters is still correct when interpreted in the right signed type.

**Example**

An 8-bit free-running counter reads 250 at time 1 and 5 at time 2, after wrapping once.

**Output**

- Difference: `5 - 250 = -245`, which in 8-bit arithmetic is $-245 + 256 = 11$ (`16#0B`), so 11 counts elapsed. ✔
- This works only if fewer than 256 counts pass between samples. Ambiguity arises if the counter can advance by a full range or more between reads.

---

### Worked Examples

#### Example 1: Decode a Signed Register

A drive status register holds `16#FF38`. Decode it as a signed 16-bit speed in rpm.

**Output**

- MSB is 1, so negative.
- Invert: `0000 0000 1100 0111` = `16#00C7`. Add 1: `16#00C8` = 200.
- Value: −200 rpm.
- Check: $65336 - 65536 = -200$. ✔

#### Example 2: Detect Overflow in Addition

Add 20,000 and 15,000 in `INT` arithmetic. State the stored result.

**Output**

- True sum: 35,000, which exceeds 32,767.
- Stored: $35000 - 65536 = -30536$.
- Two positive operands produced a negative result, so signed overflow occurred. Use `DINT` for the sum.

#### Example 3: Sign Extension of a Bipolar Offset

A calibration offset of −1500 is held as `INT` and must be added to a `DINT` accumulator.

**Output**

- −1500 = `16#FA24` in 16 bits.
- Sign-extended to 32 bits: `16#FFFF_FA24` = −1500.
- Zero-extended (wrong): `16#0000_FA24` = +64,036.
- Use `INT_TO_DINT` rather than moving raw words.

#### Example 4: Range of a 12-bit Signed ADC

A 12-bit signed ADC outputs a two's complement value in the lower 12 bits of a 16-bit word. The word reads `16#0F9C`. Find the signed value.

**Output**

- 12-bit field: `1111 1001 1100`. The MSB of the 12-bit field (bit 11) is 1, so it is negative.
- The 12-bit range is −2048 to +2047. Unsigned 12-bit value: $15\cdot256 + 9\cdot16 + 12 = 3996$.
- Signed: $3996 - 4096 = -100$.
- The upper 4 bits of the 16-bit word are not sign-extended, so a program that treats the word as `INT` reads +3996, which is wrong. Sign-extend from bit 11 first.

```iecst
(* Sign-extend a 12-bit two's complement field held in the low bits of a WORD *)
VAR
    RawWord   AT %IW4 : WORD;
    Field12           : WORD;
    Signed12          : INT;
END_VAR

Field12 := RawWord AND 16#0FFF;
IF (Field12 AND 16#0800) <> 0 THEN            (* bit 11 set means negative *)
    Signed12 := WORD_TO_INT(Field12 OR 16#F000);   (* fill the upper bits with 1s *)
ELSE
    Signed12 := WORD_TO_INT(Field12);
END_IF;
```

---

### Summary Reference

| Task | Method |
| --- | --- |
| Range of $n$-bit signed | $-2^{n-1}$ to $2^{n-1}-1$ |
| Negate | Invert all bits, add 1 |
| Signed value from unsigned $U$ | $U - 2^n$ if $U \ge 2^{n-1}$, otherwise $U$ |
| Add or subtract | Same adder as unsigned, discard carry out |
| Detect add overflow | Operands same sign, result different sign |
| Widen a type | Sign-extend (copy the sign bit upward) |
| Narrow a type | Range-check first, then truncate |
| Arithmetic shift right | Preserves sign, divides by $2^k$ rounding toward negative infinity |
| Reinterpret `WORD` as `INT` | Type-conversion function, bits unchanged |
| Divide | Usually truncates toward zero, but confirm on the platform |

---

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Reading signed data into an unsigned variable | Negative values appear as huge positives | Declare variables with the documented signedness |
| Reading unsigned counts into a signed variable | Values above 32,767 appear negative | Use `UINT` or `DINT` as needed |
| Overflow in intermediate calculations | Wrong scaled results with no error | Widen to `DINT` or `REAL` before multiplying |
| Zero-extending a negative value | Large positive number instead of negative | Use typed conversion functions that sign-extend |
| Taking `ABS` or negating −32,768 | Result remains negative | Guard the minimum value, or use a wider type |
| Treating the MSB as only a sign flag | Wrong value (−123 instead of −5 for `1000 0101`) | Use the weighted definition or invert-and-add-one |
| Assuming division rounds the same way on all platforms | Off-by-one differences for negative values | Test with negative operands |
| Using logical shift on signed data | Sign is lost | Use arithmetic shift or divide by $2^k$ |
| Wrong word order for 32-bit signed values | Meaningless values | Verify word order and byte order in the device manual |
| Counters that wrap silently | Sudden jump from +32,767 to −32,768 | Use wider types or overflow guards |
| 12-bit or 14-bit ADC data not sign-extended | Negative readings appear positive | Sign-extend from the device's true sign bit |

---

### Good Practice

1. **Declare the correct type** for every variable, and match it to the source device's documented encoding (signed or unsigned, width).
2. **Use signed types for anything that can go negative**, including errors, deviations, offsets, positions, and velocities.
3. **Widen before arithmetic.** Convert operands to `DINT` or `REAL` for scaling and accumulation, and narrow only after a range check.
4. **Use typed conversion functions** (`INT_TO_DINT`, `WORD_TO_INT`) rather than raw moves, so that sign extension happens correctly.
5. **Guard the edges.** Test the minimum value, the maximum value, 0, and −1 for every scaling and conversion routine.
6. **Handle overflow deliberately.** Decide whether each calculation should wrap, saturate, or fault, and implement that behavior explicitly instead of relying on platform defaults.
7. **Document bit-level layouts** for packed or partial-width signed fields, including the sign bit position.
8. **Verify against vendor documentation.** Overflow flags, rounding of negative division, shift behavior, and instruction names differ between platforms and software versions.

---

**Conclusion**

Two's complement is the standard encoding for signed integers because it gives one zero, a continuous number circle, and arithmetic that reuses the same hardware as unsigned addition. Its essential facts are a range of $-2^{n-1}$ to $2^{n-1}-1$, a sign bit with negative weight, negation by invert-and-add-one, and wrap-around at the range limits. In PLC programs the real risks come from mismatched data types, silent overflow, missing sign extension, and misread register layouts. Choosing correct types, widening before calculating, checking ranges, and confirming device encodings prevents the large, unflagged value errors these mistakes produce.

**Related Topics**

- Binary, octal, decimal, and hexadecimal number systems
- Binary coded decimal and Gray code
- Bitwise instructions: AND, OR, XOR, NOT, shift, and rotate
- IEEE 754 floating-point representation and precision limits
- Analog input scaling, resolution, and bipolar signal ranges
- Integer overflow, saturation, and math status flags in PLC instructions
- Modbus and fieldbus data types, byte order, and word order
- PID control and signed error handling
- Encoder position counting, rollover, and multi-turn values
- Fixed-point arithmetic and scaling with integer math
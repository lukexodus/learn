## Binary, Octal, Decimal, and Hexadecimal


### Overview

A **number system** (or numeral system) is a method of representing quantities using a set of symbols and positional rules. Humans work mostly in decimal, but digital hardware, including every PLC CPU, memory chip, and I/O module, stores and processes information as two-state signals (ON/OFF, 1/0). Binary, octal, and hexadecimal exist as ways of describing those two-state values at different levels of convenience.

In PLC work, number systems appear constantly:

- **Discrete I/O image tables** hold one bit per input or output point.
- **Data registers** hold 16-bit, 32-bit, or 64-bit words that may be displayed in decimal, hexadecimal, or binary.
- **Addresses** in some platforms are written in octal (older Allen-Bradley PLC-5 and SLC 500 rack/group/terminal addressing) or in hexadecimal (memory maps, Modbus registers in some tools, error codes).
- **Analog modules** return raw counts (for example 0 to 32767) that must be scaled to engineering units.
- **Communication frames** (Modbus, EtherNet/IP, PROFINET) are inspected as hexadecimal bytes.
- **Fault and status words** pack many diagnostic flags into one register, read bit by bit.
- **Literals in IEC 61131-3** use prefixes such as `2#`, `8#`, and `16#` to state the base.

**Key Points**

- A **positional number system** assigns each digit a weight equal to a power of the base (radix).
- **Binary (base 2)** is the native representation of digital hardware, **octal (base 8)** groups binary in 3-bit sets, **decimal (base 10)** is the human-facing format, and **hexadecimal (base 16)** groups binary in 4-bit sets.
- One hexadecimal digit corresponds exactly to one **nibble** (4 bits), and two hexadecimal digits correspond exactly to one **byte** (8 bits).
- Conversions between binary, octal, and hexadecimal are simple grouping operations, and conversions involving decimal require multiplication or division.
- The same bit pattern can mean different values depending on the **data type** (unsigned, signed, BCD, floating-point), so the base describes only how the value is written, not what it means.
- Always confirm the notation and data type used by the specific PLC platform, since conventions vary.

---

### Positional Number Systems

In a positional system with base $b$, a number with digits $d_{n-1} d_{n-2} \dots d_1 d_0$ has the value:

$$N = \sum_{i=0}^{n-1} d_i \cdot b^{\,i}$$

For numbers with a fractional part, digits to the right of the radix point have negative exponents:

$$N = \sum_{i=-m}^{n-1} d_i \cdot b^{\,i}$$

Each digit must satisfy $0 \le d_i \le b-1$.

| System | Base | Valid Digits | Common Notation Examples | Typical PLC Use |
| --- | --- | --- | --- | --- |
| Binary | 2 | 0, 1 | `2#1010`, `0b1010`, `1010₂` | Bit-level status, masks, I/O patterns |
| Octal | 8 | 0–7 | `8#17`, `017`, `17₈` | Legacy I/O addressing, some older systems |
| Decimal | 10 | 0–9 | `15`, `15₁₀` | Setpoints, counts, process values |
| Hexadecimal | 16 | 0–9, A–F | `16#0F`, `0x0F`, `0Fh`, `0F₁₆` | Memory addresses, raw words, protocol data |

#### Digit Values for Hexadecimal

Hexadecimal needs sixteen symbols, so the letters A through F stand for the values 10 through 15.

| Hex | A | B | C | D | E | F |
| --- | --- | --- | --- | --- | --- | --- |
| Decimal | 10 | 11 | 12 | 13 | 14 | 15 |

---

### Binary (Base 2)

#### Bits, Nibbles, Bytes, and Words

| Unit | Size | Number of Distinct Values | IEC 61131-3 Type | Typical Range (unsigned) |
| --- | --- | --- | --- | --- |
| Bit | 1 bit | 2 | `BOOL` | 0 to 1 |
| Nibble | 4 bits | 16 | (no standard type) | 0 to 15 |
| Byte | 8 bits | 256 | `BYTE` | 0 to 255 |
| Word | 16 bits | 65,536 | `WORD` | 0 to 65,535 |
| Double word | 32 bits | 4,294,967,296 | `DWORD` | 0 to 4,294,967,295 |
| Long word | 64 bits | $2^{64}$ | `LWORD` | 0 to $2^{64}-1$ |

The number of distinct values for $n$ bits is:

$$\text{values} = 2^{n}$$

The largest unsigned value is $2^{n} - 1$.

The **least significant bit (LSB)** is the rightmost bit (bit 0, weight 1). The **most significant bit (MSB)** is the leftmost bit (bit $n-1$). Bit numbering conventions are consistent across most platforms (bit 0 is the LSB), but some PLCs display bits in different orders on screens, so confirm in the software.

#### Binary Place Values (8-bit Byte)

| Bit position | 7 | 6 | 5 | 4 | 3 | 2 | 1 | 0 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Weight ($2^i$) | 128 | 64 | 32 | 16 | 8 | 4 | 2 | 1 |

**Example**

Interpret the byte `2#10110101`.

**Output**

$$1\cdot128 + 0\cdot64 + 1\cdot32 + 1\cdot16 + 0\cdot8 + 1\cdot4 + 0\cdot2 + 1\cdot1 = 128+32+16+4+1 = 181$$

The decimal value is 181.

#### Powers of Two Reference

| $n$ | $2^n$ | Common Meaning |
| --- | --- | --- |
| 0 | 1 | Bit 0 |
| 1 | 2 |  |
| 2 | 4 |  |
| 3 | 8 |  |
| 4 | 16 | One nibble |
| 5 | 32 |  |
| 6 | 64 |  |
| 7 | 128 |  |
| 8 | 256 | One byte |
| 10 | 1,024 | "1 K" in binary prefix usage |
| 12 | 4,096 | 12-bit ADC range |
| 15 | 32,768 | Signed 16-bit boundary |
| 16 | 65,536 | One word |
| 20 | 1,048,576 | "1 M" in binary prefix usage |
| 32 | 4,294,967,296 | One double word |

Memorizing the powers of two up to $2^{16}$ speeds up most manual conversions.

---

### Octal (Base 8)

Octal uses the digits 0 through 7. Each octal digit equals exactly 3 binary bits.

| Octal | Binary |
| --- | --- |
| 0 | 000 |
| 1 | 001 |
| 2 | 010 |
| 3 | 011 |
| 4 | 100 |
| 5 | 101 |
| 6 | 110 |
| 7 | 111 |

Octal is less common today than hexadecimal, but it appears in:

- **Legacy Allen-Bradley PLC-5 and SLC 500 addressing**, where rack, group, and terminal numbers follow octal numbering, so the digits 8 and 9 never appear in I/O addresses on those platforms.
- **Unix-style file permission notation** in some embedded Linux-based controllers.
- Some historical industrial computers and display systems.

**Example**

A legacy input address reads `I:012/07` in an octal-addressed system.

**Output**

- Rack/group part `012` in octal: $1\cdot8 + 2 = 10$ in decimal.
- Terminal `07` in octal: 7 in decimal.
- Because 8 and 9 are not valid octal digits, an address such as `I:018` cannot exist on such a platform.

[Unverified] Exact addressing rules (which fields are octal, which are decimal) differ between processor families and software versions, so confirm in the platform's addressing manual.

**Octal weights ($8^i$):**

| Position | 3 | 2 | 1 | 0 |
| --- | --- | --- | --- | --- |
| Weight | 512 | 64 | 8 | 1 |

---

### Decimal (Base 10)

Decimal uses digits 0 through 9 and place weights that are powers of 10.

| Position | 4 | 3 | 2 | 1 | 0 |
| --- | --- | --- | --- | --- | --- |
| Weight ($10^i$) | 10,000 | 1,000 | 100 | 10 | 1 |

Decimal is the format in which engineers and operators define setpoints, process limits, timer presets, and production counts. PLC programming software normally displays values in decimal by default, and a HMI/SCADA operator display usually shows only decimal values or engineering units.

---

### Hexadecimal (Base 16)

Hexadecimal uses the digits 0–9 and A–F. Each hex digit equals exactly 4 binary bits (one nibble), which makes it a compact and error-resistant way to write binary data.

| Hex | Binary | Decimal |  | Hex | Binary | Decimal |
| --- | --- | --- | --- | --- | --- | --- |
| 0 | 0000 | 0 |  | 8 | 1000 | 8 |
| 1 | 0001 | 1 |  | 9 | 1001 | 9 |
| 2 | 0010 | 2 |  | A | 1010 | 10 |
| 3 | 0011 | 3 |  | B | 1011 | 11 |
| 4 | 0100 | 4 |  | C | 1100 | 12 |
| 5 | 0101 | 5 |  | D | 1101 | 13 |
| 6 | 0110 | 6 |  | E | 1110 | 14 |
| 7 | 0111 | 7 |  | F | 1111 | 15 |

**Hexadecimal weights ($16^i$):**

| Position | 3 | 2 | 1 | 0 |
| --- | --- | --- | --- | --- |
| Weight | 4096 | 256 | 16 | 1 |

**Example**

Convert `16#2F9C` to decimal.

**Output**

$$2\cdot4096 + 15\cdot256 + 9\cdot16 + 12\cdot1 = 8192 + 3840 + 144 + 12 = 12188$$

The decimal value is 12188.

A 16-bit word is exactly four hex digits, a 32-bit double word is exactly eight, and a byte is exactly two. This is why hexadecimal is the standard display format for raw memory, communication frames, and register dumps.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="Arial, sans-serif" font-size="13">
<rect width="640" height="260" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">One 16-bit Word in Binary and Hexadecimal (svg_diagram)</text>
<g stroke="#333333" stroke-width="1.5">
<rect x="40" y="60" width="140" height="40" fill="#e3f2fd" />
<rect x="180" y="60" width="140" height="40" fill="#e8f5e9" />
<rect x="320" y="60" width="140" height="40" fill="#fff8e1" />
<rect x="460" y="60" width="140" height="40" fill="#fce4ec" />
</g>
<g font-size="18" font-weight="bold" text-anchor="middle" fill="#111111">
<text x="110" y="87">0010</text>
<text x="250" y="87">1111</text>
<text x="390" y="87">1001</text>
<text x="530" y="87">1100</text>
</g>
<g font-size="12" text-anchor="middle" fill="#333333">
<text x="110" y="52">bits 15–12</text>
<text x="250" y="52">bits 11–8</text>
<text x="390" y="52">bits 7–4</text>
<text x="530" y="52">bits 3–0</text>
</g>
<g stroke="#333333" stroke-width="1.5" fill="none">
<line x1="110" y1="100" x2="110" y2="140" />
<line x1="250" y1="100" x2="250" y2="140" />
<line x1="390" y1="100" x2="390" y2="140" />
<line x1="530" y1="100" x2="530" y2="140" />
</g>
<g stroke="#333333" stroke-width="1.5">
<rect x="75" y="140" width="70" height="40" fill="#ffffff" />
<rect x="215" y="140" width="70" height="40" fill="#ffffff" />
<rect x="355" y="140" width="70" height="40" fill="#ffffff" />
<rect x="495" y="140" width="70" height="40" fill="#ffffff" />
</g>
<g font-size="22" font-weight="bold" text-anchor="middle" fill="#1565c0">
<text x="110" y="169">2</text>
<text x="250" y="169">F</text>
<text x="390" y="169">9</text>
<text x="530" y="169">C</text>
</g>
<text x="320" y="210" text-anchor="middle" fill="#333333">Hex: 16#2F9C Binary: 2#0010_1111_1001_1100 Decimal (unsigned): 12188</text>
<text x="320" y="236" text-anchor="middle" font-size="12" fill="#333333">Each hexadecimal digit represents exactly one 4-bit nibble</text>
</svg>

---

### Number Base Conversion

```mermaid
flowchart TD
    A["Start: value in some base"] --> B{"Target base?"}
    B -->|"Binary, octal, or hex to each other"| C["Convert through binary using bit grouping"]
    B -->|"To decimal"| D["Sum digit times weight"]
    B -->|"From decimal"| E["Repeated division by target base"]
    C --> F["Group bits in 3s for octal or 4s for hex"]
    D --> G["Result in decimal"]
    E --> H["Read remainders from last to first"]
    F --> I["Result in target base"]
    H --> I
```

#### Any Base to Decimal

Multiply each digit by its place weight and add the results.

**Example**

Convert `16#1B` and `8#157` to decimal.

**Output**

- $16\#1B = 1\cdot16 + 11\cdot1 = 27$
- $8\#157 = 1\cdot64 + 5\cdot8 + 7\cdot1 = 64 + 40 + 7 = 111$

#### Decimal to Any Base (Repeated Division)

Divide the decimal value by the target base repeatedly. Record each remainder, and stop when the quotient reaches 0. The result is the remainders read **from the last to the first**.

**Example**

Convert 181 to binary, octal, and hexadecimal.

**Output**

Binary (divide by 2):

| Division | Quotient | Remainder |
| --- | --- | --- |
| 181 ÷ 2 | 90 | 1 |
| 90 ÷ 2 | 45 | 0 |
| 45 ÷ 2 | 22 | 1 |
| 22 ÷ 2 | 11 | 0 |
| 11 ÷ 2 | 5 | 1 |
| 5 ÷ 2 | 2 | 1 |
| 2 ÷ 2 | 1 | 0 |
| 1 ÷ 2 | 0 | 1 |

Reading remainders from bottom to top gives `10110101`.

Octal (divide by 8): 181 ÷ 8 = 22 remainder 5, 22 ÷ 8 = 2 remainder 6, 2 ÷ 8 = 0 remainder 2, so the result is `8#265`.

Hexadecimal (divide by 16): 181 ÷ 16 = 11 remainder 5, 11 ÷ 16 = 0 remainder 11 (B), so the result is `16#B5`.

#### Decimal to Binary (Subtraction Method)

An alternative for small values is to subtract the largest power of two that fits, mark a 1 in that position, and continue with the remainder.

**Example**

Convert 181 using the weights 128, 64, 32, 16, 8, 4, 2, 1.

**Output**

- 181 − 128 = 53, so bit 7 = 1
- 64 does not fit in 53, so bit 6 = 0
- 53 − 32 = 21, so bit 5 = 1
- 21 − 16 = 5, so bit 4 = 1
- 8 does not fit in 5, so bit 3 = 0
- 5 − 4 = 1, so bit 2 = 1
- 2 does not fit in 1, so bit 1 = 0
- 1 − 1 = 0, so bit 0 = 1

The result is `10110101`.

#### Binary ↔ Octal ↔ Hexadecimal (Grouping Method)

**Binary to hexadecimal:** starting at the radix point (the right end for integers), group bits in sets of 4, padding the leftmost group with zeros, then replace each group with its hex digit.

**Binary to octal:** group bits in sets of 3, padding on the left, then replace each group with its octal digit.

**Example**

Convert `2#1011010110` to hexadecimal and octal.

**Output**

- Hexadecimal: pad to `0010 1101 0110`, which gives `2`, `D`, `6`, so the result is `16#2D6`.
- Octal: pad to `001 011 010 110`, which gives `1`, `3`, `2`, `6`, so the result is `8#1326`.
- Check in decimal: $16\#2D6 = 2\cdot256 + 13\cdot16 + 6 = 512 + 208 + 6 = 726$, and $8\#1326 = 1\cdot512 + 3\cdot64 + 2\cdot8 + 6 = 512 + 192 + 16 + 6 = 726$.

**Hexadecimal to octal** (and the reverse) is easiest by converting to binary first and regrouping.

#### Fractional Values

For a fractional part, **multiply by the base** repeatedly. The integer part of each product becomes the next digit.

**Example**

Convert 0.625 to binary.

**Output**

- 0.625 × 2 = 1.25, digit 1
- 0.25 × 2 = 0.5, digit 0
- 0.5 × 2 = 1.0, digit 1

The result is `0.101`, which equals $1/2 + 0/4 + 1/8 = 0.625$.

Many decimal fractions, such as 0.1, produce **infinitely repeating binary fractions**. This is the reason floating-point values cannot represent every decimal number exactly (see the floating-point section below).

#### Quick Conversion Table

| Decimal | Binary (8-bit) | Octal | Hexadecimal |
| --- | --- | --- | --- |
| 0 | 0000 0000 | 0 | 00 |
| 1 | 0000 0001 | 1 | 01 |
| 7 | 0000 0111 | 7 | 07 |
| 8 | 0000 1000 | 10 | 08 |
| 9 | 0000 1001 | 11 | 09 |
| 10 | 0000 1010 | 12 | 0A |
| 15 | 0000 1111 | 17 | 0F |
| 16 | 0001 0000 | 20 | 10 |
| 31 | 0001 1111 | 37 | 1F |
| 32 | 0010 0000 | 40 | 20 |
| 64 | 0100 0000 | 100 | 40 |
| 100 | 0110 0100 | 144 | 64 |
| 127 | 0111 1111 | 177 | 7F |
| 128 | 1000 0000 | 200 | 80 |
| 255 | 1111 1111 | 377 | FF |

---

### Arithmetic in Other Bases

#### Binary Addition

| A | B | Carry in | Sum | Carry out |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 | 1 |
| 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

**Example**

Add `2#0110_1101` (109) and `2#0011_0111` (55).

**Output**

```plaintext
  0110 1101   (109)
+ 0011 0111   ( 55)
-----------
  1010 0100   (164)
```

The result is `2#1010_0100`, which equals 164.

**Overflow:** when the result exceeds the width of the register, the extra carry is lost (or sets a carry flag). For example, adding 200 and 100 in an 8-bit unsigned byte gives 300, which does not fit, and the stored result is $300 - 256 = 44$ with a carry out. Many PLCs set an overflow or carry status bit in this case, and the behavior varies by platform and instruction.

#### Hexadecimal Addition

Add digit by digit, carrying when a column sum reaches 16 or more.

**Example**

Add `16#3A7` and `16#1F5`.

**Output**

- Column 0: $7 + 5 = 12$, which is `C`, with no carry.
- Column 1: $A + F = 10 + 15 = 25 = 16 + 9$, which is digit `9` with a carry of 1.
- Column 2: $3 + 1 + 1 = 5$.

The result is `16#59C`. Check in decimal: $935 + 501 = 1436$, and $16\#59C = 5\cdot256 + 9\cdot16 + 12 = 1280 + 144 + 12 = 1436$.

---

### Signed Number Representation

A bit pattern is simply a pattern. Whether it represents a positive or negative number depends on the **data type**. Modern PLCs store signed integers in **two's complement** form.

#### Two's Complement

For an $n$-bit signed integer:

- The MSB has a negative weight of $-2^{n-1}$.
- The range is $-2^{n-1}$ to $2^{n-1}-1$.

$$N = -d_{n-1}\cdot 2^{n-1} + \sum_{i=0}^{n-2} d_i\cdot 2^{i}$$

| Type | Bits | Signed Range | Unsigned Range |
| --- | --- | --- | --- |
| `SINT` / `USINT` | 8 | −128 to 127 | 0 to 255 |
| `INT` / `UINT` | 16 | −32,768 to 32,767 | 0 to 65,535 |
| `DINT` / `UDINT` | 32 | −2,147,483,648 to 2,147,483,647 | 0 to 4,294,967,295 |
| `LINT` / `ULINT` | 64 | −$2^{63}$ to $2^{63}-1$ | 0 to $2^{64}-1$ |

**To negate a two's complement number:** invert every bit, then add 1.

**Example**

Find the 8-bit two's complement representation of −45.

**Output**

- +45 in binary: `0010 1101`
- Invert all bits: `1101 0010`
- Add 1: `1101 0011`

The result is `2#1101_0011`, or `16#D3`. Check: $-128 + 64 + 16 + 2 + 1 = -45$.

#### The Same Bits, Different Meaning

The 16-bit pattern `16#FFFF` has several meanings depending on the data type:

| Interpretation | Value |
| --- | --- |
| `UINT` (unsigned) | 65,535 |
| `INT` (two's complement) | −1 |
| `WORD` (bit string) | All 16 bits set to 1 |
| `BOOL` array | 16 TRUE bits |

**Example**

A 16-bit register holds `16#8000`.

**Output**

- As `UINT`: 32,768.
- As `INT`: −32,768.

This difference is a common source of errors when reading raw analog values from a module that reports unsigned data into a signed variable. A value above 32,767 will appear negative when it is read into an `INT`.

#### Sign Extension

Converting a smaller signed type to a larger one requires **sign extension**: the sign bit is copied into all new upper bits. For example, `INT` −2 is `16#FFFE`. As a `DINT`, it becomes `16#FFFF_FFFE`. Converting without sign extension (zero extension) would produce 65,534 instead.

---

### Binary Coded Decimal (BCD)

**Binary Coded Decimal** encodes each decimal digit in its own 4-bit nibble. BCD is still found in thumbwheel switches, seven-segment displays, some older instruments, and legacy PLC data.

| Decimal digit | BCD nibble |
| --- | --- |
| 0 | 0000 |
| 1 | 0001 |
| 2 | 0010 |
| 3 | 0011 |
| 4 | 0100 |
| 5 | 0101 |
| 6 | 0110 |
| 7 | 0111 |
| 8 | 1000 |
| 9 | 1001 |
| (invalid) | 1010 to 1111 |

**Example**

The decimal value 1952 as BCD and as pure binary.

**Output**

- BCD: `0001 1001 0101 0010`, written `16#1952`.
- Pure binary (hex): 1952 = `16#07A0`.

BCD stores 4 digits in a 16-bit word with a maximum of 9999, versus 65,535 for pure binary. A BCD value is **not** a normal binary integer, so the same word `16#1952` read as an unsigned integer is 6482, not 1952. Convert between BCD and binary using the PLC's `BCD_TO_INT` / `INT_TO_BCD` functions, or the equivalent instructions of the platform.

```iecst
(* Convert a thumbwheel value in BCD to an integer for use in the program *)
VAR
    ThumbwheelRaw AT %IW0 : WORD;   (* 4-digit BCD from a thumbwheel switch *)
    SetpointInt   : INT;
END_VAR

SetpointInt := WORD_BCD_TO_INT(ThumbwheelRaw);   (* IEC 61131-3 conversion *)
```

[Unverified] The exact function names differ between vendors (for example `BCD_TO_INT`, `FRD`, `BCD_TO_DINT`), so use the platform's instruction set reference.

---

### Floating-Point Numbers (Overview)

Analog and process calculations use real numbers. The IEC 61131-3 types `REAL` (32-bit) and `LREAL` (64-bit) normally follow the **IEEE 754** binary floating-point format.

A 32-bit `REAL` consists of:

| Field | Bits | Role |
| --- | --- | --- |
| Sign | 1 | 0 for positive, 1 for negative |
| Exponent | 8 | Biased by 127 |
| Mantissa (fraction) | 23 | Fractional bits with an implied leading 1 |

$$\text{value} = (-1)^{s}\times\left(1 + \frac{m}{2^{23}}\right)\times 2^{\,e-127}$$

**Example**

Decode `16#41C80000` as a 32-bit `REAL`.

**Output**

- Binary: `0 10000011 10010000000000000000000`
- Sign = 0 (positive)
- Exponent = `10000011` = 131, so the true exponent is $131 - 127 = 4$
- Mantissa fraction = `1001 0000...` = $1/2 + 1/16 = 0.5625$
- Value = $1.5625 \times 2^{4} = 25.0$

Because many decimal fractions (such as 0.1) are repeating fractions in binary, a `REAL` stores only the **nearest** representable value, and comparing REALs for exact equality can fail. Compare with a tolerance instead.

```iecst
(* Compare REAL values using a tolerance instead of exact equality *)
IF ABS(Measured - Target) < 0.001 THEN
    AtSetpoint := TRUE;
END_IF;
```

A 32-bit `REAL` provides roughly 7 significant decimal digits [Unverified: this is the commonly cited figure, and the actual precision varies with the value].

---

### Number Systems in PLC Programming

#### IEC 61131-3 Literal Notation

| Base | Prefix | Example | Value (decimal) |
| --- | --- | --- | --- |
| Binary | `2#` | `2#1111_0000` | 240 |
| Octal | `8#` | `8#360` | 240 |
| Decimal | none | `240` | 240 |
| Hexadecimal | `16#` | `16#F0` | 240 |

Underscores may separate digit groups for readability (`2#1111_0000`).

Typed literals specify the data type as well, for example `BYTE#16#F0` or `INT#-5`. Many vendors use their own notation (`0x`, `H'`, `&H`, or `W#16#`), so use the platform's documented format.

#### Bit Access and Masks

A **mask** is a constant whose set bits select particular bits of another value.

| Operation | Function | Effect |
| --- | --- | --- |
| AND with mask | Isolates bits | Keeps masked bits, clears the rest |
| OR with mask | Sets bits | Forces masked bits to 1 |
| XOR with mask | Toggles bits | Flips masked bits |
| NOT | Inverts | Flips every bit |
| Shift left (`SHL`) | Moves bits to higher positions | Multiplies by $2^n$ (for non-overflowing values) |
| Shift right (`SHR`) | Moves bits to lower positions | Divides by $2^n$ with truncation (for unsigned values) |
| Rotate (`ROL` / `ROR`) | Circular shift | Bits wrap around |

**Example**

A status word `16#0B26` holds drive flags. Extract bits 5 to 8.

**Output**

- Mask for bits 5 to 8: $2^5 + 2^6 + 2^7 + 2^8 = 32 + 64 + 128 + 256 = 480 = 16\#01E0$
- `16#0B26 AND 16#01E0 = 16#0120`
- Shift right by 5: `16#0120 >> 5 = 16#0009` = 9

The 4-bit field extracted from bits 5 to 8 has the value 9.

```iecst
(* Extract and test fields from a 16-bit drive status word *)
VAR
    StatusWord : WORD := 16#0B26;
    ModeField  : WORD;
    FaultBit   : BOOL;
END_VAR

(* Extract bits 5..8 as a 4-bit field *)
ModeField := SHR(StatusWord AND 16#01E0, 5);

(* Test a single bit: bit 3 *)
FaultBit := (StatusWord AND 16#0008) <> 0;

(* Set bit 0 (enable), clear bit 1 (reset) *)
StatusWord := (StatusWord OR 16#0001) AND NOT 16#0002;
END_PROGRAM
```

*Note: IEC 61131-3 Structured Text requires the `END_PROGRAM` keyword to close a program declared with `PROGRAM`. The fragment above is an excerpt, and the surrounding `PROGRAM` header is omitted for brevity.*

Many platforms also provide direct bit access with a dot or bracket notation (for example `StatusWord.3` or `StatusWord[3]`). The syntax depends on the vendor.

#### Packing and Unpacking Bits

Several discrete signals can be packed into one word, which saves communication bandwidth. A word with 16 flags sends 16 states in one register.

| Bit | Meaning (example) |
| --- | --- |
| 0 | Ready |
| 1 | Running |
| 2 | Fault |
| 3 | Warning |
| 4 | At speed |
| 5 | Remote mode |
| 6–15 | Spare / device specific |

**Example**

A drive reports `16#0013`.

**Output**

- Binary: `0000 0000 0001 0011`
- Bits set: 0, 1, and 4
- Meaning: Ready, Running, and At speed. No fault or warning is present.

#### Analog Raw Counts and Scaling

Analog input modules convert voltage or current to an integer count. An $n$-bit converter provides $2^n$ distinct codes. The resolution is:

$$\text{resolution} = \frac{\text{span}}{2^{n}-1}$$

For a 12-bit converter measuring 4–20 mA (span 16 mA), the smallest current step is $16/4095 \approx 0.0039$ mA.

The linear scaling formula from a raw count to an engineering value is:

$$EU = EU_{min} + \frac{(Raw - Raw_{min})}{(Raw_{max}-Raw_{min})}\times(EU_{max}-EU_{min})$$

**Example**

A 4–20 mA input maps to raw counts 6,400 to 32,000 in a typical module (many vendors use these values, but this varies). A level transmitter spans 0 to 5 m. The raw value read is `16#4B00`.

**Output**

- `16#4B00` = $4\cdot4096 + 11\cdot256 = 16384 + 2816 = 19200$
- $EU = 0 + \dfrac{19200 - 6400}{32000 - 6400}\times 5 = \dfrac{12800}{25600}\times 5 = 2.5$ m

The level is 2.5 m, or 50 percent of span. The 12 mA loop current is consistent with that.

```iecst
(* Scale a raw 4-20 mA count to engineering units *)
FUNCTION ScaleLinear : REAL
VAR_INPUT
    Raw    : INT;
    RawMin : INT;
    RawMax : INT;
    EuMin  : REAL;
    EuMax  : REAL;
END_VAR

ScaleLinear := EuMin + (INT_TO_REAL(Raw - RawMin) / INT_TO_REAL(RawMax - RawMin)) * (EuMax - EuMin);
END_FUNCTION
```

The raw count range, the number of significant bits, and the left justification of the data differ between modules, so use the module's data sheet.

---

### Number Systems in Communication and Diagnostics

#### Modbus Registers

Modbus holding registers are 16-bit words, and tools commonly display them in hexadecimal. A 32-bit value occupies two consecutive registers, and the **word order** (high word first or low word first) varies by device.

**Example**

A 32-bit counter of 100,000 (`16#0001_86A0`) is sent as two 16-bit registers.

**Output**

- Register N = `16#0001`, Register N+1 = `16#86A0` (high word first, "big-endian" word order).
- A device that uses low word first sends `16#86A0` then `16#0001`.

Reading the registers with the wrong word order yields a value such as `16#86A0_0001` = 2,262,433,793 (unsigned), which is clearly wrong. Check the device's manual for byte and word order. The Modbus standard specifies big-endian byte order within a register, but 32-bit and floating-point layouts are device specific.

#### Endianness

**Endianness** is the order in which the bytes of a multi-byte value are stored or transmitted.

| Order | Description | Example for `16#12345678` (bytes in memory or on the wire) |
| --- | --- | --- |
| Big-endian | Most significant byte first | `12 34 56 78` |
| Little-endian | Least significant byte first | `78 56 34 12` |

Different PLC families and fieldbus protocols use different orders, and gateways may swap bytes. Whenever a multi-byte value arrives scrambled, suspect an endianness mismatch.

#### Hex Dumps and Frames

Industrial protocols are inspected with packet analyzers in hexadecimal. A Modbus RTU request for two holding registers from slave 1, starting at address 0, looks like this:

```plaintext
01 03 00 00 00 02 C4 0B
```

| Byte(s) | Meaning |
| --- | --- |
| `01` | Slave address 1 |
| `03` | Function code 3 (read holding registers) |
| `00 00` | Starting address 0 |
| `00 02` | Quantity of registers: 2 |
| `C4 0B` | CRC-16 checksum (low byte first) |

#### ASCII and Character Codes

Text is sent as numeric character codes, usually in hexadecimal.

| Character | Hex | Decimal |
| --- | --- | --- |
| `0` | 30 | 48 |
| `9` | 39 | 57 |
| `A` | 41 | 65 |
| `a` | 61 | 97 |
| Space | 20 | 32 |
| CR | 0D | 13 |
| LF | 0A | 10 |

The digit character `5` has the ASCII code `16#35`, not the value 5. Converting a received ASCII digit to its numeric value means subtracting `16#30`.

---

### Common Errors and Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Reading hex digits as decimal (`16#10` taken as 10) | Value off by 6 | Always note the base prefix |
| Using digits 8 or 9 in octal | Invalid address or value | Remember that octal allows 0–7 only |
| Confusing BCD with binary | Wrong numerical values | Check whether the source is BCD, and convert it |
| Signed vs. unsigned mismatch | Large values appear negative | Match the data type to the data range |
| Integer overflow | Wrap-around or an overflow flag | Use a larger type (`DINT`) for intermediate math |
| Truncation in integer division | Loss of the fractional part | Convert to `REAL` before dividing |
| Floating-point equality comparison | Comparison fails unexpectedly | Compare with a tolerance |
| Byte or word order mismatch | A scrambled 32-bit or `REAL` value | Check endianness and register order in the device manual |
| Forgetting leading zeros | Misread bit patterns | Display the full width (4 hex digits for a word) |
| Bit numbering confusion | The wrong flag is tested | Confirm the LSB and display order of the platform |
| Mixing vendor literal notations | Compile errors or wrong values | Use the documented syntax for the specific PLC |

**Example**

Compute `20000 + 20000` using `INT` variables in a 16-bit signed register.

**Output**

- True sum: 40,000, which exceeds the maximum of 32,767.
- Two's complement wrap-around gives $40000 - 65536 = -25536$ (shown as `16#9C40`).
- Using `DINT` for the sum avoids this problem. Handling of the overflow differs among platforms, and some set an overflow flag or raise a fault.

---

### Practice Problems

#### Problem 1: Mixed-Base Conversion

Convert `16#7E` to decimal, binary, and octal.

**Output**

- Decimal: $7\cdot16 + 14 = 126$
- Binary: `0111 1110`
- Octal: regroup as `001 111 110` = `8#176`

#### Problem 2: Interpret an I/O Image Byte

An input byte reads `2#0100_1001`. State which inputs `%I0.0` to `%I0.7` are ON.

**Output**

- Bits set: 0, 3, and 6.
- `%I0.0`, `%I0.3`, and `%I0.6` are ON. The others are OFF.
- Hex: `16#49`. Decimal: 73.

#### Problem 3: Create a Mask

Build a mask that clears bits 2 and 7 of a byte while leaving the others unchanged.

**Output**

- Bits to clear: $2^2 + 2^7 = 4 + 128 = 132 = 16\#84$.
- A clear operation is `value AND NOT 16#84`, which equals `value AND 16#7B` for a byte (since NOT `16#84` in 8 bits = `16#7B`).

#### Problem 4: Address Counting

A 16-point digital input module is addressed in octal, from `I:010/00` to `I:010/17`. How many points does it have, and which is the last one in decimal?

**Output**

- Terminals `00` to `17` in octal represent 0 to 15 in decimal, a total of 16 points.
- The last point is terminal 15 in decimal.

---

### Summary Reference

| Task | Method |
| --- | --- |
| Binary to hex | Group by 4 bits from the right |
| Binary to octal | Group by 3 bits from the right |
| Hex or octal to binary | Expand each digit into 4 or 3 bits |
| Any base to decimal | Sum of digit × weight |
| Decimal to any base | Repeated division, remainders read in reverse |
| Negate (two's complement) | Invert all bits, add 1 |
| Test a bit | AND with a mask, compare with 0 |
| Set a bit | OR with a mask |
| Clear a bit | AND with the inverted mask |
| Toggle a bit | XOR with a mask |

---

### Good Practice

1. **State the base explicitly** in documentation, comments, and literals (`16#`, `2#`, `8#`).
2. **Use hexadecimal for bit-level data** such as status words, masks, and register dumps, and decimal for process values and setpoints.
3. **Choose data types deliberately.** Use unsigned types for counts that cannot be negative, and use wider types for intermediate results.
4. **Display full-width values** (such as `16#00FF` for a word) so that bit positions are easy to count.
5. **Document packed words** with a bit-by-bit table, and use named constants for masks instead of magic numbers.
6. **Verify byte, word, and bit order** for every new device or protocol before trusting a multi-register value.
7. **Test the extremes** (0, 1, maximum, minimum, and the sign boundary) when scaling or converting values.
8. **Confirm platform behavior** in the vendor documentation, since addressing, literal syntax, and overflow handling vary.

---

**Conclusion**

Binary, octal, decimal, and hexadecimal are different notations for the same underlying quantities. Binary matches the two-state hardware of the PLC, hexadecimal and octal provide compact groupings of binary data, and decimal serves the engineers and operators who define and view process values. Fluency in converting between the systems, interpreting the same bit pattern as unsigned, signed, BCD, or floating-point, and recognizing byte and word order issues allows a technician or programmer to read I/O images, decode status words, scale analog values, and diagnose communication data with confidence.

**Related Topics**

- Boolean algebra, truth tables, and logic gates
- Two's complement arithmetic and overflow handling in PLC instructions
- Bitwise instructions: AND, OR, XOR, NOT, shift, and rotate
- IEEE 754 floating-point representation and rounding behavior
- Analog signal scaling and resolution of A/D and D/A converters
- Modbus, EtherNet/IP, and PROFINET data encoding and endianness
- Gray code and its use in absolute encoders
- ASCII and Unicode character encoding in HMI and serial communication
- Checksums and CRC calculations in industrial protocols
- PLC memory organization and addressing schemes
## Binary Coded Decimal

### Overview

Binary Coded Decimal (BCD) is a digital encoding scheme in which each **decimal digit** (0–9) is represented by its own fixed-width group of binary bits, most commonly a 4-bit **nibble**. Unlike pure binary, which encodes the entire numeric value as a single bit pattern, BCD preserves the decimal digit boundaries. This makes BCD the natural format for devices that interact directly with humans in decimal: thumbwheel switches, seven-segment displays, rotary BCD encoders, legacy instrumentation, and older operator interface hardware.

In Programmable Logic Controllers (PLCs), BCD appears at hardware boundaries. A technician dials a setpoint on a BCD thumbwheel switch wired to discrete inputs, the PLC reads those inputs as a word, converts the BCD word to an integer, and uses the integer in arithmetic and comparisons. The reverse happens when driving BCD seven-segment displays. Many classic PLC platforms also stored timer and counter preset values in BCD.

**Key Points**

- Each decimal digit is stored in 4 bits (a nibble); only the patterns `0000` through `1001` (0–9) are valid.
- The patterns `1010` through `1111` (hex A–F) are **invalid BCD codes** ("pseudo-tetrads").
- A 16-bit BCD word holds 4 decimal digits (0000–9999); a 32-bit BCD double word holds 8 digits (0–99,999,999).
- BCD is less storage-efficient than pure binary but converts to and from decimal display digits without division or multiplication.
- PLC math instructions generally operate on binary integers, so BCD values must be converted before arithmetic and converted back before output to BCD devices.
- A BCD word displayed in hexadecimal shows the decimal digits directly (BCD `0010 0101 0111 1001` reads as hex `16#2579`, meaning decimal 2579).

---

### The 8421 BCD Code

The standard BCD code is the **8421 code** (also called natural BCD or simply BCD), named for the bit weights in each nibble.

| Decimal Digit | Bit 3 (8) | Bit 2 (4) | Bit 1 (2) | Bit 0 (1) | Nibble |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 | `0000` |
| 1 | 0 | 0 | 0 | 1 | `0001` |
| 2 | 0 | 0 | 1 | 0 | `0010` |
| 3 | 0 | 0 | 1 | 1 | `0011` |
| 4 | 0 | 1 | 0 | 0 | `0100` |
| 5 | 0 | 1 | 0 | 1 | `0101` |
| 6 | 0 | 1 | 1 | 0 | `0110` |
| 7 | 0 | 1 | 1 | 1 | `0111` |
| 8 | 1 | 0 | 0 | 0 | `1000` |
| 9 | 1 | 0 | 0 | 1 | `1001` |

The value of a single BCD digit is:

$$d = 8b_3 + 4b_2 + 2b_1 + 1b_0, \quad 0 \le d \le 9$$

For a multi-digit BCD number with digits $d_{k-1} \dots d_1 d_0$:

$$N = \sum_{i=0}^{k-1} d_i \cdot 10^i$$

where each $d_i$ is stored in its own nibble.

#### Invalid BCD Codes

| Nibble | Hex | Status |
| --- | --- | --- |
| `1010` | A | Invalid |
| `1011` | B | Invalid |
| `1100` | C | Invalid |
| `1101` | D | Invalid |
| `1110` | E | Invalid |
| `1111` | F | Invalid |

If a BCD input word contains any invalid nibble (for example, due to a wiring fault, a failed thumbwheel switch, or a word that was never BCD to begin with), a BCD-to-integer conversion instruction will typically either raise an error/fault flag or produce an undefined result. [Inference] Exact behavior on invalid nibbles varies by PLC platform and instruction, so consult the specific controller's documentation.

---

### BCD Versus Pure Binary

The same decimal number produces different bit patterns in BCD and in pure binary.

**Example**: Decimal 259



```
BCD:          0010   0101   1001        (digits 2, 5, 9)
Hex view:        2      5      9        → 16#0259
Pure binary:  0000 0001 0000 0011       → 16#0103 (259 = 256 + 3)
```

| Property | BCD | Pure Binary |
| --- | --- | --- |
| Encodes | Each decimal digit separately | Entire value as one number |
| Bits used per decimal digit | 4 | ≈ 3.32 (average) |
| Range of a 16-bit word | 0–9999 | 0–65,535 (unsigned) |
| Direct decimal display/entry | Easy (no conversion of digit boundaries) | Requires conversion |
| Arithmetic in PLC | Requires conversion (or special BCD instructions) | Native |
| Wasted codes | 6 of 16 nibble patterns unused | None |
| Typical PLC role | Interface to thumbwheels, displays, legacy devices | Internal calculations and storage |

**Storage efficiency**: A $k$-digit decimal number needs $4k$ BCD bits, but only $\lceil k \log_2 10 \rceil \approx 3.32k$ bits in pure binary. Roughly 17% of BCD storage is overhead.

$$\text{Efficiency} = \frac{\log_2 10}{4} \approx 0.83$$



---

### Packed and Unpacked BCD

#### Packed BCD

Two decimal digits are stored per byte (one per nibble). This is the format normally meant by "BCD" in PLC contexts.



```
Decimal 47 → Packed BCD byte:  0100 0111  = 16#47
```

#### Unpacked BCD

One decimal digit is stored per byte, typically in the low nibble with the high nibble zero (or set to a zone code, for example `0011` in ASCII digits).



```
Decimal 47 → Unpacked BCD bytes:  0000 0100   0000 0111  = 16#04 16#07
```

Unpacked BCD is more common in general computing and text-handling than in PLC word data. Note the relationship to ASCII: the ASCII codes for digits '0'–'9' are `16#30`–`16#39`, so masking off the high nibble (`AND 16#0F`) yields the unpacked BCD digit value.

---

### Signed BCD

Standard packed BCD carries no sign. When a sign is needed, implementations use one of several conventions:

- **Sign nibble**: an extra nibble encodes the sign, often `16#C` (positive) and `16#D` (negative) in some systems, or `16#F`/`16#C` for positive in others. [Unverified] The specific sign codes are vendor- and system-dependent.
- **Separate sign bit**: one bit (or a separate discrete input) indicates polarity. Some thumbwheel switches and instruments provide a dedicated polarity output.
- **Sign in the most significant bit**: some PLC platforms with 16-bit BCD reserve the top bit for sign, reducing range to ±999 (3 digits plus sign) [Unverified: platform-specific].

Always check the device and PLC documentation to determine how polarity is represented. When it is not defined, assume BCD is unsigned.

---

### Conversion Methods

#### 1. BCD to Decimal (by hand)

Split the BCD word into nibbles, convert each nibble to its decimal digit, and concatenate.

**Example**: `0111 0011 0010 1000` (BCD)



```
Nibbles:   0111  0011  0010  1000
Digits:       7     3     2     8
Decimal:   7328
```

#### 2. Decimal to BCD (by hand)

Convert each decimal digit independently to its 4-bit code.

**Example**: Decimal 4,096



```
Digits:       4     0     9     6
Nibbles:   0100  0000  1001  0110
BCD:       0100 0000 1001 0110 = 16#4096
```

#### 3. BCD to Binary Integer (arithmetic)

Multiply each digit by its decimal place value and sum, producing a pure binary integer.

For a 4-digit BCD word $D_3 D_2 D_1 D_0$:

$$N = 1000 D_3 + 100 D_2 + 10 D_1 + D_0$$

**Example**: BCD `16#2579`

$$N = 1000(2) + 100(5) + 10(7) + 9 = 2579_{10} = 16\#0A13$$

Verification: $16\#0A13 = 10\cdot256 + 1\cdot16 + 3 = 2560 + 16 + 3 = 2579$. ✓

#### 4. Binary Integer to BCD: The Double Dabble Algorithm

Double dabble (shift-and-add-3) converts a binary number to BCD using only shifts and small additions, and is the basis of many hardware and firmware converters.

**Procedure**:

1. Allocate BCD digit nibbles (initially all zero) to the left of the binary input.
2. Repeat once for each bit of the binary input, starting from the MSB:
   1. For each BCD nibble, if its value is 5 or greater, add 3.
   2. Shift the entire combined register left by one bit.
3. When all bits have been shifted, the BCD nibbles hold the result.

**Example**: Convert binary `2#1111 0110` (decimal 246) to BCD.

| Step | Operation | Hundreds | Tens | Ones | Remaining Binary |
| --- | --- | --- | --- | --- | --- |
| 0 | Initialize | 0000 | 0000 | 0000 | 11110110 |
| 1 | Shift | 0000 | 0000 | 0001 | 1110110 |
| 2 | Shift | 0000 | 0000 | 0011 | 110110 |
| 3 | Shift | 0000 | 0000 | 0111 | 10110 |
| 4 | Add 3 to ones (7 ≥ 5) → 1010, then shift | 0000 | 0001 | 0101 | 0110 |
| 5 | Add 3 to ones (5 ≥ 5) → 1000, then shift | 0000 | 0011 | 0000 | 110 |
| 6 | Shift | 0000 | 0110 | 0001 | 10 |
| 7 | Add 3 to tens (6 ≥ 5) → 1001, then shift | 0001 | 0010 | 0011 | 0 |
| 8 | Shift | 0010 | 0100 | 0110 | (empty) |

Final BCD: `0010 0100 0110` = 246. ✓

#### 5. BCD to Binary: Reverse Double Dabble

Shift the BCD register right one bit at a time; after each shift, subtract 3 from any nibble whose value is 8 or greater. After all shifts, the bits shifted out form the binary result.

---

### BCD Arithmetic

Most PLC math instructions (ADD, SUB, MUL, DIV) operate on binary integers. Adding two BCD values with a binary ADD instruction produces incorrect results when any digit sum exceeds 9.

**Example of the problem**: BCD 16#0038 + BCD 16#0045 using binary addition.



```
  0000 0000 0011 1000   (BCD 38, hex 0038)
+ 0000 0000 0100 0101   (BCD 45, hex 0045)
-----------------------
  0000 0000 1000 1101   = 16#008D   ← invalid BCD (nibble D)
```

The correct BCD result for 38 + 45 = 83 is `16#0083`.

#### BCD Addition with Correction

Some processors provide a decimal adjust operation. The classic method, per nibble:

1. Add the digits (and any carry) in binary.
2. If the nibble result is greater than 9, or a carry out of the nibble occurred, **add 6** (`0110`) to that nibble and propagate the carry.

**Example**: 38 + 45



```
  0011 1000   (38)
+ 0100 0101   (45)
-----------
  1000 1101   binary sum: low nibble D (13) > 9 → needs correction
+ 0000 0110   add 6 to low nibble
-----------
  1001 0011   = 16#93?  ← check: wait, recompute carefully below
```

Working nibble by nibble instead:



```
Low nibble:  8 + 5 = 13 = 1101 → > 9, add 6: 1101 + 0110 = 1 0011 → digit 3, carry 1
High nibble: 3 + 4 + carry 1 = 8 = 1000 → ≤ 9, no correction
Result: 1000 0011 = 16#83 = BCD 83 ✓
```

The reason for adding 6 is that a 4-bit nibble has 16 states but a decimal digit only 10, so exceeding 9 requires skipping the 6 unused codes to produce the correct decimal carry.

#### Practical PLC Approach

Rather than performing BCD arithmetic directly, the standard PLC practice is:

1. Convert BCD inputs to integers.
2. Perform arithmetic in binary.
3. Convert the result back to BCD only if it is needed by a BCD device.

---

### BCD Conversion in PLC Programming

Most PLC platforms provide dedicated conversion functions. Names and exact behavior differ by vendor. Common examples of naming conventions include `BCD_TO_INT` / `INT_TO_BCD` (and 32-bit `DWORD_BCD_TO_UDINT` style variants in IEC-oriented environments), `FRD` (From BCD) and `TOD` (To BCD) in Allen-Bradley RSLogix/Studio 5000 legacy instruction sets, and `BCD` / `BIN` in Mitsubishi platforms. [Inference] Exact instruction names should be confirmed in the target platform's instruction set reference.

#### Structured Text: Portable Manual Conversion

The following IEC 61131-3 Structured Text functions implement 16-bit BCD conversion manually, for platforms without built-in functions or for portability. They are written to reject invalid BCD nibbles.

```iecst
FUNCTION BCD16_TO_UINT : UINT
VAR_INPUT
    BcdIn  : WORD;
END_VAR
VAR_OUTPUT
    Valid  : BOOL;
END_VAR
VAR
    d0, d1, d2, d3 : UINT;
END_VAR

d0 := WORD_TO_UINT(BcdIn AND 16#000F);
d1 := WORD_TO_UINT(SHR(BcdIn, 4)  AND 16#000F);
d2 := WORD_TO_UINT(SHR(BcdIn, 8)  AND 16#000F);
d3 := WORD_TO_UINT(SHR(BcdIn, 12) AND 16#000F);

Valid := (d0 <= 9) AND (d1 <= 9) AND (d2 <= 9) AND (d3 <= 9);

IF Valid THEN
    BCD16_TO_UINT := d3 * 1000 + d2 * 100 + d1 * 10 + d0;
ELSE
    BCD16_TO_UINT := 0;
END_IF;
END_FUNCTION
```

```iecst
FUNCTION UINT_TO_BCD16 : WORD
VAR_INPUT
    ValueIn : UINT;   // must be 0..9999
END_VAR
VAR_OUTPUT
    InRange : BOOL;
END_VAR
VAR
    v : UINT;
    d0, d1, d2, d3 : UINT;
END_VAR

InRange := ValueIn <= 9999;

IF InRange THEN
    v  := ValueIn;
    d0 := v MOD 10;   v := v / 10;
    d1 := v MOD 10;   v := v / 10;
    d2 := v MOD 10;   v := v / 10;
    d3 := v MOD 10;
    UINT_TO_BCD16 := SHL(UINT_TO_WORD(d3), 12)
                  OR SHL(UINT_TO_WORD(d2), 8)
                  OR SHL(UINT_TO_WORD(d1), 4)
                  OR UINT_TO_WORD(d0);
ELSE
    UINT_TO_BCD16 := 16#0000;
END_IF;
END_FUNCTION
```

Usage (function outputs are accessed according to the target platform's conventions, and some platforms restrict functions with `VAR_OUTPUT`, in which case a function block is used instead):

```iecst
Setpoint := BCD16_TO_UINT(BcdIn := ThumbwheelWord, Valid => ThumbwheelOk);
```

#### Ladder Logic: Conceptual Usage



```
Rung 1: [ Always/Enable ]──[ BCD→INT  Source: I:1 (thumbwheel word) │ Dest: N7:0 ]
Rung 2: [ Enable ]────────[ CMP  N7:0 > N7:10 ]───( Output )
Rung 3: [ Enable ]────────[ INT→BCD  Source: N7:20 │ Dest: O:2 (display word) ]
```

Sequence: read the raw BCD input word, convert to integer, use the integer in logic and comparisons, then convert an integer result to BCD before writing it to the display output word.

---

### Worked Example: Thumbwheel Setpoint

A 4-digit BCD thumbwheel switch is wired to 16 discrete inputs (`IX0.0` through `IX1.7` in IEC notation), forming an input word. The operator sets **3,472**.

**Step 1: Raw input word**



```
Digit:        3      4      7      2
Nibble:    0011   0100   0111   0010
Word:      0011 0100 0111 0010 = 16#3472
```

**Step 2: Convert to integer**

$$N = 1000(3) + 100(4) + 10(7) + 2 = 3472$$

As a pure binary integer this is `16#0D90`:

$$3472 = 13\cdot256 + 9\cdot16 + 0 = 3328 + 144 = 3472 \;\Rightarrow\; 16\#0D90$$

**Step 3: Use**

The controller uses `3472` as (for example) a batch count preset.

**Step 4: Fault detection**

If a switch fails and the word reads `16#34F2`, the nibble `F` (`1111`) is invalid BCD. The program should flag the fault rather than convert a nonsense value.

---

### Worked Example: Driving a BCD Seven-Segment Display

A controller shows a production count of **857** on a 4-digit BCD-driven display module that accepts a 16-bit BCD word.

1. Integer count: 857.
2. Convert to BCD by extracting digits: hundreds = 8, tens = 5, ones = 7, thousands = 0.
3. Output word: `0000 1000 0101 0111` = `16#0857`.
4. Write `16#0857` to the display output word.

If the count exceeds 9999, the value cannot be represented in 4 BCD digits. The program must clamp, roll over, or raise an overflow indication.

---

### Range and Capacity Reference

| BCD Width | Bits | Decimal Digits | Range |
| --- | --- | --- | --- |
| 1 digit | 4 | 1 | 0–9 |
| 2 digits (byte) | 8 | 2 | 0–99 |
| 3 digits | 12 | 3 | 0–999 |
| 4 digits (word) | 16 | 4 | 0–9,999 |
| 8 digits (double word) | 32 | 8 | 0–99,999,999 |
| 16 digits (long word) | 64 | 16 | 0 to 9,999,999,999,999,999 |

For a $k$-digit BCD field:

$$0 \le N \le 10^k - 1$$



---

### Other BCD Codes and Related Encodings

The 8421 code is the standard, but other 4-bit decimal codes exist.

| Decimal | 8421 (Natural BCD) | Excess-3 | 2421 | Gray (reflected, 4-bit) |
| --- | --- | --- | --- | --- |
| 0 | 0000 | 0011 | 0000 | 0000 |
| 1 | 0001 | 0100 | 0001 | 0001 |
| 2 | 0010 | 0101 | 0010 | 0011 |
| 3 | 0011 | 0110 | 0011 | 0010 |
| 4 | 0100 | 0111 | 0100 | 0110 |
| 5 | 0101 | 1000 | 1011 | 0111 |
| 6 | 0110 | 1001 | 1100 | 0101 |
| 7 | 0111 | 1010 | 1101 | 0100 |
| 8 | 1000 | 1011 | 1110 | 1100 |
| 9 | 1001 | 1100 | 1111 | 1101 |

- **Excess-3**: each digit is encoded as (digit + 3). It is self-complementing (the 9's complement of a digit is the bitwise inverse of its code), which simplified decimal subtraction in early hardware.
- **2421**: a weighted, self-complementing code with weights 2-4-2-1.
- **Gray code**: only one bit changes between successive values, which prevents transient misreads in mechanical position encoders. The Gray column above shows the standard binary-reflected Gray sequence for values 0–9. Gray code is a distinct encoding from BCD, but some encoders output "Gray-coded decimal" or BCD variants where successive digit codes differ by one bit.

**Key Points**

- When a datasheet says "BCD output" without qualification, it almost always means 8421 BCD.
- Verify the code type for encoders, since Gray, Excess-3, and 8421 patterns on the same wires yield very different values.

---

### Diagram: BCD Word Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300" width="680" height="300" font-family="Arial, Helvetica, sans-serif">
<title>16-bit BCD Word Structure (svg_diagram)</title>
<rect x="0" y="0" width="680" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="340" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">16-bit BCD Word Structure (svg_diagram)</text>
<text x="340" y="46" text-anchor="middle" font-size="12" fill="#555555">Example: decimal 3472 stored as 16#3472</text>

<rect x="40" y="70" width="145" height="60" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<rect x="195" y="70" width="145" height="60" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<rect x="350" y="70" width="145" height="60" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<rect x="505" y="70" width="135" height="60" fill="#fce7f3" stroke="#be185d" stroke-width="2" />

<text x="112" y="108" text-anchor="middle" font-size="22" font-family="monospace" fill="`#1e3a8a`">0011</text>

<text x="267" y="108" text-anchor="middle" font-size="22" font-family="monospace" fill="`#14532d`">0100</text>

<text x="422" y="108" text-anchor="middle" font-size="22" font-family="monospace" fill="`#78350f`">0111</text>

<text x="572" y="108" text-anchor="middle" font-size="22" font-family="monospace" fill="`#831843`">0010</text>



<text x="112" y="60" text-anchor="middle" font-size="12" fill="`#333333`">Bits 15–12</text>

<text x="267" y="60" text-anchor="middle" font-size="12" fill="`#333333`">Bits 11–8</text>

<text x="422" y="60" text-anchor="middle" font-size="12" fill="`#333333`">Bits 7–4</text>

<text x="572" y="60" text-anchor="middle" font-size="12" fill="`#333333`">Bits 3–0</text>



<text x="112" y="160" text-anchor="middle" font-size="20" font-weight="bold" fill="`#1e3a8a`">3</text>

<text x="267" y="160" text-anchor="middle" font-size="20" font-weight="bold" fill="`#14532d`">4</text>

<text x="422" y="160" text-anchor="middle" font-size="20" font-weight="bold" fill="`#78350f`">7</text>

<text x="572" y="160" text-anchor="middle" font-size="20" font-weight="bold" fill="`#831843`">2</text>



<text x="112" y="184" text-anchor="middle" font-size="13" fill="`#333333`">Thousands (×1000)</text>

<text x="267" y="184" text-anchor="middle" font-size="13" fill="`#333333`">Hundreds (×100)</text>

<text x="422" y="184" text-anchor="middle" font-size="13" fill="`#333333`">Tens (×10)</text>

<text x="572" y="184" text-anchor="middle" font-size="13" fill="`#333333`">Ones (×1)</text>



<text x="340" y="228" text-anchor="middle" font-size="14" fill="`#222222`">N = 3×1000 + 4×100 + 7×10 + 2×1 = 3472</text>

<text x="340" y="252" text-anchor="middle" font-size="12" fill="`#b91c1c`">Valid nibble range: 0000–1001 (0–9). Nibbles 1010–1111 (A–F) are invalid BCD.</text>

<text x="340" y="274" text-anchor="middle" font-size="12" fill="`#555555`">Equivalent pure binary integer: 16#0D90</text>

</svg>

---

### Diagram: BCD Interface Data Flow

```mermaid
flowchart LR
    subgraph FieldInput[Field Input Side]
        TW[BCD Thumbwheel Switch]
    end
    subgraph PLC[PLC Processing]
        IN[Discrete Input Word
BCD format]
        CV1[BCD to Integer
conversion + validity check]
        MATH[Binary Integer Logic
compare / add / scale]
        CV2[Integer to BCD
conversion + range check]
        OUT[Discrete Output Word
BCD format]
    end
    subgraph FieldOutput[Field Output Side]
        DSP[BCD 7-Segment Display]
    end
    TW --> IN --> CV1 --> MATH --> CV2 --> OUT --> DSP
    CV1 -. invalid nibble .-> FLT[Fault / Alarm Flag]
    CV2 -. value above 9999 .-> FLT
```

---

### Advantages and Disadvantages

**Advantages**

- Direct, exact mapping to decimal digits, which suits human-facing devices.
- No rounding error when representing decimal fractions in fixed-point form (for example, currency amounts as integers scaled by 100). This is the reason BCD or decimal arithmetic remains used in financial computing.
- Simple hardware decoding to seven-segment displays.
- Easy manual reading and troubleshooting: the hex view of a BCD word is the decimal number.

**Disadvantages**

- Storage overhead (about 17% versus pure binary) and reduced range per word.
- Arithmetic requires conversion or decimal-adjust correction, adding program overhead.
- Invalid codes must be checked in fault-sensitive applications.
- No universal standard for signed values or decimal point position.
- Modern devices and fieldbuses mostly transfer pure binary or floating-point data, so BCD is increasingly a legacy or specialized format.

---

### Common Pitfalls and Troubleshooting

**Key Points**

- **Treating BCD as binary**: using a BCD word directly in a binary ADD, compare, or scale instruction gives wrong results. `16#0100` as BCD is 100, but as binary it is 256.
- **Treating binary as BCD**: sending a pure binary integer to a BCD display produces garbled digits, and nibbles above 9 may show blanks or odd segments. Display behavior for invalid codes varies by device.
- **Forgetting range limits**: 16-bit BCD tops out at 9999; a converted value of 10,000 or more will not fit.
- **Invalid nibble handling**: a broken wire, floating input, or bad thumbwheel can produce A–F nibbles. Validate before use.
- **Input polarity (sourcing vs. sinking, active-low outputs)**: some thumbwheel switches output complemented BCD (active low), so a "3" appears as `1100`. If values look inverted, check whether the device outputs true or complemented BCD and invert the word (`NOT`) if needed.
- **Wiring bit order**: a swapped bit order within a nibble converts, for example, 1 (`0001`) into 8 (`1000`). Confirm the 8-4-2-1 wiring order against the device datasheet.
- **Multiplexed BCD devices**: some thumbwheel banks and displays use digit-strobe (multiplexed) interfacing, requiring the program to scan digits sequentially rather than read one parallel word.
- **Decimal point and scaling**: BCD carries no decimal point. Position is by convention, so document the implied scaling (for example, `16#1234` meaning 12.34).
- **Vendor-specific signedness and bit usage**: confirm how the platform handles sign bits and overflow in BCD conversion instructions. [Unverified: platform-specific behavior]
- **Timer/counter preset formats**: some legacy platforms display timer and counter presets in BCD in their monitoring windows while internally using binary. Verify the display radix before entering values.

---

### Quick Reference: Mental Conversion Tips

1. **BCD to decimal**: read the word in hexadecimal; if every digit is 0–9, that is the decimal number.
2. **Decimal to BCD**: write the decimal digits as if they were hex digits (`3472` becomes `16#3472`).
3. **Validity test**: a nibble is valid BCD if it is 9 or less. A quick per-nibble check is `(nibble + 6) AND 16#10 = 0`.
4. **Common values**: BCD 10 = `16#10` (binary 16), BCD 99 = `16#99` (binary 153), BCD 100 = `16#0100` (binary 256).

---

### Practice Exercises

1. Write decimal 8,306 in packed BCD (16 bits), giving binary and hex.
2. Decode the BCD word `2#0101 1001 0011 0001` to decimal.
3. Is `16#27B4` valid BCD? Explain.
4. Convert BCD `16#0459` to a pure binary integer, expressing the result in decimal and hex.
5. Use the double dabble method to convert binary `2#1100 1000` (decimal 200) to BCD.
6. Add BCD `16#0067` and `16#0058` using per-nibble correction (add 6 when needed).
7. Explain why a 16-bit BCD word cannot represent 12,345.
8. A thumbwheel bank outputs active-low BCD and the PLC reads `16#CDB8` for a 4-digit setting. Determine the setting.

**Answers**

1. Digits 8, 3, 0, 6 → `1000 0011 0000 0110` = `16#8306`.
2. `0101 1001 0011 0001` → 5, 9, 3, 1 → **5931**.
3. **No.** Nibble `B` (`1011`) exceeds 9, so it is invalid BCD.
4. Digits 0, 4, 5, 9 → 459. As pure binary: $459 = 256 + 128 + 64 + 8 + 2 + 1$ → `16#01CB`. Check: $1\cdot256 + 12\cdot16 + 11 = 256 + 192 + 11 = 459$ ✓.
5. Double dabble on `11001000` yields hundreds `0010`, tens `0000`, ones `0000` → `0010 0000 0000` = BCD 200 (`16#0200`).
6. Low nibble: 7 + 8 = 15 → > 9, add 6 → 21 = `1 0101` → digit 5, carry 1. High nibble: 6 + 5 + 1 = 12 → > 9, add 6 → 18 = `1 0010` → digit 2, carry 1. Carry into the next nibble: 1. Result `16#0125` = BCD **125** ✓ (67 + 58 = 125).
7. A 16-bit word holds four nibbles, hence four decimal digits, maximum 9999. The number 12,345 has five digits and needs 20 bits.
8. Invert each bit: `NOT 16#CDB8` (16-bit) = `16#3247` → digits 3, 2, 4, 7 → **3247**. (Checking: C = `1100` → `0011` = 3; D = `1101` → `0010` = 2; B = `1011` → `0100` = 4; 8 = `1000` → `0111` = 7 ✓.)

---

### Conclusion

Binary Coded Decimal bridges the gap between the decimal world of human operators and the binary world of PLC processors. By storing each decimal digit in its own 4-bit nibble, BCD makes thumbwheel entry, digit displays, and legacy instrument interfaces simple, at the cost of storage efficiency and the need for conversion before arithmetic. Reliable PLC use of BCD depends on four habits: convert to integers for math, validate nibbles on input, range-check on output, and confirm the code type, bit order, polarity, and scaling from each device's documentation.

**Next Steps**

Study how signed integers, floating-point values, and bit patterns are represented, and how they contrast with BCD when moving data between PLC memory, fieldbuses, and operator devices.

**Related Topics**

- Binary, octal, and hexadecimal number systems
- Signed number representation: sign-magnitude, one's complement, and two's complement
- IEEE 754 floating-point representation (`REAL` and `LREAL`)
- Gray code and absolute rotary encoders
- IEC 61131-3 data types and conversion functions
- Excess-3, 2421, and other weighted decimal codes
- Double dabble (shift-and-add-3) hardware and software implementations
- Seven-segment display decoding and multiplexed display interfacing
- Thumbwheel switch and digital panel meter interfacing
- Fixed-point scaling and engineering-unit conversion
- Bitwise operations, masking, and shifting for nibble extraction
- Legacy PLC timer/counter data formats and data tables
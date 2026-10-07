## Binary, Octal, and Hexadecimal Number Systems


### Overview

Programmable Logic Controllers (PLCs) are digital machines. Internally, every input state, output state, timer value, counter value, and memory word is stored as a pattern of binary digits (bits). Engineers and technicians, however, rarely read raw bit patterns comfortably, so PLC programming software, data tables, diagnostics, and fieldbus documentation routinely present the same data in **binary**, **octal**, and **hexadecimal** notation. Fluency in all three systems, and in converting between them, is a foundational skill for addressing I/O, reading status words, decoding fault codes, configuring analog modules, and interpreting network data.

**Key Points**

- **Binary (base 2)** is the native language of the PLC processor: each bit is one of two states (0/1, OFF/ON, FALSE/TRUE).
- **Octal (base 8)** was historically used for I/O addressing in older PLC platforms because each octal digit maps to exactly 3 bits.
- **Hexadecimal (base 16)** is the dominant compact notation today because each hex digit maps to exactly 4 bits, so a 16-bit word is exactly 4 hex digits.
- Conversions between binary, octal, and hex are direct grouping operations; conversions to and from decimal require positional arithmetic.

---

### Positional Number Systems

All three systems are **positional**: the value of a digit depends on both the digit itself and its position. For a number with digits $d_{n-1} d_{n-2} \dots d_1 d_0$ in base $b$:

$$N = \sum_{i=0}^{n-1} d_i \cdot b^i$$

For numbers with a fractional part, digits to the right of the radix point carry negative exponents:

$$N = \sum_{i=0}^{n-1} d_i \cdot b^i + \sum_{j=1}^{m} f_j \cdot b^{-j}$$

| System | Base | Valid Digits | Bits per Digit | Common PLC Prefix/Suffix |
| --- | --- | --- | --- | --- |
| Binary | 2 | 0, 1 | 1 | `2#`, `0b`, `B#`, or trailing `b` |
| Octal | 8 | 0–7 | 3 | `8#`, `0o`, `O#`, or leading `0` |
| Decimal | 10 | 0–9 | (n/a) | none |
| Hexadecimal | 16 | 0–9, A–F | 4 | `16#`, `0x`, `H#`, `&H`, or trailing `h` |

Prefix notation varies by vendor and language. In IEC 61131-3 (the international PLC programming standard), based literals are written as `2#1010_1100`, `8#254`, and `16#AC`, where the underscore is an optional digit separator for readability. Other vendors use their own conventions, so always consult the specific platform's documentation.

---

### Binary (Base 2)

#### Fundamentals

Binary uses only two symbols. Each position represents a power of two:

| Bit Position | 7 | 6 | 5 | 4 | 3 | 2 | 1 | 0 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Weight | 128 | 64 | 32 | 16 | 8 | 4 | 2 | 1 |
| Power of 2 | $2^7$ | $2^6$ | $2^5$ | $2^4$ | $2^3$ | $2^2$ | $2^1$ | $2^0$ |

#### Terminology

- **Bit**: a single binary digit.
- **Nibble**: 4 bits.
- **Byte**: 8 bits.
- **Word**: commonly 16 bits in PLC contexts (IEC 61131-3 `WORD`).
- **Double word (DWORD)**: 32 bits.
- **Long word (LWORD)**: 64 bits.
- **LSB / MSB**: least significant bit (position 0, rightmost) and most significant bit (leftmost).

#### Range of Unsigned Values

For an $n$-bit unsigned binary number:

$$0 \le N \le 2^n - 1$$

| Width | Bits | Unsigned Range |
| --- | --- | --- |
| BYTE | 8 | 0 to 255 |
| WORD | 16 | 0 to 65,535 |
| DWORD | 32 | 0 to 4,294,967,295 |
| LWORD | 64 | 0 to 18,446,744,073,709,551,615 |

#### Binary in PLC Practice

Each bit in a PLC memory word can represent an independent Boolean. For example, a 16-bit input module's data word maps one bit per physical input terminal:



```
Word (16 bits):  1 0 0 1  0 0 0 0  0 0 1 1  0 1 0 1
Bit index:      15 14 13 12 11 10 9 8 7 6 5 4 3 2 1 0
Meaning:        Inputs 15 and 12 are ON, 5, 4, 2, 0 are ON, all others OFF
```

Status words, control words, and diagnostic registers are almost always defined bit by bit, so reading them in binary reveals exactly which conditions are active.

---

### Octal (Base 8)

#### Fundamentals

Octal uses digits 0 through 7. Each octal digit corresponds to exactly **3 binary bits**:

| Octal | Binary | Octal | Binary |
| --- | --- | --- | --- |
| 0 | 000 | 4 | 100 |
| 1 | 001 | 5 | 101 |
| 2 | 010 | 6 | 110 |
| 3 | 011 | 7 | 111 |

Place values are powers of 8: $8^0 = 1$, $8^1 = 8$, $8^2 = 64$, $8^3 = 512$.

#### Octal in PLC Practice

Several classic PLC families (notably the Allen-Bradley PLC-2 and PLC-5 families and some other legacy platforms) addressed I/O using octal numbering, where terminal and group numbers skip digits 8 and 9. For instance, a rack of I/O terminals might be numbered `00–07, 10–17`, which is a base-8 sequence. Consequences for the technician:

- Address `I:012/05` does not mean "the 12th word"; the octal digits must be interpreted as octal.
- Terminals after 07 are numbered 10, 11, 12, ... (octal), which correspond to decimal 8, 9, 10, ...
- Confusing octal and decimal addresses is a classic source of wiring and troubleshooting errors on legacy systems.

Newer platforms and IEC 61131-3 environments rarely use octal for addressing, but octal literals still appear in legacy documentation, some HMI/SCADA tag definitions, and Unix-style permission-like constructs in embedded tooling.

---

### Hexadecimal (Base 16)

#### Fundamentals

Hexadecimal uses sixteen symbols: 0–9 for values zero through nine, and A–F for values ten through fifteen. Each hex digit corresponds to exactly **4 binary bits** (one nibble):

| Hex | Decimal | Binary | Hex | Decimal | Binary |
| --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0000 | 8 | 8 | 1000 |
| 1 | 1 | 0001 | 9 | 9 | 1001 |
| 2 | 2 | 0010 | A | 10 | 1010 |
| 3 | 3 | 0011 | B | 11 | 1011 |
| 4 | 4 | 0100 | C | 12 | 1100 |
| 5 | 5 | 0101 | D | 13 | 1101 |
| 6 | 6 | 0110 | E | 14 | 1110 |
| 7 | 7 | 0111 | F | 15 | 1111 |

Place values are powers of 16: $16^0 = 1$, $16^1 = 16$, $16^2 = 256$, $16^3 = 4096$.

Hex letters are case-insensitive in nearly all PLC environments (`16#ff` equals `16#FF`), though uppercase is conventional.

#### Hexadecimal in PLC Practice

Hexadecimal is ubiquitous in modern PLC work:

- **Word-sized data display**: a 16-bit word such as `1001 0000 0011 0101` is far easier to read as `16#9035`.
- **Bit masks**: masking operations use hex constants, for example `16#00FF` to isolate the low byte.
- **Fieldbus and network data**: Modbus register dumps, PROFIBUS/PROFINET diagnostic bytes, EtherNet/IP and CANopen objects, and IO-Link process data are all documented in hex.
- **Fault and error codes**: many controllers report faults as hex codes (for example, `16#8001`).
- **Memory and register addresses**: manufacturers document configuration registers with hex offsets.
- **Analog module raw values**: raw converter counts are often inspected in hex during commissioning.
- **Color, character, and ASCII codes**: for example, ASCII `A` is `16#41`, and carriage return is `16#0D`.

---

### Conversion Methods

#### 1. Binary to Octal (group by 3)

Starting from the radix point (the right end for integers), group bits in sets of three, padding the leftmost group with leading zeros if needed, then replace each group with its octal digit.

**Example**: Convert `1 0 1 1 0 1 1 1 0` (binary) to octal.



```
Binary:      101   101   110
Octal:         5     5     6
Result:      8#556
```

#### 2. Octal to Binary (expand by 3)

Replace each octal digit with its 3-bit binary equivalent.

**Example**: Convert `8#725` to binary.



```
Octal:         7     2     5
Binary:      111   010   101
Result:      2#111010101
```

#### 3. Binary to Hexadecimal (group by 4)

Group bits in sets of four from the right, pad the leftmost group with zeros, and replace each nibble with its hex digit.

**Example**: Convert `2#1101 0110 1010 0011` to hex.



```
Binary:     1101  0110  1010  0011
Hex:           D     6     A     3
Result:     16#D6A3
```

**Example with padding**: Convert `2#1 0111 1011` to hex.



```
Binary (padded): 0001  0111  1011
Hex:                1     7     B
Result:          16#17B
```

#### 4. Hexadecimal to Binary (expand by 4)

Replace each hex digit with its 4-bit equivalent.

**Example**: Convert `16#3F8` to binary.



```
Hex:            3      F      8
Binary:      0011   1111   1000
Result:      2#001111111000  (leading zeros may be dropped: 2#1111111000)
```

#### 5. Octal to Hexadecimal and Hexadecimal to Octal

Use binary as the intermediate form: expand to binary, regroup, then convert.

**Example**: Convert `8#2657` to hex.



```
Octal → binary:  2=010  6=110  5=101  7=111  → 010110101111
Regroup by 4:    0101   1010   1111
Hex:                5      A      F
Result:          16#5AF
```

#### 6. Binary, Octal, or Hex to Decimal (positional expansion)

Multiply each digit by its place value and sum.

**Example (binary)**: `2#1011 0101`

$$1\cdot2^7 + 0\cdot2^6 + 1\cdot2^5 + 1\cdot2^4 + 0\cdot2^3 + 1\cdot2^2 + 0\cdot2^1 + 1\cdot2^0 = 128 + 32 + 16 + 4 + 1 = 181$$

**Example (octal)**: `8#374`

$$3\cdot8^2 + 7\cdot8^1 + 4\cdot8^0 = 192 + 56 + 4 = 252$$

**Example (hex)**: `16#2AF`

$$2\cdot16^2 + 10\cdot16^1 + 15\cdot16^0 = 512 + 160 + 15 = 687$$

#### 7. Decimal to Any Base (repeated division)

Divide the decimal number repeatedly by the target base; the remainders, read from last to first, form the result.

**Example**: Convert decimal 181 to binary.

| Step | Division | Quotient | Remainder |
| --- | --- | --- | --- |
| 1 | 181 ÷ 2 | 90 | 1 (LSB) |
| 2 | 90 ÷ 2 | 45 | 0 |
| 3 | 45 ÷ 2 | 22 | 1 |
| 4 | 22 ÷ 2 | 11 | 0 |
| 5 | 11 ÷ 2 | 5 | 1 |
| 6 | 5 ÷ 2 | 2 | 1 |
| 7 | 2 ÷ 2 | 1 | 0 |
| 8 | 1 ÷ 2 | 0 | 1 (MSB) |

Reading remainders from bottom to top: `2#10110101`.

**Example**: Convert decimal 687 to hex.

| Step | Division | Quotient | Remainder |
| --- | --- | --- | --- |
| 1 | 687 ÷ 16 | 42 | 15 → F |
| 2 | 42 ÷ 16 | 2 | 10 → A |
| 3 | 2 ÷ 16 | 0 | 2 |

Reading upward: `16#2AF`.

#### 8. Fractional Conversions

To convert a decimal fraction to another base, repeatedly multiply the fractional part by the base; the integer parts of the products form the result, read top to bottom.

**Example**: Convert decimal 0.625 to binary.

| Step | Multiplication | Integer Part | Fraction Remaining |
| --- | --- | --- | --- |
| 1 | 0.625 × 2 = 1.25 | 1 | 0.25 |
| 2 | 0.25 × 2 = 0.5 | 0 | 0.5 |
| 3 | 0.5 × 2 = 1.0 | 1 | 0.0 |

Result: `2#0.101`.

Many decimal fractions (such as 0.1) have non-terminating binary expansions, which is one reason floating-point values in PLCs (IEEE 754 `REAL` and `LREAL`) carry small representation errors. This is why equality comparisons on floating-point values are discouraged in PLC logic.

---

### Conversion Reference Table (0–31)

| Decimal | Binary | Octal | Hex |
| --- | --- | --- | --- |
| 0 | 00000 | 0 | 0 |
| 1 | 00001 | 1 | 1 |
| 2 | 00010 | 2 | 2 |
| 3 | 00011 | 3 | 3 |
| 4 | 00100 | 4 | 4 |
| 5 | 00101 | 5 | 5 |
| 6 | 00110 | 6 | 6 |
| 7 | 00111 | 7 | 7 |
| 8 | 01000 | 10 | 8 |
| 9 | 01001 | 11 | 9 |
| 10 | 01010 | 12 | A |
| 11 | 01011 | 13 | B |
| 12 | 01100 | 14 | C |
| 13 | 01101 | 15 | D |
| 14 | 01110 | 16 | E |
| 15 | 01111 | 17 | F |
| 16 | 10000 | 20 | 10 |
| 17 | 10001 | 21 | 11 |
| 18 | 10010 | 22 | 12 |
| 19 | 10011 | 23 | 13 |
| 20 | 10100 | 24 | 14 |
| 21 | 10101 | 25 | 15 |
| 22 | 10110 | 26 | 16 |
| 23 | 10111 | 27 | 17 |
| 24 | 11000 | 30 | 18 |
| 25 | 11001 | 31 | 19 |
| 26 | 11010 | 32 | 1A |
| 27 | 11011 | 33 | 1B |
| 28 | 11100 | 34 | 1C |
| 29 | 11101 | 35 | 1D |
| 30 | 11110 | 36 | 1E |
| 31 | 11111 | 37 | 1F |

---

### Conversion Pathway Diagram

The following diagram summarizes the fastest conversion paths. Binary acts as the hub because octal and hex map onto it by simple grouping.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" font-family="Arial, Helvetica, sans-serif">
<title>Number System Conversion Pathways (svg_diagram)</title>
<rect x="0" y="0" width="640" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="320" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Number System Conversion Pathways (svg_diagram)</text>
<rect x="245" y="150" width="150" height="60" rx="10" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="320" y="176" text-anchor="middle" font-size="15" font-weight="bold" fill="#1e3a8a">Binary (base 2)</text>
<text x="320" y="196" text-anchor="middle" font-size="12" fill="#1e3a8a">Hub representation</text>

<rect x="40" y="70" width="140" height="56" rx="10" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="110" y="95" text-anchor="middle" font-size="15" font-weight="bold" fill="#14532d">Octal (base 8)</text>
<text x="110" y="113" text-anchor="middle" font-size="12" fill="#14532d">3 bits per digit</text>

<rect x="460" y="70" width="140" height="56" rx="10" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="530" y="95" text-anchor="middle" font-size="15" font-weight="bold" fill="#78350f">Hex (base 16)</text>
<text x="530" y="113" text-anchor="middle" font-size="12" fill="#78350f">4 bits per digit</text>

<rect x="245" y="275" width="150" height="56" rx="10" fill="#fce7f3" stroke="#be185d" stroke-width="2" />
<text x="320" y="300" text-anchor="middle" font-size="15" font-weight="bold" fill="#831843">Decimal (base 10)</text>
<text x="320" y="318" text-anchor="middle" font-size="12" fill="#831843">Human-readable values</text>

<line x1="245" y1="165" x2="182" y2="118" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="170" y1="128" x2="235" y2="175" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="150" y="160" font-size="11" fill="#333333">group / expand by 3</text>

<line x1="395" y1="165" x2="458" y2="118" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="470" y1="128" x2="405" y2="175" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="440" y="160" font-size="11" fill="#333333">group / expand by 4</text>

<line x1="300" y1="212" x2="300" y2="273" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="340" y1="273" x2="340" y2="214" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="352" y="248" font-size="11" fill="#333333">positional sum</text>
<text x="140" y="248" font-size="11" fill="#333333">repeated division by 2</text>
<line x1="262" y1="244" x2="296" y2="244" stroke="#999999" stroke-width="1" stroke-dasharray="3,3" />


<text x="320" y="62" text-anchor="middle" font-size="12" fill="`#555555`">Octal ⇄ Hex: convert through binary</text>

<line x1="182" y1="80" x2="458" y2="80" stroke="`#999999`" stroke-width="1.5" stroke-dasharray="5,4" />

</svg>

---

### Bit Numbering, Byte Order, and Grouping

#### Bit Numbering

Bits are numbered from **0 at the least significant bit**. In a 16-bit word, bit 0 is the rightmost bit and bit 15 is the leftmost. Most PLC address notations reference bits this way (for example, `%MW10.3` or `N7:0/3` denote bit 3 of a word). Some vendors number bits 1–16 or use octal bit numbering (0–7, 10–17) in legacy address forms, so verify against platform documentation.

#### Byte Order (Endianness)

When multi-byte values (16-, 32-, or 64-bit) are transferred over networks or stored in memory, the order of bytes matters:

- **Big-endian**: most significant byte first (Modbus register payload convention for individual 16-bit registers is big-endian within a register).
- **Little-endian**: least significant byte first (common in x86 processors and many industrial protocols such as EtherNet/IP/CIP).

Example: the 32-bit hex value `16#12345678` appears as bytes `12 34 56 78` (big-endian) or `78 56 34 12` (little-endian). For 32-bit values spanning two 16-bit Modbus registers, the **word order** is device-specific, and both byte order and word order must be confirmed from the device manual. [Inference] Mismatched endianness is a frequent cause of garbled 32-bit and floating-point values when integrating devices from different vendors.

#### Readability Grouping

Long binary strings are grouped in nibbles for readability, for example `2#1101_0110_1010_0011`, and long hex values are grouped by byte or word, for example `16#DEAD_BEEF`. IEC 61131-3 permits single underscores between digits in based literals.

---

### Practical PLC Examples

#### Example 1: Decoding a Status Word

A drive reports a 16-bit status word of `16#0637`. Interpret which flags are set, assuming the following (illustrative) bit definitions:

| Bit | Meaning |
| --- | --- |
| 0 | Ready to switch on |
| 1 | Switched on |
| 2 | Operation enabled |
| 3 | Fault |
| 4 | Voltage enabled |
| 5 | Quick stop (active low) |
| 9 | Remote |

Convert hex to binary:



```
Hex:      0      6      3      7
Binary: 0000   0110   0011   0111
Bits:   15-12  11-8   7-4    3-0
```

Full binary: `0000 0110 0011 0111`.

- Bits 0, 1, 2 are `1`: ready, switched on, operation enabled.
- Bit 3 is `0`: no fault.
- Bit 4 is `1`: voltage enabled.
- Bit 5 is `1`: quick stop not active (active low).
- Bit 9 is `1`: remote control active.

The drive is running-ready with no faults. Note that bit meanings are defined by each drive's manual; the table above is illustrative.

#### Example 2: Masking with Hexadecimal Constants

Isolate the low byte of a 16-bit word using a bitwise AND with a hex mask.

Structured Text (IEC 61131-3):

```iecst
VAR
    RawWord   : WORD := 16#A5C3;
    LowByte   : WORD;
    HighByte  : WORD;
END_VAR

LowByte  := RawWord AND 16#00FF;          // Result: 16#00C3
HighByte := SHR(RawWord, 8) AND 16#00FF;  // Result: 16#00A5
```

**Output**

| Variable | Hex | Binary |
| --- | --- | --- |
| RawWord | `16#A5C3` | `1010 0101 1100 0011` |
| Mask | `16#00FF` | `0000 0000 1111 1111` |
| LowByte | `16#00C3` | `0000 0000 1100 0011` |
| HighByte | `16#00A5` | `0000 0000 1010 0101` |

#### Example 3: Setting, Clearing, and Toggling Bits

```iecst
VAR
    ControlWord : WORD := 16#0000;
END_VAR

// Set bit 3 (OR with 2#0000_0000_0000_1000 = 16#0008)
ControlWord := ControlWord OR 16#0008;

// Clear bit 3 (AND with the complement of the mask)
ControlWord := ControlWord AND NOT(16#0008);

// Toggle bit 3 (XOR with the mask)
ControlWord := ControlWord XOR 16#0008;

// Test bit 3
IF (ControlWord AND 16#0008) <> 0 THEN
    // bit 3 is set
END_IF;
```

Each mask is a single `1` in the target bit position, and hex makes it easy to compute: bit $n$ has mask $2^n$, so bit 0 = `16#0001`, bit 1 = `16#0002`, bit 2 = `16#0004`, bit 3 = `16#0008`, bit 4 = `16#0010`, bit 8 = `16#0100`, bit 15 = `16#8000`.

#### Example 3b: Ladder Logic Perspective

In ladder logic, individual bit instructions (examine-if-closed, output-energize) operate on single bits, while word-level instructions such as MOVE, AND, OR, and XOR operate on entire words with hex or binary constants. A typical pattern is a MOVE instruction loading `16#0005` (binary `0000 0000 0000 0101`) into an output word to energize outputs 0 and 2 simultaneously.

#### Example 4: Analog Module Raw Counts

A 12-bit analog input module (0–10 V mapped to 0–4095 counts) returns raw hex `16#0800`.

$$0800_{16} = 8 \cdot 16^2 = 2048_{10}$$



$$V = \frac{2048}{4095} \times 10\ \text{V} \approx 5.0\ \text{V}$$

The raw value sits at roughly mid-scale. Actual scaling, justification (left- or right-justified within the 16-bit word), and range depend on the specific module, so consult its data sheet. [Inference] Some modules left-justify a 12-bit value so that the raw word appears as `16#8000` at mid-scale rather than `16#0800`.

#### Example 5: Legacy Octal I/O Addressing

On a legacy octal-addressed platform, an input at address `I:013/07` refers to:

- Word/group **13 (octal)** = $1 \cdot 8 + 3 = 11$ decimal,
- Bit **07 (octal)** = 7 decimal.

If a technician counts terminals in decimal, they will miscount whenever the address passes 07 (the next terminal is `10`, not `08`). Always confirm whether an address is octal or decimal before troubleshooting.

#### Example 6: ASCII in Hex

A serial message to a barcode reader must include the string `OK` followed by a carriage return and line feed:

| Character | Hex | Binary |
| --- | --- | --- |
| O | `16#4F` | `0100 1111` |
| K | `16#4B` | `0100 1011` |
| CR | `16#0D` | `0000 1101` |
| LF | `16#0A` | `0000 1010` |

Transmitted byte sequence: `4F 4B 0D 0A`.

---

### Mermaid Diagram: Choosing a Representation

```mermaid
flowchart TD
    A[Need to work with a value] --> B{What is the task?}
    B -->|Inspect or set individual flags| C[Use Binary]
    B -->|Read word or byte data compactly| D[Use Hexadecimal]
    B -->|Work with legacy octal I/O addresses| E[Use Octal]
    B -->|Display to operator or do engineering math| F[Use Decimal]
    C --> G[Group bits in nibbles for readability]
    D --> H[Each hex digit equals 4 bits]
    E --> I[Each octal digit equals 3 bits]
    F --> J[Convert to and from binary for logic]
```

---

### Arithmetic in Binary and Hexadecimal

#### Binary Addition Rules

| A | B | Carry In | Sum | Carry Out |
| --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 | 0 |
| 1 | 0 | 0 | 1 | 0 |
| 1 | 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 1 | 1 |

**Example**: `2#0110 1101` + `2#0011 1011`



```
   0110 1101   (109)
 + 0011 1011   (59)
 -----------
   1010 1000   (168)
```

#### Hexadecimal Addition

Add digit by digit; if a column sum reaches 16 or more, subtract 16 and carry 1.

**Example**: `16#3AF` + `16#1C5`



```
Column 0: F(15) + 5 = 20 → 20 - 16 = 4, carry 1
Column 1: A(10) + C(12) + 1 = 23 → 23 - 16 = 7, carry 1
Column 2: 3 + 1 + 1 = 5
Result: 16#574
```

Verification in decimal: $943 + 453 = 1396$, and $16\#574 = 5\cdot256 + 7\cdot16 + 4 = 1280 + 112 + 4 = 1396$. ✓

#### Overflow

Fixed-width PLC data types wrap or flag overflow when a result exceeds the type's range. For example, adding `16#0001` to an unsigned 16-bit value `16#FFFF` yields `16#0000` with a carry-out. Behavior on overflow (wrap-around, saturation, or setting an overflow flag) is platform- and instruction-dependent, so behavior may vary between controllers.

---

### Relationship to Signed Numbers

Binary, octal, and hex are notations for **bit patterns**; how a pattern is interpreted (unsigned, signed two's complement, BCD, floating-point) is a separate matter. The same 16-bit pattern can represent different values:

| Bit Pattern | Hex | Unsigned (UINT) | Signed (INT, two's complement) |
| --- | --- | --- | --- |
| `0111 1111 1111 1111` | `16#7FFF` | 32,767 | 32,767 |
| `1000 0000 0000 0000` | `16#8000` | 32,768 | -32,768 |
| `1111 1111 1111 1111` | `16#FFFF` | 65,535 | -1 |
| `1111 1111 1111 1110` | `16#FFFE` | 65,534 | -2 |

For an $n$-bit two's complement integer, the range is:

$$-2^{n-1} \le N \le 2^{n-1} - 1$$

To interpret a two's complement hex value as negative, check whether the most significant bit is 1 (for 16-bit hex, whether the leading hex digit is 8–F), then compute $N = \text{unsigned value} - 2^n$. For instance, $16#FFFE = 65534 - 65536 = -2$.

---

### BCD (Binary-Coded Decimal) Compared with Hexadecimal

BCD encodes each **decimal** digit in its own 4-bit nibble. Because it uses the same nibble grouping as hex, BCD values look like hex values that happen to contain only the digits 0–9.

| Decimal | BCD (16-bit) | Same pattern read as Hex | Pure binary |
| --- | --- | --- | --- |
| 1234 | `0001 0010 0011 0100` = `16#1234` | 4660 decimal | `0000 0100 1101 0010` = `16#04D2` |
| 95 | `0000 0000 1001 0101` = `16#0095` | 149 decimal | `0000 0000 0101 1111` = `16#005F` |

BCD is common for thumbwheel switches, seven-segment displays, and some older instruments. A frequent error is treating a BCD word as a binary integer (or vice versa), which produces wildly incorrect values. Most PLC platforms provide dedicated BCD-to-integer and integer-to-BCD conversion instructions (often named `BCD_TO_INT`/`INT_TO_BCD` or similar, with vendor-specific names).

---

### Common Pitfalls and Troubleshooting

**Key Points**

- **Mixing bases**: reading `16#10` as ten instead of sixteen, or reading an octal address as decimal.
- **Missing prefixes**: a literal written as `0100` may be decimal 100, octal 64, or binary-like, depending on the platform's parsing rules. Use explicit based-literal prefixes wherever the language supports them.
- **Sign misinterpretation**: displaying an `INT` in hex shows the two's complement pattern, not a "negative hex number."
- **Endianness mismatches**: 32-bit and floating-point values transferred over Modbus or other networks may require byte or word swapping.
- **Bit-numbering confusion**: bit 0 versus bit 1 as the first bit; MSB-first versus LSB-first documentation.
- **BCD versus binary**: using an integer instruction on a BCD word.
- **Octal digit errors**: the digits 8 and 9 never appear in octal addresses; encountering them means the number is not octal.
- **Leading zeros**: `16#00FF` and `16#FF` are equal numerically, but leading zeros communicate intended word width and should be kept in documentation and masks.
- **Display radix in monitoring tools**: online monitoring windows can toggle the display radix; confirm the radix before quoting a value in a fault report.

---

### Quick Mental-Math Techniques

1. **Memorize the nibble table** (0000–1111 ↔ 0–F). This single table makes binary-to-hex conversion nearly instant.
2. **Powers of two**: 1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, ..., 65536.
3. **Hex digit values in a byte**: the high nibble is worth 16 times its digit, so `16#B7` = $11 \cdot 16 + 7 = 183$.
4. **Bit-to-hex weights per nibble**: within any nibble, the bit weights are 8, 4, 2, 1. The nibble `1011` = 8 + 2 + 1 = 11 = B.
5. **Round-number anchors**: `16#FF` = 255, `16#100` = 256, `16#3E8` = 1000, `16#7FFF` = 32,767, `16#FFFF` = 65,535.

---

### Practice Exercises

1. Convert `2#1100 1010` to octal, decimal, and hex.
2. Convert `16#7E` to binary and decimal.
3. Convert decimal 1,000 to binary, octal, and hex.
4. Convert `8#377` to hex.
5. A status word reads `16#2481`. Which bits (0–15) are set?
6. Write the hex mask that sets bits 2, 5, and 11 of a 16-bit word.
7. Interpret `16#F0C8` as both an unsigned 16-bit integer and a signed 16-bit integer.
8. A legacy PLC lists an input at `I:024/11` (octal). Convert both parts to decimal.

**Answers**

1. Binary `1100 1010` → octal `8#312`, decimal 202, hex `16#CA`.
2. `16#7E` → `2#0111 1110` = 126.
3. 1000 → `2#11 1110 1000` = `8#1750` = `16#3E8`.
4. `8#377` = `2#011 111 111` = `2#0 1111 1111` = `16#FF`.
5. `16#2481` = `0010 0100 1000 0001` → bits 0, 7, 10, 13 are set.
6. Bits 2, 5, 11: $2^2 + 2^5 + 2^{11} = 4 + 32 + 2048 = 2084$ → `16#0824`.
7. Unsigned: $15 \cdot 4096 + 0 + 12 \cdot 16 + 8 = 61440 + 192 + 8 = 61640$. Signed: $61640 - 65536 = -3896$.
8. `024` octal = $2 \cdot 8 + 4 = 20$ decimal; `11` octal = 9 decimal.

---

### Conclusion

Binary, octal, and hexadecimal are three views of the same underlying bit patterns. Binary exposes individual bits and is essential for understanding discrete I/O, flags, and masks. Octal appears mainly in legacy PLC addressing and documentation, where each digit represents three bits. Hexadecimal is the modern shorthand for words, bytes, registers, fault codes, and network payloads, where each digit represents exactly four bits. Mastery of the grouping-based conversions between these systems, plus positional conversion to decimal, and awareness of signedness, BCD, and endianness, provides the foundation for reliable PLC programming, commissioning, and troubleshooting.

**Next Steps**

Continue by studying how bit patterns are interpreted as numbers and data types, and how those interpretations are used in PLC instructions.

**Related Topics**

- Decimal-to-binary conversion algorithms and hand-calculation techniques
- Signed number representation: sign-magnitude, one's complement, and two's complement
- Binary-Coded Decimal (BCD) and Gray code
- IEEE 754 floating-point representation (`REAL` and `LREAL`)
- IEC 61131-3 elementary data types (`BOOL`, `BYTE`, `WORD`, `DWORD`, `INT`, `UINT`, `DINT`, `LWORD`)
- Bitwise logical instructions: AND, OR, XOR, NOT, shift, and rotate
- Bit masking and flag-word design
- PLC memory organization and addressing schemes (octal, hex, symbolic)
- Byte order and word order in Modbus, PROFIBUS, PROFINET, and EtherNet/IP
- ASCII and character encoding in serial PLC communication
- Analog I/O scaling, resolution, and raw counts
- Checksums and CRC calculations in industrial communications
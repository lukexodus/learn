## Binary Number System Fundamentals

### Overview

The binary number system is the foundational numbering scheme underlying all digital computing, including PLCs. Every piece of data a PLC processes — input states, internal memory values, program logic evaluation — is ultimately represented and manipulated in binary form at the hardware level. Understanding binary representation is essential for interpreting status displays, working with bit-level addressing, and troubleshooting data-related issues in PLC programming.

### Key Points

- Binary is a base-2 numbering system using only two digits: 0 and 1, corresponding directly to the two possible states of a digital electronic circuit (off/on, low voltage/high voltage).
- Each binary digit is called a **bit** (binary digit); bits are commonly grouped into larger units such as nibbles (4 bits), bytes (8 bits), and words (16 or 32 bits, depending on platform).
- PLCs use binary internally to represent everything from simple discrete input/output states to the underlying storage of decimal numbers, characters, and floating-point values.
- Converting between binary, decimal, and hexadecimal representations is a foundational skill for interpreting PLC data displays and understanding memory addressing.

### Why Binary in Digital Systems

Digital electronic circuits fundamentally operate using two distinguishable voltage states — commonly a "high" voltage level and a "low" voltage level (or their absence). Binary's two-digit system maps directly onto this physical reality: a "1" represents the high/on state, and a "0" represents the low/off state. This direct correspondence between the mathematical number system and the physical electrical states is why virtually all digital computing hardware, including PLC CPUs, is built around binary representation rather than the familiar decimal (base-10) system used in everyday human arithmetic.

### Binary Place Value System

Like decimal, binary is a **positional numbering system**, where each digit's position determines its value contribution, but using powers of 2 instead of powers of 10.

$$\text{Value} = \sum_{i=0}^{n} b_i \times 2^i$$

Where $b_i$ is the binary digit (0 or 1) at position $i$, counting from the rightmost digit (position 0).

**Example: Converting Binary to Decimal**

The binary number `1011` converts to decimal as follows:

$$1011_2 = (1 \times 2^3) + (0 \times 2^2) + (1 \times 2^1) + (1 \times 2^0)$$



$$= 8 + 0 + 2 + 1 = 11_{10}$$

```mermaid
flowchart LR
    A["Bit Position: 3 2 1 0"] --> B["Binary: 1 0 1 1"]
    B --> C["Place Value: 8 4 2 1"]
    C --> D["Sum Where Bit=1: 8+0+2+1"]
    D --> E["Decimal: 11"]
```

### Decimal to Binary Conversion

A common conversion method is **repeated division by 2**, recording the remainder at each step, then reading the remainders in reverse order.

**Example: Converting decimal 25 to binary**

| Step | Division | Quotient | Remainder |
| --- | --- | --- | --- |
| 1 | $25 \div 2$ | 12 | 1 |
| 2 | $12 \div 2$ | 6 | 0 |
| 3 | $6 \div 2$ | 3 | 0 |
| 4 | $3 \div 2$ | 1 | 1 |
| 5 | $1 \div 2$ | 0 | 1 |

Reading the remainders from bottom to top: $25_{10} = 11001_2$

**Verification:** $16 + 8 + 0 + 0 + 1 = 25$ ✓

### Bits, Nibbles, Bytes, and Words

| Unit | Number of Bits | Typical Use |
| --- | --- | --- |
| Bit | 1 | Single discrete state (on/off, true/false) |
| Nibble | 4 | Represents a single hexadecimal digit |
| Byte | 8 | Common unit for character encoding, small integer values |
| Word | 16 (varies by platform) | Common PLC data register size for integer values |
| Double Word (DWord) | 32 | Extended integer or floating-point storage |

[Inference] The exact terminology and default word size conventions vary somewhat by manufacturer and platform generation; while 16-bit words are a common historical convention in many PLC platforms, modern systems increasingly work natively with 32-bit or larger data types for many operations, so specific data type sizing should be confirmed against the platform's documentation rather than assumed universally.

### Binary Representation in PLC Context

**Digital I/O Status:** Each digital input or output point is inherently represented as a single bit — 1 for ON/energized, 0 for OFF/de-energized. The input and output image tables discussed in scan cycle operation are, at their lowest level, collections of these individual bits organized into bytes or words for memory addressing purposes.

**Example: Byte Representing 8 Digital Inputs**

If a digital input module has 8 points, and inputs 0, 2, and 5 are currently energized while all others are OFF, the resulting byte value (reading bit 7 down to bit 0) would be:

```mermaid
flowchart LR
    A["Bit: 7 6 5 4 3 2 1 0"]
    B["State: 0 0 1 0 0 1 0 1"]
```

This byte pattern `00100101` corresponds to decimal value 37 ($32 + 4 + 1 = 37$), though in practice, PLC programming software typically displays individual bit states directly (as ON/OFF per point) rather than requiring the programmer to manually interpret the combined byte value.

### Binary Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 220">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Binary Bit Weighting (svg_diagram)</text>
<rect x="60" y="60" width="70" height="60" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="95" y="85" text-anchor="middle" font-size="14">1</text>
<text x="95" y="105" text-anchor="middle" font-size="11">128</text>
<rect x="130" y="60" width="70" height="60" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="165" y="85" text-anchor="middle" font-size="14">0</text>
<text x="165" y="105" text-anchor="middle" font-size="11">64</text>
<rect x="200" y="60" width="70" height="60" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="235" y="85" text-anchor="middle" font-size="14">1</text>
<text x="235" y="105" text-anchor="middle" font-size="11">32</text>
<rect x="270" y="60" width="70" height="60" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="305" y="85" text-anchor="middle" font-size="14">1</text>
<text x="305" y="105" text-anchor="middle" font-size="11">16</text>
<rect x="340" y="60" width="70" height="60" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="375" y="85" text-anchor="middle" font-size="14">0</text>
<text x="375" y="105" text-anchor="middle" font-size="11">8</text>
<rect x="410" y="60" width="70" height="60" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="445" y="85" text-anchor="middle" font-size="14">1</text>
<text x="445" y="105" text-anchor="middle" font-size="11">4</text>
<rect x="480" y="60" width="70" height="60" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="515" y="85" text-anchor="middle" font-size="14">0</text>
<text x="515" y="105" text-anchor="middle" font-size="11">2</text>
<rect x="550" y="60" width="70" height="60" fill="none" stroke="#2b6cb0" stroke-width="2" />
<text x="585" y="85" text-anchor="middle" font-size="14">1</text>
<text x="585" y="105" text-anchor="middle" font-size="11">1</text>
<text x="350" y="160" text-anchor="middle" font-size="12">10111010 = 128+32+16+4+1 = 181</text>
</svg>

### Binary Arithmetic Basics

Binary arithmetic follows rules directly analogous to decimal arithmetic, but with only two digits.

**Binary Addition Rules:**

- $0 + 0 = 0$
- $0 + 1 = 1$
- $1 + 1 = 10$ (write 0, carry 1)
- $1 + 1 + 1 = 11$ (write 1, carry 1)

**Example: Adding binary 0110 (6) and 0011 (3)**

```mermaid
flowchart TD
    A["  0110 (6)"]
    B["+ 0011 (3)"]
    C["--------"]
    D["  1001 (9)"]
```

[Inference] While understanding binary arithmetic principles is conceptually useful, PLC programmers virtually never perform binary addition manually in practice; the CPU and programming software handle all binary-level arithmetic internally, and programmers typically work with decimal or engineering-unit representations of values rather than manipulating raw binary directly, except when specifically working with bit-level logical operations or examining raw memory displays for diagnostic purposes.

### Practical Relevance in PLC Programming

- **Bit-level addressing** — understanding binary helps clarify why addresses like `I:1/0` through `I:1/7` represent individual bits within a single byte-sized input word
- **Status word interpretation** — many diagnostic or status registers pack multiple boolean flags into a single word, requiring binary interpretation (often via hexadecimal shorthand) to decode which specific bits are set
- **Bitwise logical instructions** — AND, OR, XOR, and NOT instructions operate at the binary bit level, and understanding binary representation clarifies exactly what these instructions do to underlying data
- **Data type storage** — understanding that all data types (integers, floating-point numbers, even ASCII characters) are ultimately stored as binary patterns underlies more advanced topics like data type conversion and memory overlay behavior

### Conclusion

The binary number system forms the foundational representation underlying all PLC data, from simple discrete I/O states to complex internal calculations. Its direct correspondence to the two-state nature of digital electronic circuits makes it the natural numbering system for computing hardware, while understanding binary place value, conversion methods, and basic arithmetic provides essential grounding for interpreting bit-level addressing, status registers, and logical bitwise operations encountered throughout PLC programming.

**Related Topics**

- Hexadecimal and Octal Number Systems in PLC Applications
- Binary-Coded Decimal (BCD) Representation
- Data Types and Tag Structures in IEC 61131-3 Programming
- Bitwise Logical Instructions (AND, OR, XOR, NOT)
- Memory Types and Organization
- Floating-Point Number Representation (IEEE 754)
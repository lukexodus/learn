## Octal and Hexadecimal Number Systems

### Overview

Octal (base-8) and hexadecimal (base-16) number systems serve as compact, human-readable shorthand representations of underlying binary data. Because binary numbers become unwieldy to read and write as they grow longer, both octal and hexadecimal provide more compact notations that map cleanly onto binary groupings, making them valuable tools for interpreting PLC memory addresses, status registers, and diagnostic displays without working directly in lengthy binary strings.

### Key Points

- **Octal** uses eight digits (0–7), with each octal digit representing exactly 3 binary bits.
- **Hexadecimal** uses sixteen symbols (0–9, then A–F), with each hexadecimal digit representing exactly 4 binary bits (one nibble).
- Hexadecimal is significantly more common than octal in modern PLC applications, particularly for representing byte and word values, memory addresses, and status/fault codes.
- Both systems exist primarily as convenient shorthand for binary; the underlying data the CPU processes remains binary regardless of which system a human reads it in.

### Hexadecimal Number System

Hexadecimal (often abbreviated "hex") uses sixteen distinct symbols: the digits 0 through 9, followed by the letters A through F representing values 10 through 15.

| Hex Digit | Decimal Value | Binary (4-bit) |
| --- | --- | --- |
| 0 | 0 | 0000 |
| 1 | 1 | 0001 |
| 2 | 2 | 0010 |
| 3 | 3 | 0011 |
| 4 | 4 | 0100 |
| 5 | 5 | 0101 |
| 6 | 6 | 0110 |
| 7 | 7 | 0111 |
| 8 | 8 | 1000 |
| 9 | 9 | 1001 |
| A | 10 | 1010 |
| B | 11 | 1011 |
| C | 12 | 1100 |
| D | 13 | 1101 |
| E | 14 | 1110 |
| F | 15 | 1111 |

**Why Hexadecimal Maps Cleanly to Binary:** Because $2^4 = 16$, exactly one hexadecimal digit represents exactly one nibble (4 bits) of binary data with no remainder or overlap, making conversion between the two systems straightforward and making hex a natural, compact shorthand for binary data.

### Hexadecimal-Binary Conversion Diagram

```mermaid
flowchart LR
    A["Binary: 1010 1111 0011 0110"] --> B["Group into Nibbles"]
    B --> C["A F 3 6"]
    C --> D["Hex: AF36"]
```

### Converting Hexadecimal to Decimal

$$\text{Value} = \sum_{i=0}^{n} h_i \times 16^i$$

Where $h_i$ is the hexadecimal digit's decimal equivalent at position $i$.

**Example: Converting hex `2F` to decimal**

$$2F_{16} = (2 \times 16^1) + (15 \times 16^0) = 32 + 15 = 47_{10}$$

### Converting Decimal to Hexadecimal

Similar to binary conversion, using **repeated division by 16**.

**Example: Converting decimal 500 to hexadecimal**

| Step | Division | Quotient | Remainder | Hex Digit |
| --- | --- | --- | --- | --- |
| 1 | $500 \div 16$ | 31 | 4 | 4 |
| 2 | $31 \div 16$ | 1 | 15 | F |
| 3 | $1 \div 16$ | 0 | 1 | 1 |

Reading remainders bottom to top: $500_{10} = 1F4_{16}$

**Verification:** $(1 \times 256) + (15 \times 16) + (4 \times 1) = 256 + 240 + 4 = 500$ ✓

### Octal Number System

Octal uses eight digits: 0 through 7, with each octal digit representing exactly 3 binary bits.

| Octal Digit | Decimal Value | Binary (3-bit) |
| --- | --- | --- |
| 0 | 0 | 000 |
| 1 | 1 | 001 |
| 2 | 2 | 010 |
| 3 | 3 | 011 |
| 4 | 4 | 100 |
| 5 | 5 | 101 |
| 6 | 6 | 110 |
| 7 | 7 | 111 |

**Example: Converting binary `101110` to octal**

Grouping into sets of 3 bits from the right: `101` `110` → octal digits 5 and 6 → $56_8$

$$56_8 = (5 \times 8^1) + (6 \times 8^0) = 40 + 6 = 46_{10}$$

### Octal Usage in PLC Context

[Inference] Octal numbering has historically appeared in certain older PLC platforms, particularly for I/O addressing conventions in some legacy systems where I/O point counts were organized in groups of eight, aligning naturally with octal's base-8 structure. However, octal is considerably less prevalent in current-generation PLC platforms compared to hexadecimal, and its specific historical or continued use should be verified against the particular manufacturer and platform in question, as conventions vary and this represents a general historical pattern rather than a universal rule across all platforms or eras.

### Hexadecimal Usage in PLC Context

Hexadecimal appears frequently in PLC programming and diagnostics for:

- **Status and fault code registers** — many platforms represent multi-bit status or fault words in hexadecimal shorthand (e.g., a fault code displayed as `0x8004`) since this compactly represents the underlying 16-bit binary pattern
- **Memory address display** — some programming software and documentation reference memory locations using hexadecimal notation
- **Bitwise mask values** — when using AND/OR/XOR bitwise instructions to test or set specific bits within a word, the mask value is frequently expressed in hexadecimal for compactness (e.g., masking the lower nibble of a byte using `0x0F`)
- **Communication protocol data** — many industrial protocols document specific message byte values and register contents in hexadecimal within their technical specifications

### Number System Comparison Table

| System | Base | Digits Used | Bits per Digit | Common PLC Use |
| --- | --- | --- | --- | --- |
| Binary | 2 | 0–1 | 1 | Fundamental machine representation |
| Octal | 8 | 0–7 | 3 | Legacy I/O addressing (some platforms) |
| Decimal | 10 | 0–9 | N/A (not a clean binary grouping) | Human-readable engineering values |
| Hexadecimal | 16 | 0–9, A–F | 4 | Status codes, addresses, bitmasks |

### Cross-Base Conversion Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Number Base Relationships (svg_diagram)</text>
<rect x="280" y="50" width="140" height="50" fill="none" stroke="#2b6cb0" stroke-width="2" rx="4" />
<text x="350" y="80" text-anchor="middle" font-size="12">Binary (Base 2)</text>
<line x1="350" y1="100" x2="150" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="350" y1="100" x2="350" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="350" y1="100" x2="550" y2="150" stroke="#333" stroke-width="1.5" />
<rect x="80" y="150" width="140" height="50" fill="none" stroke="#2f855a" stroke-width="2" rx="4" />
<text x="150" y="180" text-anchor="middle" font-size="12">Octal (Base 8)</text>
<rect x="280" y="150" width="140" height="50" fill="none" stroke="#b83280" stroke-width="2" rx="4" />
<text x="350" y="180" text-anchor="middle" font-size="12">Decimal (Base 10)</text>
<rect x="480" y="150" width="140" height="50" fill="none" stroke="#c05621" stroke-width="2" rx="4" />
<text x="550" y="180" text-anchor="middle" font-size="12">Hex (Base 16)</text>
<text x="350" y="230" text-anchor="middle" font-size="11" fill="#555">Octal and Hex map directly to binary groupings; Decimal requires conversion</text>
</svg>

### Practical Example: Interpreting a Status Word

Suppose a PLC fault diagnostic register displays the hexadecimal value `0x0025`. To interpret which specific fault bits are set:

1. Convert hex to binary: `0025` → `0000 0000 0010 0101`
2. Identify set bits (reading right to left, starting at bit 0): bit 0, bit 2, and bit 5 are set (value 1)
3. Cross-reference bits 0, 2, and 5 against the manufacturer's documented fault code bit definitions to determine the specific fault conditions indicated

[Unverified] The specific bit-to-fault mapping is entirely manufacturer and module-specific; this example illustrates the general conversion and interpretation method only, and actual fault code bit definitions must be obtained from the specific platform's diagnostic reference documentation.

### Practical Relevance in PLC Programming

- **Faster mental conversion** — because each hex digit maps to exactly 4 bits, experienced technicians can often convert between hex and binary directly by memorizing the 16-symbol table, without needing to go through decimal as an intermediate step
- **Bitmasking operations** — hexadecimal is the conventional way to express bitmask constants in AND/OR/XOR instructions used to test, set, or clear specific bits within a word without affecting other bits
- **Reading manufacturer documentation** — many datasheets, protocol specifications, and fault code references use hexadecimal notation, making fluency in hex-to-binary-to-decimal conversion a practical necessity for effective troubleshooting

### Conclusion

Octal and hexadecimal number systems serve as compact, binary-aligned shorthand notations that simplify working with the underlying binary data PLCs process. While hexadecimal sees far more common use in modern PLC platforms — particularly for status codes, memory addressing, and bitmask operations — understanding both systems' clean mapping to binary groupings (3 bits for octal, 4 bits for hexadecimal) provides essential fluency for interpreting diagnostic displays, datasheets, and protocol documentation encountered throughout PLC programming and troubleshooting work.

**Related Topics**

- Binary Number System Fundamentals
- Binary-Coded Decimal (BCD) Representation
- Bitwise Logical Instructions (AND, OR, XOR, NOT)
- Data Types and Tag Structures in IEC 61131-3 Programming
- Fault Diagnostics and Troubleshooting Methodology
- Memory Types and Organization
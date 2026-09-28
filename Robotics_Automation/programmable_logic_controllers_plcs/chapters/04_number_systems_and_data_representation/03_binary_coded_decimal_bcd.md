## Binary Coded Decimal (BCD)

### Overview

Binary Coded Decimal (BCD) is a data representation method that encodes each individual decimal digit using its own fixed 4-bit binary pattern, rather than converting the entire number into pure binary. This representation historically emerged from the need to interface digital systems with human-readable decimal displays and mechanical decimal input devices, and it remains relevant in PLC applications today for interfacing with thumbwheel switches, seven-segment displays, and certain legacy communication protocols.

### Key Points

- BCD encodes each decimal digit (0–9) as its own separate 4-bit binary group, rather than converting the entire multi-digit number into a single pure binary value.
- BCD is distinct from standard binary representation, even though both use only 0s and 1s; the two systems represent the same decimal number differently.
- Common PLC applications for BCD include reading thumbwheel switch inputs, driving seven-segment displays, and interfacing with certain legacy equipment or protocols.
- Most modern PLC platforms provide dedicated conversion instructions to translate between BCD and standard integer representation, since internal arithmetic and logic operations are typically performed in pure binary rather than BCD.

### BCD Encoding Structure

Each decimal digit, 0 through 9, is represented by its 4-bit binary equivalent:

| Decimal Digit | BCD (4-bit) |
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

**Important distinction:** BCD only uses the 4-bit patterns corresponding to decimal digits 0–9; the remaining 4-bit combinations (1010 through 1111, representing 10–15 in pure binary) are **not valid BCD digit values** and would represent an invalid or corrupted BCD value if encountered.

### BCD vs. Pure Binary: A Critical Distinction

The same decimal number is represented completely differently in BCD versus pure binary.

**Example: Representing decimal 47**

**Pure Binary representation of 47:**

$$47_{10} = 101111_2$$

(a single 6-bit binary value representing the entire number)

**BCD representation of 47:**

Each digit is encoded separately:

- Digit "4" → `0100`
- Digit "7" → `0111`

Combined BCD: `0100 0111` (8 bits total, representing the two decimal digits separately)

```mermaid
flowchart TD
    A["Decimal: 47"] --> B["Pure Binary: 101111"]
    A --> C["BCD: 0100 0111"]
    B --> D["Single 6-bit value for entire number"]
    C --> E["Two separate 4-bit groups, one per digit"]
```

[Inference] This distinction is a common source of confusion for those new to the concept, since both representations use only 0s and 1s and can appear superficially similar; the key difference is that BCD deliberately preserves a direct digit-by-digit correspondence with the decimal representation, at the cost of being less memory-efficient than pure binary for the same numeric value, since BCD "wastes" the 6 unused 4-bit combinations per digit that pure binary would otherwise be able to use.

### Why BCD Exists: Practical Motivation

BCD's primary historical and continued advantage is **direct correspondence with human-readable decimal digits**, which simplifies interfacing with:

- **Thumbwheel switches** — mechanical rotary switches commonly used for operator-entered setpoints (e.g., a batch quantity or recipe number), where each switch wheel naturally outputs a 4-bit BCD pattern corresponding to its displayed decimal digit
- **Seven-segment displays** — numeric displays where each digit position needs to be driven independently; BCD-to-seven-segment decoder circuits (or equivalent PLC logic/instructions) directly convert each BCD digit into the appropriate segment pattern for that single displayed digit
- **Legacy equipment and protocols** — certain older industrial devices and communication formats were designed around BCD representation for straightforward decimal data exchange

### BCD Thumbwheel Switch Application Diagram

```mermaid
flowchart LR
    A[Thumbwheel Switch - Digit Position] --> B[Outputs 4-bit BCD Pattern]
    B --> C[PLC Digital Input Module]
    C --> D[BCD-to-Integer Conversion Instruction]
    D --> E[Standard Integer Value in PLC Memory]
```

### BCD-to-Seven-Segment Display Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 240">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">BCD to Seven-Segment Mapping (svg_diagram)</text>
<rect x="80" y="60" width="140" height="50" fill="none" stroke="#2b6cb0" stroke-width="2" rx="4" />
<text x="150" y="90" text-anchor="middle" font-size="12">BCD Input: 0111</text>
<line x1="220" y1="85" x2="280" y2="85" stroke="#333" stroke-width="2" />
<rect x="280" y="60" width="160" height="50" fill="none" stroke="#2f855a" stroke-width="2" rx="4" />
<text x="360" y="90" text-anchor="middle" font-size="12">BCD-to-7-Seg Decoder</text>
<line x1="440" y1="85" x2="500" y2="85" stroke="#333" stroke-width="2" />
<rect x="500" y="60" width="120" height="50" fill="none" stroke="#b83280" stroke-width="2" rx="4" />
<text x="560" y="90" text-anchor="middle" font-size="12">Displays: 7</text>
<text x="350" y="150" text-anchor="middle" font-size="11" fill="#555">Each BCD digit (0-9) maps to a unique segment pattern</text>
</svg>

### BCD Conversion Instructions in PLC Programming

Most PLC programming environments provide dedicated instructions to convert between BCD and standard binary/integer representation, since internal arithmetic (addition, subtraction, comparison) is typically performed using standard binary integer representation rather than BCD directly.

**Common Instruction Types (naming varies by manufacturer):**

- **BCD-to-Integer (FRD/BCD-to-BIN style instructions)** — converts an incoming BCD-encoded value (e.g., from a thumbwheel switch input) into a standard integer value usable in normal arithmetic and comparison logic
- **Integer-to-BCD (TOD/BIN-to-BCD style instructions)** — converts a standard integer value into BCD format, typically for output to a BCD-driven display device

[Unverified] Exact instruction names, mnemonics, and available conversion functions vary considerably across manufacturers and programming environments; some platforms may also perform BCD conversion implicitly as part of specific I/O module configurations rather than requiring an explicit conversion instruction in the user program. Specific instruction availability and behavior should be confirmed against the platform's instruction set reference.

### Practical Example: Thumbwheel Switch Recipe Selection

A machine operator uses a 2-digit BCD thumbwheel switch to select one of 99 possible recipe numbers.

**Process:**

1. The operator sets the thumbwheel to display "23" (recipe 23)
2. The switch outputs two separate 4-bit BCD patterns: `0010` (representing digit "2") and `0011` (representing digit "3") to eight digital input points on the PLC
3. The PLC program uses a BCD-to-Integer conversion instruction to convert this combined 8-bit BCD input pattern into a standard integer value of 23
4. The resulting integer value of 23 is then used in normal PLC logic (e.g., as an index into a recipe data array) rather than working with the raw BCD pattern directly

[Inference] This general workflow pattern is common across many PLC platforms offering BCD conversion capability; however, the specific input module wiring conventions, instruction syntax, and any configuration options (such as specifying the number of BCD digits being converted) are platform-specific and should be verified against the manufacturer's documentation for the exact hardware and software combination being used.

### BCD Validity Checking

Because not all possible 4-bit binary patterns represent valid BCD digits (only 0000 through 1001 are valid; 1010 through 1111 are invalid), some BCD conversion instructions include built-in validity checking, flagging an error condition if an invalid BCD pattern is encountered — for example, due to a malfunctioning thumbwheel switch or a wiring fault causing an unexpected input pattern.

[Unverified] Whether a specific platform's BCD conversion instruction performs this validity checking automatically, and what fault or error indication results from an invalid BCD input, varies by manufacturer and should be confirmed against the specific instruction's documented behavior, since relying on unverified automatic error detection could mask an underlying wiring or hardware fault if the assumption proves incorrect for the specific platform in use.

### Conclusion

Binary Coded Decimal provides a digit-by-digit binary encoding scheme that preserves direct correspondence with human-readable decimal representation, distinguishing it from standard pure binary encoding of the same numeric value. While less memory-efficient than pure binary, BCD remains practically relevant in PLC applications for interfacing with thumbwheel switches, seven-segment displays, and certain legacy equipment, with dedicated conversion instructions available on most platforms to translate between BCD and standard integer representation for use in normal program logic.

**Related Topics**

- Binary Number System Fundamentals
- Octal and Hexadecimal Number Systems
- Data Types and Tag Structures in IEC 61131-3 Programming
- Digital and Analog Input Modules
- Operator Interface Devices: Thumbwheel Switches and Seven-Segment Displays
- Data Conversion Instructions in Ladder Logic
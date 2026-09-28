## Integer, Floating Point, and String Data Types

### Overview

Beyond raw bit-groupings like bytes and words, PLC programming environments define higher-level data types — integers, floating-point numbers, and strings — that give specific meaning to how stored binary patterns should be interpreted and manipulated. Selecting the correct data type for a given variable affects numeric range, precision, memory consumption, and which programming instructions can validly operate on that value.

### Key Points

- **Integer types** store whole numbers with no fractional component, available in various bit-widths and signed/unsigned variants.
- **Floating-point types** store numbers with fractional components using a standardized format (commonly IEEE 754), trading some precision for a vastly larger representable range including very large and very small values.
- **String types** store sequences of characters (text), used for messages, labels, part numbers, and other textual data rather than numeric values.
- Choosing the appropriate data type affects both correctness (avoiding overflow or precision loss) and program efficiency (avoiding unnecessary memory consumption or processing overhead).

### Integer Data Types

Integer types represent whole numbers without fractional components, in various standard sizes.

| Common Type Name | Typical Bit Size | Signed Range |
| --- | --- | --- |
| SINT (Short Integer) | 8 | -128 to 127 |
| INT (Integer) | 16 | -32,768 to 32,767 |
| DINT (Double Integer) | 32 | -2,147,483,648 to 2,147,483,647 |
| LINT (Long Integer) | 64 | Approximately ±9.2 quintillion |

[Unverified] These specific type names (SINT, INT, DINT, LINT) reflect common IEC 61131-3 convention and are used similarly across several major platforms, but exact naming, availability, and bit-width conventions vary by manufacturer; some platforms may use different names or offer a different set of available integer sizes, so specific type names and ranges should be confirmed against the platform's programming reference.

**Common PLC Uses for Integers:**

- Counting operations (production counts, cycle counts)
- Discrete setpoints (temperature setpoint in whole degrees, speed in RPM)
- Array indexing and loop counters
- Raw or scaled analog I/O values, where the underlying data does not require fractional precision

### Floating-Point Data Types

Floating-point types represent numbers with fractional (decimal) components, using a standardized binary encoding scheme that trades some precision for the ability to represent an enormous range of values, including very large and very small magnitudes.

**IEEE 754 Single-Precision Format (commonly REAL or FLOAT, typically 32 bits):**

The IEEE 754 standard divides the 32 bits into three components:

$$\text{Value} = (-1)^{\text{sign}} \times 1.\text{mantissa} \times 2^{\text{exponent} - 127}$$

| Component | Bits | Purpose |
| --- | --- | --- |
| Sign | 1 | Indicates positive (0) or negative (1) |
| Exponent | 8 | Determines the scale/magnitude of the value |
| Mantissa (Fraction) | 23 | Determines the precision digits of the value |

```mermaid
flowchart LR
    A["32-bit IEEE 754 Single Precision"] --> B["Sign: 1 bit"]
    A --> C["Exponent: 8 bits"]
    A --> D["Mantissa: 23 bits"]
```

**Common PLC Uses for Floating-Point:**

- Process values requiring fractional precision (temperature in tenths of a degree, flow rate, pressure)
- Results of mathematical calculations involving division, scaling, or trigonometric functions
- PID loop calculations, where fractional precision in gain, setpoint, and process variable values is typically required for effective tuning

### Floating-Point Precision Limitations

[Inference] A commonly encountered characteristic of floating-point representation, stemming from its underlying binary encoding, is that certain decimal fractions cannot be represented with perfect exact precision, potentially resulting in very small rounding discrepancies during calculations (for example, a value that should mathematically equal exactly 0.3 might be stored internally as a value extremely close to but not perfectly exactly 0.3). This is a well-documented general characteristic of IEEE 754 floating-point arithmetic across virtually all computing platforms, not a defect specific to any particular PLC manufacturer, and is typically inconsequential for standard process control purposes given the tiny magnitude of the discrepancy, but can matter in specific cases such as exact equality comparisons between floating-point values.

**Practical Implication:** Directly comparing two floating-point values for exact equality (e.g., `IF Value = 100.0`) is generally discouraged in PLC programming and general software engineering practice; instead, comparing whether the value falls within a small acceptable tolerance band (e.g., `IF ABS(Value - 100.0) < 0.01`) is a more robust approach that accounts for potential minor floating-point precision discrepancies.

### String Data Types

String types store sequences of characters (letters, numbers, symbols) as text, rather than as numeric values to be used in arithmetic.

**Common Characteristics:**

- Strings are typically stored as an array of individual character codes (commonly ASCII), often accompanied by a length indicator specifying how many characters are currently valid within the allocated storage
- Maximum string length is typically a fixed, configurable limit defined either by the platform's default string data type or by the programmer when declaring the specific string variable
- String-specific instructions (concatenation, substring extraction, length calculation, string-to-number conversion) are provided separately from standard arithmetic instructions, since strings cannot be directly used in mathematical operations

**Common PLC Uses for Strings:**

- Displaying operator messages, alarm text, or status descriptions on an HMI
- Storing part numbers, batch/lot codes, or recipe names
- Formatting data for communication with external systems, printers, or barcode/label equipment
- Parsing incoming serial or network data that arrives in text format

### String Storage Structure Diagram

```mermaid
flowchart TD
    A[String Variable] --> B[Length Indicator]
    A --> C[Character Array]
    C --> C1["'H' (ASCII 72)"]
    C --> C2["'E' (ASCII 69)"]
    C --> C3["'L' (ASCII 76)"]
    C --> C4["'L' (ASCII 76)"]
    C --> C5["'O' (ASCII 79)"]
    B --> D["Length = 5"]
```

### Data Type Comparison Table

| Data Type Category | Represents | Typical Size | Common Use Case |
| --- | --- | --- | --- |
| Integer (INT/DINT) | Whole numbers | 16 or 32 bits | Counts, discrete setpoints, array indices |
| Floating-Point (REAL) | Fractional numbers | 32 bits (single precision) | Process values, PID calculations |
| String | Text/character sequences | Variable, platform-dependent max length | Messages, labels, part numbers |

### Data Type Selection Decision Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Data Type Selection Logic (svg_diagram)</text>
<rect x="270" y="50" width="160" height="50" fill="none" stroke="#333" stroke-width="2" rx="6" />
<text x="350" y="80" text-anchor="middle" font-size="11">What kind of value?</text>
<line x1="350" y1="100" x2="150" y2="140" stroke="#333" stroke-width="1.5" />
<line x1="350" y1="100" x2="350" y2="140" stroke="#333" stroke-width="1.5" />
<line x1="350" y1="100" x2="550" y2="140" stroke="#333" stroke-width="1.5" />
<rect x="60" y="140" width="180" height="60" fill="none" stroke="#2b6cb0" stroke-width="2" rx="4" />
<text x="150" y="165" text-anchor="middle" font-size="11">Whole Number Only</text>
<text x="150" y="185" text-anchor="middle" font-size="10">→ Integer (INT/DINT)</text>
<rect x="260" y="140" width="180" height="60" fill="none" stroke="#2f855a" stroke-width="2" rx="4" />
<text x="350" y="165" text-anchor="middle" font-size="11">Needs Decimals</text>
<text x="350" y="185" text-anchor="middle" font-size="10">→ Floating-Point (REAL)</text>
<rect x="460" y="140" width="180" height="60" fill="none" stroke="#b83280" stroke-width="2" rx="4" />
<text x="550" y="165" text-anchor="middle" font-size="11">Text/Characters</text>
<text x="550" y="185" text-anchor="middle" font-size="10">→ String</text>
</svg>

### Type Conversion Between Categories

Because integers, floating-point numbers, and strings are fundamentally different internal representations, converting between them requires explicit conversion instructions rather than direct assignment in most platforms:

- **Integer to Floating-Point (INT-to-REAL)** — expands the integer value into floating-point format, typically without loss of precision for reasonably sized integers, since floating-point's range generally exceeds standard integer ranges
- **Floating-Point to Integer (REAL-to-INT)** — truncates or rounds the fractional component, which is a lossy conversion; the specific rounding behavior (truncation toward zero, rounding to nearest, etc.) varies by platform and should be verified for applications where the exact rounding method matters
- **Numeric to String (INT-to-STRING, REAL-to-STRING)** — converts a numeric value into its text character representation, commonly used when preparing a value for HMI display or outbound serial/network communication
- **String to Numeric (STRING-to-INT, STRING-to-REAL)** — parses a text string into its corresponding numeric value, commonly used when receiving numeric data embedded within incoming text-based communication

[Unverified] Exact conversion instruction names, default rounding behavior for lossy conversions, and error handling for invalid conversion attempts (e.g., attempting to convert a non-numeric string to a numeric type) vary significantly by manufacturer and should be confirmed against the specific platform's instruction reference before being relied upon in critical logic.

### Practical Example: Selecting Data Types for a Batching Application

A batch mixing application requires:

- A batch counter tracking total batches completed (whole numbers, potentially large over the machine's lifetime) → **DINT (32-bit integer)**
- A tank level reading requiring precision to a tenth of a gallon → **REAL (floating-point)**
- An operator-entered recipe name displayed on the HMI → **STRING**
- A calculated ingredient ratio requiring fractional precision → **REAL (floating-point)**

[Inference] This type selection reflects general best-practice reasoning based on each value's inherent characteristics (whole vs. fractional, numeric vs. textual, and expected magnitude); actual implementation would also need to account for the specific platform's available data type names, default sizes, and any project-specific data type standardization conventions already established by the organization.

### Conclusion

Integer, floating-point, and string data types each serve distinct purposes in PLC programming, matched to the fundamental nature of the value being represented: whole numbers, fractional/decimal numbers, and text, respectively. Correctly selecting among these types — and understanding the explicit conversion instructions required to move data between them — is essential for avoiding numeric overflow, precision loss, and type-mismatch errors throughout program development, particularly as applications grow to include HMI displays, calculated process values, and text-based communication with external systems.

**Related Topics**

- Bit, Byte, Word, and Double Word Data Types
- Floating-Point Number Representation (IEEE 754) in Depth
- Data Types and Tag Structures in IEC 61131-3 Programming
- String Handling Instructions in Ladder Logic and Structured Text
- Analog Scaling and Engineering Unit Conversion in PLC Logic
- HMI Data Display and Operator Interface Design
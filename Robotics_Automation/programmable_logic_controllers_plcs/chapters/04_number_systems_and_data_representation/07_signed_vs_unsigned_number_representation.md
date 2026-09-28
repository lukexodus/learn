## Signed vs Unsigned Number Representation

### Overview

Signed and unsigned number representations define two distinct ways of interpreting the same underlying binary bit pattern — one allowing both positive and negative values, the other restricting interpretation to positive magnitudes only. Understanding this distinction is essential for correctly configuring data types, interpreting raw analog values, and avoiding a common class of subtle numeric errors that arise when a bit pattern is interpreted using the wrong convention.

### Key Points

- **Unsigned** representation interprets all available bits as contributing to a positive magnitude only, with no capacity to represent negative values.
- **Signed** representation reserves part of the interpretation (conventionally via two's complement encoding) to represent both positive and negative values, at the cost of halving the maximum positive range compared to an unsigned interpretation of the same bit width.
- The most common signed encoding method in modern computing, including PLCs, is **two's complement**, though understanding the underlying concept of sign-magnitude representation aids conceptual clarity.
- Misinterpreting a signed value as unsigned (or vice versa) produces a mathematically valid but practically incorrect number, a common source of subtle bugs when interfacing with analog modules, communication protocols, or third-party equipment.

### Unsigned Representation

In unsigned representation, every available bit contributes directly to representing a positive magnitude, with the full range of the bit width available exclusively for positive values (including zero).

**Range for an unsigned $n$-bit value:**

$$0 \text{ to } (2^n - 1)$$

**Example (8-bit unsigned):** $0$ to $255$

### Signed Representation: Two's Complement

The most widely used method for representing signed (positive and negative) values in modern binary computing is **two's complement** representation.

**Key Characteristics:**

- The most significant bit (leftmost bit) serves as an implicit sign indicator: 0 for positive values (including zero), 1 for negative values
- Unlike simpler "sign-magnitude" schemes (where the sign bit and magnitude are represented completely independently), two's complement integrates the sign into the overall numeric encoding, which simplifies binary arithmetic hardware design since addition and subtraction can be performed using the same circuitry regardless of the operands' signs

**Range for a signed $n$-bit two's complement value:**

$$-2^{n-1} \text{ to } (2^{n-1} - 1)$$

**Example (8-bit signed):** $-128$ to $127$

### Constructing a Negative Number in Two's Complement

To find the two's complement representation of a negative number:

1. Write the binary representation of the corresponding positive value
2. Invert every bit (change all 0s to 1s and all 1s to 0s) — this intermediate step is called the **one's complement**
3. Add 1 to the result

```mermaid
flowchart LR
    A["Positive Value: 5 = 00000101"] --> B["Invert All Bits: 11111010"]
    B --> C["Add 1: 11111011"]
    C --> D["Result: -5 in 8-bit Two's Complement"]
```

**Verification via addition:** Adding the two's complement representation of $-5$ (`11111011`) to the positive representation of $5$ (`00000101`) should yield zero (with the carry bit beyond the 8-bit width discarded):

```mermaid
flowchart TD
    A["  00000101 (5)"]
    B["+ 11111011 (-5)"]
    C["-----------"]
    D["(1) 00000000 (0, carry discarded)"]
```

### Signed vs. Unsigned Interpretation of the Same Bit Pattern

The exact same bit pattern represents entirely different numeric values depending on whether it is interpreted as signed or unsigned.

**Example: Interpreting the 8-bit pattern `11111011`**

| Interpretation | Resulting Value |
| --- | --- |
| Unsigned | 251 |
| Signed (two's complement) | -5 |

```mermaid
flowchart TD
    A["Bit Pattern: 11111011"] --> B{Interpretation?}
    B -->|Unsigned| C["Value = 251"]
    B -->|Signed Two's Complement| D["Value = -5"]
```

[Inference] This dual-interpretation characteristic of the underlying bit pattern is a common source of confusion and programming errors when a variable's signed/unsigned designation does not match the actual nature of the data it holds or the convention expected by a communicating device or protocol; correctly identifying which interpretation applies to a given piece of data is essential context that must come from the data type declaration or protocol specification, not from the bit pattern itself.

### Signed vs. Unsigned Range Comparison Table

| Bit Width | Unsigned Range | Signed (Two's Complement) Range |
| --- | --- | --- |
| 8 (Byte) | 0 to 255 | -128 to 127 |
| 16 (Word) | 0 to 65,535 | -32,768 to 32,767 |
| 32 (DWord) | 0 to 4,294,967,295 | -2,147,483,648 to 2,147,483,647 |

### Practical PLC Contexts Where Signed/Unsigned Matters

**Analog Input/Output Raw Values**

Many analog modules report or accept raw values across either a unipolar (unsigned, e.g., 0 to 20,000 for a 0-20mA input scaled to a 16-bit range) or bipolar (signed, e.g., -10,000 to +10,000 for a ±10V input) range, depending on the specific signal type and module configuration. Selecting the wrong signed/unsigned data type interpretation for the connected signal range would result in nonsensical or incorrect scaled engineering unit values.

**Communication Protocol Data Exchange**

Many industrial communication protocols (Modbus, EtherNet/IP, PROFINET) transmit raw register or word data without inherently specifying signed or unsigned interpretation at the protocol level; the signed/unsigned convention must be agreed upon and correctly configured on both the sending and receiving devices, since a mismatch would cause values above roughly half the unsigned range to be misinterpreted as negative numbers (or vice versa).

[Unverified] The specific default signed/unsigned convention assumed by a given protocol implementation, device, or specific register within a device's documented register map varies considerably and must be verified against that device's specific protocol documentation; this is a common practical integration issue when connecting third-party devices, particularly when documentation is incomplete or ambiguous about a given register's signed/unsigned convention.

**Subtraction Results Producing Unexpected Negative Values**

If a program performs subtraction on values stored in an unsigned data type, and the result would mathematically be negative, the actual stored result depends on the specific platform's underlying arithmetic behavior — commonly wrapping around to a very large unsigned value (due to the underlying two's complement arithmetic being reinterpreted as unsigned) rather than producing a true negative result, since the unsigned data type has no valid representation for a negative value.

[Unverified] Whether a specific platform's unsigned subtraction operation wraps around silently, flags an underflow/overflow status bit, or behaves in some other platform-specific manner varies by manufacturer and instruction set, and should be verified against the specific platform's documented arithmetic instruction behavior, since relying on an assumed behavior that does not match the actual platform could lead to undetected calculation errors.

### Signed/Unsigned Selection Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 240">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Choosing Signed vs Unsigned (svg_diagram)</text>
<rect x="60" y="60" width="260" height="140" fill="none" stroke="#2b6cb0" stroke-width="2" rx="6" />
<text x="190" y="85" text-anchor="middle" font-size="12" font-weight="bold">Use Unsigned When:</text>
<text x="190" y="115" text-anchor="middle" font-size="10">Value is never negative</text>
<text x="190" y="140" text-anchor="middle" font-size="10">(counts, positive-only sensors)</text>
<text x="190" y="165" text-anchor="middle" font-size="10">Need max positive range</text>
<rect x="380" y="60" width="260" height="140" fill="none" stroke="#2f855a" stroke-width="2" rx="6" />
<text x="510" y="85" text-anchor="middle" font-size="12" font-weight="bold">Use Signed When:</text>
<text x="510" y="115" text-anchor="middle" font-size="10">Value can be negative</text>
<text x="510" y="140" text-anchor="middle" font-size="10">(bipolar analog, calculated deltas)</text>
<text x="510" y="165" text-anchor="middle" font-size="10">Temperature below zero, etc.</text>
</svg>

### Example: Bipolar Analog Input Scaling Error

Consider a ±10V analog input module reporting raw values across a signed 16-bit range (-32,768 to 32,767, corresponding to -10V to +10V). If the PLC program incorrectly declares the tag receiving this raw value as an **unsigned** integer instead of signed:

- A physical input of -5V, which should produce a raw value around -16,384 in signed interpretation, would instead be misinterpreted as approximately 49,152 (since the same bit pattern is read as unsigned)
- Any subsequent scaling calculation using this incorrectly interpreted raw value would produce a wildly incorrect engineering unit result, potentially appearing as a large positive temperature, pressure, or other process value where a negative value was actually present

[Inference] This type of error is a commonly encountered troubleshooting scenario in analog signal integration; the practical resolution is to carefully verify the analog module's documented signal range and corresponding raw value convention (unipolar/unsigned versus bipolar/signed) against the actual field signal type before finalizing the data type declaration in the program, rather than assuming a default convention.

### Practical Guidance for Data Type Selection

- Verify whether a given value can ever legitimately be negative (calculated deltas, bipolar analog signals, signed communication protocol fields) and select signed data types accordingly
- For values that are inherently always non-negative by their physical nature (production counts, unipolar analog signals, most timer/counter accumulated values), unsigned data types can provide additional positive range headroom within the same bit width
- When integrating with third-party devices or communication protocols, explicitly confirm the documented signed/unsigned convention for each relevant register or data point rather than assuming a default, since protocol documentation does not always make this convention immediately obvious
- When troubleshooting an unexpectedly large or nonsensical numeric value, consider whether a signed/unsigned interpretation mismatch could be the underlying cause, particularly for values derived from analog inputs or external communication data

### Conclusion

Signed and unsigned representation define two fundamentally different interpretations of the same underlying binary bit pattern, with two's complement serving as the standard method for representing negative values in modern signed binary arithmetic. Correctly matching a variable's signed or unsigned designation to the true nature of the data it holds — particularly for analog I/O raw values and communication protocol data exchange — is essential for avoiding a class of numeric errors that can otherwise produce plausible-looking but fundamentally incorrect values throughout PLC program logic.

**Related Topics**

- Binary Number System Fundamentals
- Bit, Byte, Word, and Double Word Data Types
- Integer, Floating Point, and String Data Types
- Analog Scaling and Engineering Unit Conversion in PLC Logic
- Industrial Communication Protocols and Register Mapping
- Digital and Analog Input Modules
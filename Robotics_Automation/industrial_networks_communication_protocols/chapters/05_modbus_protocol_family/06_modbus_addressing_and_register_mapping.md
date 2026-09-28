## Modbus Addressing and Register Mapping

### Overview

Modbus addressing and register mapping is the practical discipline of translating between a device's raw Modbus register layout — as defined by its function codes and zero-based addresses (covered under Modbus function codes and data models) — and the meaningful engineering values an integrator actually needs to read or write. While the wire protocol itself is compact and well-defined, the mapping between a manufacturer's register table and a working SCADA/HMI or PLC configuration is where most real-world Modbus integration effort and error actually occurs, because register numbering conventions, data types, and scaling factors vary significantly across manufacturers despite all using the same underlying protocol.

### Two Competing Addressing Conventions

**Key Points**

A persistent and consequential inconsistency in Modbus documentation is the coexistence of two addressing conventions for the same underlying data:

- **PDU (protocol) addressing**: Zero-based, exactly as transmitted on the wire. Address 0 refers to the first coil/register in a given table. This is what the actual Modbus request frame contains, as covered under function codes and data models.
- **Legacy documentation (5-digit) addressing**: One-based, with a leading digit indicating the table (0xxxx for coils, 1xxxx for discrete inputs, 3xxxx for input registers, 4xxxx for holding registers), as introduced under the Modbus data model. Under this convention, "holding register 40001" corresponds to PDU address 0, "40002" corresponds to PDU address 1, and so on — an offset-by-one relationship in addition to the table-prefix distinction.

**Example**

A device manual stating "process value is in holding register 40010" is instructing the integrator to issue a Read Holding Registers (FC 03) request with a **PDU starting address of 9** (40010 − 40001 = 9), not the literal number 40010 and not the literal number 10. Many SCADA/HMI configuration tools further complicate this by accepting either the "40010"-style number or the "9"-style zero-based offset depending on the specific software's configuration convention — making it essential to determine which convention a given tool expects before entering any register address, rather than assuming based on how the device manual itself presents the number.

### Illustration: Legacy 5-Digit Addressing vs. PDU Addressing (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 220">
\<style\>
.box { fill: #eef2f7; stroke: #333; stroke-width: 1.5; }
.legacy { fill: #fdf3d0; stroke: #a87b00; stroke-width: 1.5; }
.pdu { fill: #e3edfb; stroke: #1a5fb4; stroke-width: 1.5; }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">Legacy 5-Digit vs PDU Addressing (svg_diagram)</text>

<text x="20" y="60" class="lbl" font-weight="bold">Device manual says:</text>

<rect x="20" y="70" width="200" height="45" class="legacy" />

<text x="30" y="97" class="lbl">Holding Register 40010</text>

<text x="20" y="150" class="lbl" font-weight="bold">Actual FC 03 request PDU contains:</text>

<rect x="20" y="160" width="200" height="45" class="pdu" />

<text x="30" y="187" class="lbl">Starting Address = 9</text>

<text x="260" y="97" class="lbl">Table prefix "4" = Holding Register</text>

<text x="260" y="115" class="lbl">Offset: 40010 - 40001 = 9</text>

<text x="260" y="187" class="lbl">Function Code 03 already implies</text>

<text x="260" y="203" class="lbl">the table; address is zero-based</text>

</svg>

### Register Grouping and Contiguous Reads

**Key Points**

Because a single Modbus read request can retrieve a contiguous block of registers in one transaction (up to the protocol's practical per-request limit, commonly around 125 registers for Read Holding/Input Registers due to the 256-byte ADU size ceiling), efficient register mapping design groups logically related values into contiguous address ranges wherever possible. This allows a master to retrieve, for example, an entire block of process variables in a single request rather than issuing a separate request per value — directly reducing the number of request/response round trips, which is often the dominant factor limiting overall polling throughput on serial Modbus segments given the fixed per-transaction inter-frame timing overhead (as covered under RTU frame timing).

**Example**

A device exposing temperature, pressure, and flow as three separate 16-bit holding registers at PDU addresses 0, 1, and 2 respectively allows a single Read Holding Registers request (starting address 0, quantity 3) to retrieve all three values, rather than three separate single-register requests — a meaningful efficiency gain when polling many such devices on a shared serial bus within a fixed scan-cycle time budget.

### Multi-Register Data Types Within a Mapping

**Key Points**

As introduced under Modbus function codes, values requiring more than 16 bits span multiple consecutive registers, and a register map must document both which registers combine to form such a value and the specific word-order convention used:

- **32-bit unsigned/signed integers**: Two consecutive registers combined into one 32-bit value.
- **IEEE 754 single-precision floats**: Two consecutive registers combined into one 32-bit floating-point value.
- **64-bit values (double-precision float, 64-bit integers)**: Four consecutive registers.
- **String/ASCII data**: Packed two characters per register, with per-manufacturer conventions on padding and null-termination.

A complete register map for a device should explicitly document, for every multi-register value: the starting address, the data type, the word order (high-word-first vs. low-word-first), and any applicable scaling factor — omitting any one of these from documentation is a common source of integration defects (as covered under function codes' discussion of word-order ambiguity).

### Scaling Factors and Engineering Unit Conversion

**Key Points**

Because raw Modbus register values are plain 16-bit integers (or occasionally floats, per the device's own convention), many devices transmit values pre-scaled by a fixed factor to preserve fractional precision within an integer register — a design choice predating widespread native floating-point register support and still common for backward compatibility.

**Example**

A temperature register documented as "value × 10, signed 16-bit integer, range −400 to 850" represents a temperature range of −40.0°C to 85.0°C; a raw register value of 235 must be divided by 10 by the receiving system to yield the actual engineering value of 23.5°C. A register map lacking this scaling-factor documentation, or a receiving system misconfigured with the wrong scaling factor (e.g., assuming ×100 instead of ×10), produces values that are silently and consistently wrong by a fixed multiplicative factor — a defect that can be difficult to notice at a glance since the erroneous value may still fall within a plausible-looking range.

### Bit-Level Mapping Within Registers

**Key Points**

Some devices pack multiple independent status flags or small numeric fields as individual bits or bit-fields within a single 16-bit holding or input register, rather than dedicating one full register per value — a density optimization that requires the register map to document a **bit-level mapping table** in addition to the register-level mapping.

**Example**

A "Status Word" input register might document bit 0 as "Running," bit 1 as "Fault," bit 2 as "Warning," and bits 4-7 as a 4-bit "Fault Code" sub-field — requiring the receiving system to apply bitwise AND/shift operations to the raw 16-bit register value to extract each individual meaning, rather than treating the register as a single scalar value.

### Coil and Discrete Input Address Mapping

**Key Points**

Coils and discrete inputs, being single-bit values, are addressed individually but are commonly transmitted in **bulk read/write requests** covering multiple consecutive bits packed into response bytes (8 bits per byte, with the last byte's unused high bits, if any, padded with zero). A register map for coils/discrete inputs should document not just the starting address of a related group but also the bit-packing order within the response payload, since a misinterpretation of bit order within a packed byte produces an entirely different — but still superficially plausible — set of digital status readings.

### Common Mapping Errors in Practice

**Example**

- **Off-by-one from legacy/PDU convention confusion**: Configuring address 40010 directly into a tool expecting zero-based PDU addressing, retrieving the wrong register entirely.
- **Wrong word order on multi-register floats**: Producing a floating-point value that is either wildly out of range (a clear symptom, easier to catch) or coincidentally plausible-looking (a much more dangerous, harder-to-detect symptom).
- **Missing or incorrect scaling factor**: Producing a value off by a fixed multiplicative factor (10x, 100x too large or too small), often not immediately obvious if the erroneous value happens to still fall within an operator's expected visual range.
- **Table confusion (reading Input Registers via FC 03 instead of FC 04, or vice versa)**: Since the two tables are addressed independently, an incorrect function code retrieves data from an entirely unrelated table rather than producing an obvious error — the request may well succeed and return a numerically valid-looking but semantically meaningless response.
- **Undocumented device firmware register-map revisions**: A firmware update that shifts, adds, or removes registers without a corresponding update to the integrator's register map documentation silently breaks previously working mappings.

### Mermaid Diagram: Register Mapping Verification Workflow

```mermaid
flowchart TD
    A[Obtain Device Register Map Documentation] --> B{5-Digit Legacy or PDU Addressing?}
    B -->|Legacy 5-digit| C[Convert to Zero-Based PDU Address per Table]
    B -->|PDU/Zero-based| D[Use Address Directly]
    C --> E[Identify Data Type and Register Span]
    D --> E
    E --> F{Multi-Register Value?}
    F -->|Yes| G[Confirm Word Order with Manufacturer Docs]
    F -->|No| H[Confirm Scaling Factor if Any]
    G --> H
    H --> I[Configure Master/SCADA Tag with Correct Address, Type, Scale]
    I --> J[Verify Against Known Reference Value]
    J --> K{Value Matches Expected Reading?}
    K -->|No| A
    K -->|Yes| L[Mapping Confirmed Correct]
```

**Related Topics**

- Modbus Function Codes and Data Models
- Modbus RTU Frame Structure and Timing
- Modbus TCP/IP Encapsulation
- Multi-Register Data Type Encoding (Floats, 32-bit Integers)
- SCADA/HMI Tag Configuration Practices
- Modbus Master Polling Strategies and Performance Optimization
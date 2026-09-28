## Modbus Function Codes and Data Models


### Overview

The Modbus data model and its associated function codes define what a Modbus request can actually ask a device to do — reading a sensor value, toggling an output, or writing a configuration register — independent of whether the underlying transport is RTU, ASCII, or TCP (as covered under Modbus's transport-independent PDU architecture). This layer is where Modbus's origin as a direct mapping onto a PLC's internal discrete and register memory becomes most visible: rather than an abstract, self-describing data model, Modbus organizes all addressable data into four fixed-purpose tables, each accessed through a small, standardized set of function codes.

### The Four Data Tables

**Key Points**

| Table | Data Size | Access | Typical Use |
| --- | --- | --- | --- |
| Coils | 1 bit | Read/Write | Digital outputs (e.g., relay, actuator) |
| Discrete Inputs | 1 bit | Read-only | Digital inputs (e.g., limit switch, sensor status) |
| Input Registers | 16 bits | Read-only | Analog inputs (e.g., temperature, pressure reading) |
| Holding Registers | 16 bits | Read/Write | Configuration values, setpoints, computed values |

Each table maintains its **own independent address space** starting conceptually at address 0 — meaning "Coil 40001" and "Holding Register 40001" are entirely distinct memory locations despite sharing the same numeric offset, since they live in different tables. This point is a frequent source of practical confusion, addressed further below under addressing conventions.

### Illustration: Modbus Four-Table Data Model (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
\<style\>
.coil { fill: #e3edfb; stroke: #1a5fb4; stroke-width: 1.5; }
.discrete { fill: #eef2f7; stroke: #333; stroke-width: 1.5; }
.input { fill: #fdf3d0; stroke: #a87b00; stroke-width: 1.5; }
.holding { fill: #fbe3e3; stroke: #c01c28; stroke-width: 1.5; }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">Modbus Four Independent Data Tables (svg_diagram)</text>
<rect x="30" y="50" width="150" height="80" class="coil" />
<text x="45" y="80" class="lbl">Coils</text>
<text x="45" y="100" class="lbl">1-bit, R/W</text>
<text x="45" y="118" class="lbl">FC 01, 05, 15</text>
<rect x="200" y="50" width="150" height="80" class="discrete" />
<text x="215" y="80" class="lbl">Discrete Inputs</text>
<text x="215" y="100" class="lbl">1-bit, Read-only</text>
<text x="215" y="118" class="lbl">FC 02</text>
<rect x="370" y="50" width="150" height="80" class="input" />
<text x="385" y="80" class="lbl">Input Registers</text>
<text x="385" y="100" class="lbl">16-bit, Read-only</text>
<text x="385" y="118" class="lbl">FC 04</text>
<rect x="540" y="50" width="150" height="80" class="holding" />
<text x="550" y="80" class="lbl">Holding Registers</text>
<text x="550" y="100" class="lbl">16-bit, R/W</text>
<text x="550" y="118" class="lbl">FC 03, 06, 16</text>

<text x="30" y="170" class="lbl">Each table has its own address space starting at 0</text>

<text x="30" y="190" class="lbl">"Register 40001" and "Coil 00001" are unrelated memory locations</text>

</svg>

### Core Function Codes

**Key Points**

| Function Code (decimal) | Name | Table Accessed | Operation |
| --- | --- | --- | --- |
| 01 | Read Coils | Coils | Read one or more bits |
| 02 | Read Discrete Inputs | Discrete Inputs | Read one or more bits |
| 03 | Read Holding Registers | Holding Registers | Read one or more 16-bit words |
| 04 | Read Input Registers | Input Registers | Read one or more 16-bit words |
| 05 | Write Single Coil | Coils | Write one bit |
| 06 | Write Single Register | Holding Registers | Write one 16-bit word |
| 15 (0x0F) | Write Multiple Coils | Coils | Write multiple bits in one request |
| 16 (0x10) | Write Multiple Registers | Holding Registers | Write multiple 16-bit words in one request |

These eight function codes cover the overwhelming majority of real-world Modbus traffic; the specification also defines additional function codes for diagnostics, file record access, and other less commonly implemented operations.

### Request/Response Payload Structure

**Example**

A **Read Holding Registers (FC 03)** request carries: starting register address (2 bytes) and quantity of registers to read (2 bytes). The corresponding response carries: byte count (1 byte, equal to 2 × quantity) followed by the register values themselves (2 bytes each, big-endian/high-byte-first — notably the opposite byte order convention from the CRC-16 trailer covered under RTU framing).

For a request reading 2 holding registers starting at address 0 (PDU only, byte values in hex):



```
Request PDU:  03 00 00 00 02
|  |     |
|  |     +-- Quantity = 2 registers
|  +-- Starting Address = 0
              +-- Function Code = 03

Response PDU: 03 04 00 64 00 C8
|  |  |     |
|  |  |     +-- Register 1 value = 0x00C8 (200 decimal)
|  |  +-- Register 0 value = 0x0064 (100 decimal)
|  +-- Byte Count = 4 (2 registers x 2 bytes)
              +-- Function Code = 03 (echoed)
```

A **Write Single Coil (FC 05)** request uses a distinctive encoding convention: the "value" field is not a simple 0/1 bit but rather the full 16-bit values 0xFF00 (ON) or 0x0000 (OFF), a historical quirk of the protocol's original design that remains unchanged in current implementations for backward compatibility.

### Data Addressing Conventions and the "40001" Legacy Notation

**Key Points**

Modbus documentation and older device manuals frequently reference registers using a legacy 5-digit numbering convention that encodes both the table and a 1-based offset within a single number:

- **0xxxx**: Coils (e.g., "00001" = Coil address 0)
- **1xxxx**: Discrete Inputs (e.g., "10001" = Discrete Input address 0)
- **3xxxx**: Input Registers (e.g., "30001" = Input Register address 0)
- **4xxxx**: Holding Registers (e.g., "40001" = Holding Register address 0)

This convention is a documentation/labeling convenience predating the modern PDU's explicit function-code-plus-zero-based-address encoding; the actual wire-level protocol never transmits this 5-digit number directly — it transmits only the raw zero-based address alongside the function code (which already implies the table). A frequent practical error arises when a device's documentation uses this legacy notation ("register 40010") while a SCADA/HMI configuration tool expects the raw zero-based offset (9, since 40010 - 40001 = 9) — an off-by-one and off-by-table-prefix source of misconfiguration that remains common in field integration work. [Inference: this legacy convention is widespread but not formally standardized in the current Modbus specification itself; different manufacturers and software tools handle the offset/base translation with varying conventions, so the exact register number to configure should always be verified against the specific device's documentation.]

### Multi-Register Data Types: Byte Order and Word Order

**Key Points**

Because a single Modbus register holds only 16 bits, values requiring more precision (32-bit integers, IEEE 754 floating point) are transmitted as two or more consecutive registers, introducing an additional ambiguity beyond the byte-order-within-a-register question: the **order in which the constituent registers themselves are transmitted**.

- **Big-endian byte order within each register**: The Modbus specification itself fixes this — the high byte of each 16-bit register is always transmitted first.
- **Word order across multiple registers (not fixed by the specification)**: A 32-bit floating-point value split across two registers may be transmitted as "high word first" (often termed big-endian word order) or "low word first" (little-endian word order, sometimes called "word-swapped"), and this choice is left to each device manufacturer's implementation rather than mandated by the core Modbus specification.

**Example**

A 32-bit IEEE 754 float value 123.45 has the raw hex representation 0x42F6E666. Depending on the device's word-order convention, this could be transmitted as registers [0x42F6, 0xE666] (high word first) or [0xE666, 0x42F6] (low word first) — a receiving system that assumes the wrong convention will compute a wildly incorrect floating-point value despite every individual byte being transmitted and received correctly. This is one of the most common integration defects encountered when interfacing Modbus devices from different manufacturers, making consultation of each device's specific register-mapping documentation essential rather than optional.

### Exception Codes

**Key Points**

When a slave returns an exception response (function code + 0x80, as covered under Modbus architecture), the following exception code byte identifies the specific failure:

| Code | Name | Meaning |
| --- | --- | --- |
| 01 | Illegal Function | The requested function code is not supported by this device |
| 02 | Illegal Data Address | The requested register/coil address does not exist on this device |
| 03 | Illegal Data Value | The requested value is outside the range this device accepts |
| 04 | Slave Device Failure | An unrecoverable error occurred while the slave attempted to process the request |
| 06 | Slave Device Busy | The slave is currently processing a long-duration command and cannot accept a new request |

### Mermaid Diagram: Function Code Request Routing

```mermaid
flowchart TD
    A[Master Sends Request with Function Code] --> B{Function Code Recognized?}
    B -->|No| C[Exception 01: Illegal Function]
    B -->|Yes| D{Address Valid for This Table?}
    D -->|No| E[Exception 02: Illegal Data Address]
    D -->|Yes| F{Value Within Accepted Range?}
    F -->|No| G[Exception 03: Illegal Data Value]
    F -->|Yes| H{Slave Can Process Now?}
    H -->|No, Busy| I[Exception 06: Slave Device Busy]
    H -->|No, Internal Fault| J[Exception 04: Slave Device Failure]
    H -->|Yes| K[Process Request, Return Normal Response]
```

**Next Steps**

- Modbus RTU Frame Structure and Timing
- Modbus Protocol History and Architecture
- Multi-Register Data Type Encoding (Floats, 32-bit Integers)
- Modbus TCP and the MBAP Header
- Modbus Master Polling Strategies and Performance Optimization
- SCADA/HMI Register Mapping and Configuration Practices
## Modbus Addressing and Register Mapping Conventions


### Introduction

Modbus addressing is the set of rules that determine how a client identifies a **device** (which server), a **data table** (coils, discrete inputs, input registers, holding registers), and an **element** within that table (which bit or register). Three distinct addressing layers exist, and confusion between them is the most common cause of failed Modbus integrations:

1. **Device addressing:** the server address on a serial line (1–247) or the IP address plus Unit Identifier on Modbus TCP.
2. **Protocol (PDU) addressing:** the zero-based 16-bit address carried inside the request, `0x0000`–`0xFFFF`.
3. **Documentation (reference) addressing:** the human-readable numbers used in vendor manuals, such as `40001` or `400001`, which follow legacy Modicon conventions and are never transmitted on the wire.

A fourth concern, **register mapping**, describes how a vendor lays out meaningful data (measurements, setpoints, status words, 32-bit values, strings) across those tables. The protocol defines only the table types and element sizes; everything else is convention documented in the device's register map.

**Key Points**

- Each of the four primary tables has its own independent address space of 65,536 elements, addressed from `0x0000` in the PDU.
- The function code selects the table; the address field does not contain a table selector.
- Legacy reference numbers (`0xxxx`, `1xxxx`, `3xxxx`, `4xxxx`) are one-based and include a table prefix digit; the PDU address is zero-based and has no prefix.
- Manuals variously list PDU addresses, five-digit references, six-digit references, or hexadecimal addresses. The convention must be identified before any address is used.
- Multi-register values (32-bit, 64-bit, float, string) have no standardized byte or word order beyond big-endian bytes within a single register.
- A well-formed register map documents address, table, data type, scaling, units, access, valid range, and word order for every entry.

### Device Addressing

#### Serial Line (RTU and ASCII)

| Address | Meaning |
| --- | --- |
| 0 | Broadcast; all servers act, none respond |
| 1–247 | Valid unicast server addresses |
| 248–255 | Reserved |

Each server on a multidrop segment requires a unique address. Duplicate addresses cause simultaneous replies and corrupted frames.

#### Modbus TCP

A device is reached by IP address and TCP port (502 by default). The 1-byte **Unit Identifier** in the MBAP header adds a second level of addressing.

| Scenario | Typical Unit ID |
| --- | --- |
| Native Modbus TCP server, no serial bridge | `0xFF` (recommended by the specification) or `0x00`; many devices ignore it |
| TCP-to-serial gateway | Serial server address of the target (1–247) |
| One IP address hosting several logical devices | Selects the logical device |

Unit ID handling is vendor dependent: some devices ignore it, some require a specific value, and some reject unexpected values. The device manual is authoritative.

### The Four Primary Tables

| Table | Element | Access | Read FC | Write FC | Legacy Prefix |
| --- | --- | --- | --- | --- | --- |
| Coils | 1 bit | Read/Write | 01 | 05, 15 | 0xxxx |
| Discrete Inputs | 1 bit | Read-only | 02 | none | 1xxxx |
| Input Registers | 16 bits | Read-only | 04 | none | 3xxxx |
| Holding Registers | 16 bits | Read/Write | 03 | 06, 16, 22, 23 | 4xxxx |

```mermaid
flowchart LR
    REQ["Request: Function Code + PDU Address + Quantity"]
    REQ --> FCSEL{"Function code selects table"}
    FCSEL -- "01, 05, 15" --> COIL["Coils (bit, R/W)"]
    FCSEL -- "02" --> DI["Discrete Inputs (bit, R)"]
    FCSEL -- "04" --> IR["Input Registers (16-bit, R)"]
    FCSEL -- "03, 06, 16, 22, 23" --> HR["Holding Registers (16-bit, R/W)"]
    COIL --> ELEM["Element at PDU address N"]
    DI --> ELEM
    IR --> ELEM
    HR --> ELEM
```

The address spaces are logically separate: coil `0`, discrete input `0`, input register `0`, and holding register `0` are four different objects. Whether a device backs some of them with the same memory is an implementation choice.

### PDU (Protocol) Addressing

Every read or write request carries a 2-byte starting address, transmitted big-endian, plus a quantity.

$$\text{Address range} = [\,\text{start},\ \text{start} + \text{quantity} - 1\,], \qquad 0 \le \text{start},\ \text{start} + \text{quantity} - 1 \le 65535$$

The PDU address is **zero-based**: the first element of a table is at address `0x0000`.

**Example**

Reading three holding registers starting at PDU address 107:

```plaintext
Request PDU: 03 00 6B 00 03
|  |___|  |___|
|    |      +-- quantity = 3
|    +-- start address = 0x006B = 107
             +-- FC 03 (holding registers)
```

The request returns the registers at PDU addresses 107, 108, and 109.

### Reference (Documentation) Numbering

Legacy Modicon PLCs identified data by **reference numbers**. The leading digit indicates the table and the remaining digits count from 1.

#### Five-Digit Convention

| Table | Reference Range | PDU Address Range |
| --- | --- | --- |
| Coils | 00001–09999 | 0–9998 |
| Discrete Inputs | 10001–19999 | 0–9998 |
| Input Registers | 30001–39999 | 0–9998 |
| Holding Registers | 40001–49999 | 0–9998 |

#### Six-Digit Convention

Devices with more than 9,999 elements per table extend the reference to six digits.

| Table | Reference Range | PDU Address Range |
| --- | --- | --- |
| Coils | 000001–065536 | 0–65535 |
| Discrete Inputs | 100001–165536 | 0–65535 |
| Input Registers | 300001–365536 | 0–65535 |
| Holding Registers | 400001–465536 | 0–65535 |

#### Conversion Formulas

$$\text{PDU address} = \text{Reference} - \text{Table base}$$

| Table | Five-digit base | Six-digit base |
| --- | --- | --- |
| Coils | 1 | 1 |
| Discrete Inputs | 10001 | 100001 |
| Input Registers | 30001 | 300001 |
| Holding Registers | 40001 | 400001 |

The reverse conversion is $\text{Reference} = \text{PDU address} + \text{Table base}$.

**Example: Conversions**

| Documented | Convention | Table | PDU Address (Dec) | PDU Address (Hex) |
| --- | --- | --- | --- | --- |
| 40108 | 5-digit reference | Holding | 107 | 0x006B |
| 400108 | 6-digit reference | Holding | 107 | 0x006B |
| 30001 | 5-digit reference | Input | 0 | 0x0000 |
| 00020 | 5-digit reference | Coil | 19 | 0x0013 |
| 10197 | 5-digit reference | Discrete Input | 196 | 0x00C4 |

The prefix digit is never transmitted. Holding register 40108 and input register 30108 both go on the wire as address `0x006B`; only the function code (03 vs. 04) differs.

### Addressing Convention Ambiguity

Documentation from different vendors follows different conventions, and the same manual number may mean different PDU addresses.

| Manual Lists | Interpretation | PDU Address for "Register 100" |
| --- | --- | --- |
| Protocol (PDU) address | Zero-based, sent as-is | 100 |
| "Register 100", one-based | Offset by one | 99 |
| Reference `40100` | Five-digit reference | 99 |
| Reference `400100` | Six-digit reference | 99 |
| Hex `0x0064` | PDU address in hex | 100 |

#### Off-by-One Problem

The most frequent failure is a shift of exactly one register. Symptoms and a resolving procedure:

| Symptom | Likely Cause |
| --- | --- |
| Values look like the neighboring register's value | Off-by-one (one-based vs. zero-based confusion) |
| Exception 02 on the first or last register of the map | The shifted range crosses the map boundary |
| Values change when a different parameter is altered | Reading the wrong adjacent register |

**Calibration Procedure**

1. Identify a register with a known, stable or easily changed value (for example a device address, baud rate, or firmware version).
2. Read it at the documented number, then at the number minus 1 and plus 1.
3. Choose the base that returns the known value, and apply it to every address consistently.
4. Verify with a second known register to rule out a coincidence.

Many client tools expose a configurable **address base** (0 or 1) or a **use-reference-numbering** option; the same physical request appears different in each tool's UI even though the wire format is identical.

### Multi-Register Data Types

A register holds 16 bits. Larger and richer types are conventions layered on top.

#### Byte Order Within a Register

The specification fixes this: the high byte is transmitted first (big-endian). A register value `0x022B` appears on the wire as `02 2B`.

#### Word Order Across Registers

For 32-bit and 64-bit values, the order of registers is **not** standardized. With bytes labeled A (most significant) through D (least significant), four arrangements are common for a 32-bit value.

| Name | Register N | Register N+1 | Alternative Names |
| --- | --- | --- | --- |
| ABCD | AB | CD | Big-endian, high word first |
| CDAB | CD | AB | Word-swapped, low word first |
| BADC | BA | DC | Byte-swapped |
| DCBA | DC | BA | Little-endian |

**Example: 25.0 as an IEEE 754 Float (`0x41C80000`)**

| Order | Register N | Register N+1 |
| --- | --- | --- |
| ABCD | 0x41C8 | 0x0000 |
| CDAB | 0x0000 | 0x41C8 |
| BADC | 0xC841 | 0x0000 |
| DCBA | 0x0000 | 0xC841 |

A wrong assumption produces values that are plausible-looking but wrong or wildly out of range (for example, reading `0x0000 0x41C8` as ABCD gives approximately $9.2 \times 10^{-41}$).

```python
import struct

def decode_float(r0: int, r1: int, order: str = "ABCD") -> float:
    a, b = r0 >> 8, r0 & 0xFF
    c, d = r1 >> 8, r1 & 0xFF
    layouts = {
        "ABCD": (a, b, c, d),
        "CDAB": (c, d, a, b),
        "BADC": (b, a, d, c),
        "DCBA": (d, c, b, a),
    }
    # each layout gives the bytes of the register pair as they should be
    # rearranged into big-endian (A B C D) order
    rearr = {
        "ABCD": (0, 1, 2, 3),
        "CDAB": (2, 3, 0, 1),
        "BADC": (1, 0, 3, 2),
        "DCBA": (3, 2, 1, 0),
    }[order]
    raw = bytes([a, b, c, d])
    ordered = bytes(raw[i] for i in rearr)
    return struct.unpack(">f", ordered)[0]

for order, regs in [("ABCD", (0x41C8, 0x0000)),
                    ("CDAB", (0x0000, 0x41C8)),
                    ("BADC", (0xC841, 0x0000)),
                    ("DCBA", (0x0000, 0xC841))]:
    print(order, decode_float(*regs, order=order))
```

**Output**

```plaintext
ABCD 25.0
CDAB 25.0
BADC 25.0
DCBA 25.0
```

#### Common Data Types

| Type | Registers | Notes |
| --- | --- | --- |
| Boolean | Bit in a register, or a coil | Bit numbering (LSB = bit 0 vs. bit 1) must be documented |
| UINT16 | 1 | 0–65535 |
| INT16 | 1 | Two's complement, −32768 to 32767 |
| UINT32 / INT32 | 2 | Word order device specific |
| FLOAT32 (IEEE 754) | 2 | Word order device specific |
| FLOAT64 (IEEE 754) | 4 | Word order device specific |
| UINT64 / INT64 | 4 | Word order device specific |
| STRING | ceil(chars/2) | Two ASCII characters per register, typically high byte first; padding with `0x00` or space |
| BCD | 1 or more | Four decimal digits per register |
| Scaled integer | 1 or 2 | Engineering value = raw × scale factor |
| Bit field / status word | 1 | Each bit a flag |
| Enumeration | 1 | Integer code mapped to a state name |
| Timestamp | 2–4 | Format (epoch seconds, packed date/time fields) vendor specific |

#### Scaling

Most devices store fixed-point integers to avoid floats.

$$V_{eng} = V_{raw} \cdot k + b$$

where $k$ is the scale factor (for example 0.1 or 0.01) and $b$ is an optional offset.

**Example**

A temperature register with scale 0.1 °C and INT16 type reads `0xFF9C`:

$$V_{raw} = 0xFF9C - 65536 = -100 \quad\Rightarrow\quad T = -100 \times 0.1 = -10.0\ ^\circ\text{C}$$

### Alignment and Grouping of Multi-Register Values

Good register maps place multi-register values on consistent boundaries.

- Place 32-bit values on even PDU addresses and 64-bit values on addresses divisible by four, so that clients can group and decode them mechanically.
- Read a multi-register value in a **single request** rather than in separate requests. Values updated by the device between two requests can be read torn (half old, half new). Whether a single request returns an atomic snapshot depends on the device implementation.
- Never split a request in the middle of a multi-register value when writing. A write of the high word alone, followed later by the low word, can briefly present an invalid combined value to the device logic.
- FC 16 (Write Multiple Registers) is generally preferred over two FC 06 writes for 32-bit setpoints.

### Register Map Structure and Documentation

A register map is the interface contract between device vendor and integrator. A complete entry includes the following fields.

| Field | Description | Example |
| --- | --- | --- |
| Address | Documented number and its convention | 40101 (5-digit reference) or PDU 100 |
| Table / FC | Table and function codes permitted | Holding, FC 03/06/16 |
| Name | Signal name | Flow Setpoint |
| Data type | Type and length | FLOAT32 |
| Word order | For multi-register types | CDAB |
| Scaling / units | Factor and engineering unit | ×0.1, m³/h |
| Access | R, W, or R/W | R/W |
| Range | Valid minimum and maximum | 0.0–500.0 |
| Default | Factory value | 100.0 |
| Persistence | Volatile or stored in flash | Volatile |
| Description | Behavior, side effects, dependencies | Setpoint applies on next cycle |

**Example: Motor Drive Register Map**

The map below is fictional and uses PDU (zero-based) addresses.

| Table | PDU Addr | Name | Type | Scale / Unit | Access |
| --- | --- | --- | --- | --- | --- |
| Coil | 0 | Run command | BOOL |  | R/W |
| Coil | 1 | Fault reset | BOOL (self-clearing) |  | R/W |
| Discrete Input | 0 | Running | BOOL |  | R |
| Discrete Input | 1 | Fault active | BOOL |  | R |
| Input Register | 0 | Output current | UINT16 | 0.01 A | R |
| Input Register | 1–2 | Energy counter | UINT32 (CDAB) | 0.1 kWh | R |
| Holding Register | 0 | Speed setpoint | UINT16 | 0.1 Hz | R/W |
| Holding Register | 1 | Acceleration time | UINT16 | 0.1 s | R/W |
| Holding Register | 2 | Control word | Bit field |  | R/W |
| Holding Register | 10–17 | Device name | STRING (16 chars) |  | R |

### Overlapping and Mirrored Tables

Implementations differ in how they map the four tables onto memory.

| Pattern | Description | Consequence |
| --- | --- | --- |
| Separate spaces | Each table has independent storage | Standard model |
| Holding/Input overlay | Input register N and holding register N reference the same memory | FC 03 and FC 04 return identical values |
| Coil/Holding bit mapping | Coil N is bit (N mod 16) of holding register (N div 16) | Writing a coil changes register bits and vice versa |
| Read-only mirror | Holding register mirrors an input register | Writes rejected or ignored |
| Measurements in holding registers | Vendor puts analog data in FC 03 space | FC 04 may return exception 01 or 02 |

**Bit Mapping Formula**

When a device maps coils onto register bits:

$$\text{register} = \left\lfloor \frac{\text{coil}}{16} \right\rfloor, \qquad \text{bit} = \text{coil} \bmod 16$$

Bit ordering (whether coil 0 is the LSB or MSB of the register) varies by vendor and should be confirmed.

### Address Gaps and Boundaries

- A request whose range includes an undefined address may return exception 02 for the entire request, or zeros for the undefined entries, depending on the device.
- Clients should group registers into contiguous blocks that avoid gaps, or read the gaps deliberately when the device tolerates it and the saved requests outweigh the extra bytes.
- The maximum end address is `0xFFFF`; a request whose end exceeds it is illegal.

**Grouping Strategy**

Given a set of required addresses, read a merged block when the gap between neighbors is below a threshold $g$:

$$\text{merge if } (a_{i+1} - a_i - 1) \le g$$

The best $g$ balances the fixed cost of a request (turnaround, headers) against the cost of reading unnecessary registers. On slow serial links per-request overhead is a significant fraction of the total time, so larger $g$ values are often worthwhile; on fast TCP links smaller values are typical.

```python
def plan_blocks(addresses, max_gap=4, max_len=125):
    """Group sorted register addresses into (start, count) read blocks."""
    addrs = sorted(set(addresses))
    blocks, start, end = [], addrs[0], addrs[0]
    for a in addrs[1:]:
        if a - end - 1 <= max_gap and (a - start + 1) <= max_len:
            end = a
        else:
            blocks.append((start, end - start + 1))
            start = end = a
    blocks.append((start, end - start + 1))
    return blocks

print(plan_blocks([0, 1, 2, 5, 6, 40, 41, 42, 200]))
```

**Output**

```plaintext
[(0, 7), (40, 3), (200, 1)]
```

### Quantity Limits Affecting Mapping Design

| Function | Max Quantity | Mapping Implication |
| --- | --- | --- |
| FC 01, 02 | 2000 bits | Group status flags in contiguous coil ranges |
| FC 03, 04 | 125 registers | Keep frequently polled data within 125 registers |
| FC 15 | 1968 bits | Bulk output writes |
| FC 16 | 123 registers | Bulk parameter writes |
| FC 23 | 125 read / 121 write | Combined command and feedback |

Placing all frequently polled values in a single contiguous block of up to 125 registers minimizes scan time. Slowly changing configuration should be separated so it can be polled rarely.

### Design Patterns for Register Maps

1. **Fast and slow blocks:** dynamic process data in one contiguous region, configuration in another.
2. **Command/status pairing:** a writable command register with a companion read-only status register that reflects what the device actually applied.
3. **Self-clearing command bits:** a pulse-type command coil or bit that resets automatically, documented as such.
4. **Atomic snapshot registers:** a "latch" command that copies live values into a stable block so clients read a consistent set.
5. **Version and identity block:** device type, firmware version, and map version at a fixed, well-known address so clients can adapt to map changes.
6. **Reserved space:** unused addresses left between groups for future expansion without renumbering.
7. **Handshake registers:** a sequence counter or acknowledgement register for multi-step operations.
8. **Uniform types:** one scaling and word-order convention across the whole map.

### Client-Side Address Configuration

Client software typically represents addresses in a device profile.

```yaml
device:
  name: "PUMP-01"
  host: "192.168.1.20"
  port: 502
  unit_id: 1
  address_base: 0          # 0 = PDU addresses, 1 = manual is one-based
  word_order: "CDAB"
points:
  - {name: flow,      table: holding, address: 100, type: float32, scale: 1.0}
  - {name: setpoint,  table: holding, address: 102, type: uint16,  scale: 0.1}
  - {name: running,   table: discrete, address: 0,  type: bool}
```

Keeping the address base, word order, and Unit ID as explicit profile parameters prevents these assumptions from being scattered through code.

**Example: Translating Reference Numbers in Code**

```python
BASES_5 = {"coil": 1, "discrete": 10001, "input": 30001, "holding": 40001}
BASES_6 = {"coil": 1, "discrete": 100001, "input": 300001, "holding": 400001}

def from_reference(ref: int):
    """Return (table, pdu_address) for a 5- or 6-digit reference number."""
    bases = BASES_6 if ref >= 100000 else BASES_5
    for table, base in sorted(bases.items(), key=lambda kv: -kv[1]):
        if ref >= base:
            return table, ref - base
    raise ValueError("invalid reference")

for r in (40108, 30001, 10197, 20, 400108):
    print(r, from_reference(r))
```

**Output**

```plaintext
40108 ('holding', 107)
30001 ('input', 0)
10197 ('discrete', 196)
20 ('coil', 19)
400108 ('holding', 107)
```

The five-digit and six-digit ranges do not overlap in this helper because six-digit references begin at 100000 or above, but a five-digit coil reference that happens to exceed the discrete base (for example a coil at reference 12000 in a device with a large coil table) is ambiguous. Ambiguities of this kind are resolved from the device manual, not from the number itself.

### Special Addressing Topics

#### Gateways and Address Translation

A Modbus TCP-to-RTU gateway translates the Unit ID to a serial address. Some gateways also **remap data addresses**, presenting registers from several serial devices as one contiguous virtual map.

| Gateway Mode | Behavior |
| --- | --- |
| Transparent | Unit ID maps to serial address; PDU passes unchanged |
| Address-mapped (virtual device) | Gateway polls devices itself and serves cached values at remapped addresses |
| Multi-unit aggregation | Several serial devices exposed under one Unit ID with offset address ranges |

In mapped modes, the register layout the client sees is defined by the gateway configuration, not by the end device's manual.

#### Extended Addressing (Beyond 65,536)

The 16-bit address limits each table to 65,536 elements. Devices needing more use:

- **Paging registers:** a holding register selects a page or bank, and a fixed window of addresses then accesses the chosen page.
- **File Records (FC 20/21):** address by file number (1–65535) and record number (0–9999), each record being a register.
- **Vendor-specific functions** in the user-defined function code ranges.

#### Modicon Compatibility Notes

Some PLC programming environments map Modbus addresses onto PLC memory areas (for example `%MW` words, `%M` bits, or `%I`/`%Q` I/O) with a fixed offset or a configurable base. In such systems the "Modbus address" the client uses is a function of the PLC project configuration, and it can change when a project is recompiled with a different memory layout. [Inference] Some vendors' engineering software displays addresses in a base different from the wire address, so the tool documentation should be checked when in doubt.

### Common Mistakes

| Mistake | Effect | Remedy |
| --- | --- | --- |
| Sending the prefix digit (`40001`) as the wire address | Exception 02 or wrong data | Subtract the table base |
| Assuming zero-based when the manual is one-based | Off-by-one values | Calibrate against a known register |
| Using FC 03 for input registers or FC 04 for holding registers | Exception 01/02 or unexpected data | Match the function to the documented table |
| Ignoring word order for 32-bit values | Nonsense floats or integers | Test all four orders against a known value |
| Reading across an undefined gap | Exception 02 for the whole block | Split or bisect the request |
| Assuming register overlay between FC 03 and FC 04 | Missing data on one function | Consult the map |
| Treating a signed value as unsigned | Large positive numbers instead of negatives | Apply two's complement for INT16/INT32 |
| Wrong Unit ID behind a gateway | Timeout or exception 0B | Match the serial address |
| Assuming coil bit 0 is the MSB | Bits reversed within bytes | Coil packing is LSB first in FC 01/02/15; register-bit mappings are vendor specific |
| Writing a multi-register value with separate requests | Torn or transient invalid values | Use FC 16 in one request |

### Troubleshooting Workflow

```mermaid
flowchart TD
    A["No or wrong data"] --> B{"Exception or timeout?"}
    B -- "Timeout" --> C["Check device address / Unit ID, serial settings, wiring, IP and port"]
    B -- "Exception 01" --> D["Wrong function for this table, try FC 03 vs FC 04"]
    B -- "Exception 02" --> E["Check address base, table, and range; bisect the block"]
    B -- "Exception 03" --> F["Check quantity limits and value encoding"]
    B -- "Data returned but wrong" --> G{"Values shifted by one?"}
    G -- "Yes" --> H["Change address base (0 or 1)"]
    G -- "No" --> I{"32-bit or float values wrong?"}
    I -- "Yes" --> J["Try ABCD, CDAB, BADC, DCBA"]
    I -- "No" --> K["Check scaling, signedness, and units against the register map"]
```

A protocol analyzer or Wireshark (`modbus` display filter) shows the actual PDU address and function code, which removes any doubt about what the client tool sent regardless of its address-base setting.

### Best Practices

1. Record the addressing convention (PDU zero-based, one-based, five- or six-digit reference) at the top of every register map.
2. Prefer publishing **PDU addresses in decimal and hexadecimal** alongside any reference numbers.
3. State the word order, byte order, signedness, scale, and unit for every multi-register or scaled value.
4. Group related data contiguously and align 32/64-bit values to natural boundaries.
5. Keep polled data within a single 125-register block when possible.
6. Include a device identification and map-version block at a fixed address.
7. Provide at least one known test register that returns a fixed value for address-base calibration.
8. Document behavior for undefined addresses, write-protected registers, and out-of-range values.
9. Keep client configuration for address base, word order, and Unit ID in explicit profile settings, not hard-coded logic.
10. Validate a new integration by reading a few known values before enabling control writes.

**Conclusion**

Modbus addressing is deceptively simple on the wire, where a function code selects one of four tables and a zero-based 16-bit PDU address selects an element, but complicated in documentation, where legacy reference numbers, one-based counting, and vendor-specific conventions all coexist. Reliable integration depends on identifying which convention a manual uses, converting consistently to PDU addresses, and confirming assumptions against a known register. Because the protocol defines only bits and 16-bit words, meaningful data types, scaling, and word order live entirely in the vendor's register map, which should be treated as the interface contract. Device behavior for overlapping tables, address gaps, gateway remapping, and write protection varies by vendor, so the device documentation and a short calibration test against known values should always guide the final configuration.

**Related Topics**

- Modbus Data Model (Coils, Discrete Inputs, Input Registers, Holding Registers)
- Modbus Function Codes
- Modbus Exception Responses
- Byte Order and Word Order in Multi-Register Values
- Modbus TCP Frame Structure and MBAP Header
- Modbus Gateways and Address Translation
- Register Map Documentation and Device Profiles
- Modbus Polling Strategies and Block Optimization
- IEEE 754 Floating-Point Encoding
- Mapping Modbus Data to OPC UA and MQTT
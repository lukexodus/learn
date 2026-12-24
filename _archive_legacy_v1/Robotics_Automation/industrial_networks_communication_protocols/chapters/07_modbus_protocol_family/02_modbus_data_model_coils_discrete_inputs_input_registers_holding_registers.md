## Modbus Data Model (Coils, Discrete Inputs, Input Registers, Holding Registers)

### Introduction

The Modbus data model is the abstraction that defines how a Modbus server (historically "slave") exposes its data to a Modbus client (historically "master"). The Modbus Application Protocol Specification (V1.1b3) defines exactly four **primary tables**, each distinguished by the size of its elements (1 bit or 16 bits) and by whether a client may only read them or may also write them. The protocol prescribes only type, size, and access; the *meaning* of each element (temperature, valve command, setpoint) is defined entirely by the device manufacturer in a **register map**.

**Key Points**

- Four primary tables: Coils, Discrete Inputs, Input Registers, Holding Registers.
- Two element sizes: single bit (coils, discrete inputs) and 16-bit word (input registers, holding registers).
- Two access modes: read-only (discrete inputs, input registers) and read/write (coils, holding registers).
- Each table has its own independent address space starting at PDU address 0; address 0 in one table is unrelated to address 0 in another.
- The specification defines no data types beyond bit and 16-bit register; floats, 32-bit integers, strings, and scaling are conventions layered on top by vendors.
- The table model is a logical view; a device may map tables onto the same physical memory or onto separate memory, depending on implementation.

### The Four Primary Tables

| Primary Table | Element Type | Access (Client) | Element Size | Typical Physical Meaning | Read Function Codes | Write Function Codes |
| --- | --- | --- | --- | --- | --- | --- |
| Discrete Inputs | Single bit | Read-only | 1 bit | Field digital inputs (limit switches, status contacts) | 02 | None |
| Coils | Single bit | Read/Write | 1 bit | Digital outputs (relays, solenoids), internal flags | 01 | 05, 15 |
| Input Registers | 16-bit word | Read-only | 16 bits | Analog inputs, measurements, counters | 04 | None |
| Holding Registers | 16-bit word | Read/Write | 16 bits | Setpoints, configuration, process values, status words | 03 | 06, 16, 22, 23 |

```mermaid
flowchart TD
    DM["Modbus Data Model"]
    DM --> BIT["Single-Bit Objects"]
    DM --> WORD["16-Bit Word Objects"]
    BIT --> DI["Discrete Inputs (Read-Only)"]
    BIT --> CO["Coils (Read/Write)"]
    WORD --> IR["Input Registers (Read-Only)"]
    WORD --> HR["Holding Registers (Read/Write)"]
    DI --> FC02["FC 02"]
    CO --> FC01["FC 01, 05, 15"]
    IR --> FC04["FC 04"]
    HR --> FC03["FC 03, 06, 16, 22, 23"]
```

### Coils

Coils are single-bit, read/write objects. The name derives from relay coils in ladder logic: energizing a coil turns an output on.

**Characteristics**

- Value is 0 (OFF) or 1 (ON).
- Writable by the client; readable by the client.
- Commonly bound to physical discrete outputs, but may also represent internal control bits (mode flags, reset commands, enable bits).
- Reading a coil returns the *current state* of the output or flag, which may differ from what was last written if the device logic overrides it.

**Wire Encoding**

- **Write Single Coil (FC 05):** value is encoded as a 16-bit field: `0xFF00` = ON, `0x0000` = OFF. All other values are illegal (exception 03).
- **Write Multiple Coils (FC 15):** bits are packed eight per byte, least significant bit first, with the first requested coil in the LSB of the first data byte. Unused high-order bits of the last byte are padded with zeros.
- **Read Coils (FC 01):** the response uses the same LSB-first packing, preceded by a byte count.

**Example: Bit Packing for FC 01 Response**

Reading 10 coils starting at address 19 (coils 20–29 in one-based reference notation). Suppose the states are:

| Coil (PDU addr) | 19 | 20 | 21 | 22 | 23 | 24 | 25 | 26 | 27 | 28 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| State | 1 | 0 | 1 | 1 | 0 | 0 | 1 | 1 | 1 | 0 |

Byte 1 holds coils 19–26 with coil 19 as bit 0:

$$\text{Byte}_1 = \sum_{i=0}^{7} b_i \cdot 2^{i} = 1\cdot 2^0 + 0\cdot 2^1 + 1\cdot 2^2 + 1\cdot 2^3 + 0\cdot 2^4 + 0\cdot 2^5 + 1\cdot 2^6 + 1\cdot 2^7 = 205 = \text{0xCD}$$

Byte 2 holds coils 27–28 in bits 0–1, remaining bits zero-padded:

$$\text{Byte}_2 = 1\cdot 2^0 + 0\cdot 2^1 = 1 = \text{0x01}$$

Response PDU: `01 02 CD 01` (function code 01, byte count 2, data CD 01).

**Quantity Limits**

- FC 01: up to 2000 coils per request.
- FC 15: up to 1968 coils per request (0x07B0).

### Discrete Inputs

Discrete inputs are single-bit, **read-only** objects. They represent digital states that the client can observe but not command.

**Characteristics**

- Value is 0 or 1.
- Typically mapped to physical digital input terminals (proximity switches, push buttons, contact closures) or to status bits computed by the device (alarm active, motor running).
- Attempting to write is not possible with any standard function code; a device that exposes an input the client must be able to simulate typically provides a separate writable coil or holding register for that purpose.
- Read using FC 02, with the same LSB-first packing as FC 01.

**Quantity Limit**

- FC 02: up to 2000 discrete inputs per request.

**Example: Read Discrete Inputs (Modbus TCP)**

Read 8 discrete inputs starting at address 0 from unit 1:

```plaintext
Request:  00 01 00 00 00 06 01 02 00 00 00 08
Response: 00 01 00 00 00 04 01 02 01 A5
```

The response data byte `0xA5` = `1010 0101`b. Reading LSB first:

| Input | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| State | 1 | 0 | 1 | 0 | 0 | 1 | 0 | 1 |

### Input Registers

Input registers are 16-bit, **read-only** objects, historically intended for analog input values.

**Characteristics**

- 16-bit words, transmitted big-endian (high byte first).
- Typically hold measurement data: temperatures, pressures, currents, voltages, counters.
- Read using FC 04.
- Signed or unsigned interpretation is not defined by the protocol; the register map specifies it.

**Quantity Limit**

- FC 04: up to 125 registers per request (250 data bytes).

**Example: Scaling an Analog Value**

A temperature transmitter publishes its value in input register 0 as a signed 16-bit integer in units of 0.1 °C. A read returns `0x00F5`.

$$T = \frac{245}{10} = 24.5\ ^\circ\text{C}$$

For a negative value, the two's complement interpretation is required. The register `0xFF9C` is interpreted as:

$$\text{value} = 0xFF9C - 65536 = -100 \quad\Rightarrow\quad T = -10.0\ ^\circ\text{C}$$

**Example: Raw ADC Counts to Engineering Units**

A 4–20 mA input digitized to a 12-bit count (0–4095 over 4–20 mA) is scaled to a 0–10 bar pressure range:

$$P = P_{min} + \frac{N - N_{min}}{N_{max} - N_{min}}\,(P_{max} - P_{min})$$

For $N = 2048$, $N_{min} = 0$, $N_{max} = 4095$, $P_{min} = 0$, $P_{max} = 10$:

$$P = \frac{2048}{4095}\cdot 10 \approx 5.001\ \text{bar}$$

### Holding Registers

Holding registers are 16-bit **read/write** objects and are the most versatile and most commonly used table.

**Characteristics**

- Used for setpoints, control parameters, configuration values, and also frequently for process values (many devices publish measurements in holding registers rather than input registers).
- Read with FC 03; written with FC 06 (single), FC 16 (multiple), FC 22 (mask write), or FC 23 (combined read/write).
- The device may restrict writable ranges or reject certain values with exception 03.
- Some registers may be write-protected by device state (for example, locked while running), returning exception 04 or a vendor-specific behavior.

**Quantity Limits**

- FC 03: up to 125 registers per request.
- FC 16: up to 123 registers per request.
- FC 23: up to 125 registers read and 121 registers written per request.

**Mask Write Register (FC 22)**

FC 22 modifies individual bits of a holding register without disturbing the others, using an AND mask and an OR mask:

$$\text{Result} = (\text{Current} \wedge \text{AND\_Mask}) \vee (\text{OR\_Mask} \wedge \neg\text{AND\_Mask})$$

**Example**

Current = `0x0012`, AND_Mask = `0x00F2`, OR_Mask = `0x0025`:

$$\text{Result} = (0x12 \wedge 0xF2) \vee (0x25 \wedge \neg 0xF2) = 0x12 \vee 0x05 = 0x17$$

**Example: Write Multiple Registers (FC 16)**

Write the values 10 and 258 to holding registers starting at PDU address 1 on server 17 (Modbus RTU, CRC omitted):

```plaintext
Addr FC   StartHi StartLo QtyHi QtyLo ByteCnt  R1Hi R1Lo  R2Hi R2Lo
0x11 0x10  0x00    0x01    0x00  0x02   0x04    0x00 0x0A  0x01 0x02
```

The normal response echoes the function code, starting address, and quantity: `11 10 00 01 00 02 (CRC)`.

### Addressing

#### PDU Addresses vs. Reference Numbers

Each table is addressed from PDU address `0x0000` to `0xFFFF` (65,536 elements). The legacy "reference" numbering convention, inherited from Modicon PLCs, prefixes the one-based element number with a digit indicating the table:

| Table | Reference Prefix | Example Reference | PDU Address |
| --- | --- | --- | --- |
| Coils | 0xxxx | 00001 | 0 |
| Discrete Inputs | 1xxxx | 10001 | 0 |
| Input Registers | 3xxxx | 30001 | 0 |
| Holding Registers | 4xxxx | 40001 | 0 |

The conversion is:

$$\text{PDU address} = \text{Reference number} - \text{Table base}$$

where the table base is 1, 10001, 30001, or 40001 for five-digit numbering (and 100001, 300001, 400001 for six-digit numbering used by devices with more than 9,999 elements per table).

**Example**

Holding register 40108 corresponds to PDU address $40108 - 40001 = 107 = \text{0x006B}$.

Note that the prefix digit is not transmitted on the wire; the **function code** selects the table. There is no "table selector" in the address field.

#### Common Addressing Pitfalls

- **Off-by-one:** Some vendor documents list PDU (zero-based) addresses, others list one-based reference numbers, and others list "register 1" meaning PDU 0. A single test read against a known value should confirm the convention.
- **Separate address spaces:** Reading holding register 0 (FC 03) and input register 0 (FC 04) may return different data or the same data, depending on the device.
- **Overlapping tables:** Many simple devices map input registers and holding registers onto the same memory, so a value visible via FC 04 at address N is also visible via FC 03 at address N. This is implementation-specific, and the device manual should be consulted.
- **Gaps in the map:** Reading a block that spans an undefined address typically returns exception 02 (Illegal Data Address) for the whole request on many devices, while others return zeros. Behavior varies by vendor.

### Data Representation in 16-Bit Registers

Because registers are 16 bits wide, all richer data types are encoded by convention.

#### Byte Order on the Wire

Within a single register, the high-order byte is transmitted first (big-endian). This is fixed by the specification.

#### Multi-Register Types

Word order across consecutive registers is **not** defined by the specification. Four arrangements are commonly seen for a 32-bit value with bytes A (most significant) to D (least significant):

| Convention | Register N | Register N+1 | Common Name |
| --- | --- | --- | --- |
| Big-endian (AB CD) | AB | CD | Standard / big-endian |
| Word-swapped (CD AB) | CD | AB | Little-endian word order |
| Byte-swapped (BA DC) | BA | DC | Byte swap |
| Both swapped (DC BA) | DC | BA | Little-endian |

**Example: Decoding a 32-bit IEEE 754 Float**

Value 25.0 = `0x41C80000`.

| Convention | Register N | Register N+1 |
| --- | --- | --- |
| AB CD | 0x41C8 | 0x0000 |
| CD AB | 0x0000 | 0x41C8 |
| BA DC | 0xC841 | 0x0000 |
| DC BA | 0x0000 | 0xC841 |

A float is decoded as:

$$v = (-1)^{s}\cdot 2^{e-127}\cdot\left(1+\frac{m}{2^{23}}\right)$$

where $s$ is the sign bit, $e$ the 8-bit exponent, and $m$ the 23-bit mantissa. For `0x41C80000`: $s=0$, $e=131$, $m=0x480000=4718592$, giving $2^{4}\cdot(1+0.5625)=25.0$.

**Python Decoding Example**

```python
import struct

def regs_to_float(r_hi, r_lo, word_swap=False):
    if word_swap:
        r_hi, r_lo = r_lo, r_hi
    raw = struct.pack(">HH", r_hi, r_lo)
    return struct.unpack(">f", raw)[0]

print(regs_to_float(0x41C8, 0x0000))                 # 25.0
print(regs_to_float(0x0000, 0x41C8, word_swap=True)) # 25.0
```

#### Common Encodings

| Data Type | Registers | Notes |
| --- | --- | --- |
| Boolean | Bit in a register | Packed as bit flags; accessed by masking or FC 22 |
| Unsigned 16-bit | 1 | Range 0–65535 |
| Signed 16-bit | 1 | Two's complement, −32768 to 32767 |
| Unsigned/Signed 32-bit | 2 | Word order device-specific |
| IEEE 754 float (32-bit) | 2 | Word order device-specific |
| IEEE 754 double (64-bit) | 4 | Word order device-specific |
| ASCII string | N | Two characters per register, high byte first typical |
| Scaled integer | 1 or 2 | Value × 10, ×100, etc., documented in the map |
| BCD | 1 or more | Four decimal digits per register |
| Bit fields / status words | 1 | Individual bits carry alarm/state flags |

**Atomicity Consideration**

A multi-register value is read or written as separate 16-bit elements. A single request (FC 03, FC 04, FC 16) normally returns or writes the group consistently within one transaction, but some devices update registers between internal scan cycles, so a value split across requests can be torn. Read and write multi-register values within one request when consistency matters. [Inference] Whether a server updates a multi-register value atomically within a single request depends on its implementation.

### Bit Access Within Registers

Many devices expose individual flags as bits in a holding or input register instead of as coils, either because of memory layout or to limit address space. Options for manipulating single bits:

- **Read-modify-write:** Read the register (FC 03), change the bit, write it back (FC 06). This is not atomic and can race with another client or with device logic.
- **Mask Write (FC 22):** A single-transaction bit-level update, where supported.
- **Vendor-provided bit-addressing:** Some devices allow address notation like "register.bit" that is translated by the client software; it is not part of the protocol.

### Exception Handling Related to the Data Model

| Exception | Trigger in Data Model Context |
| --- | --- |
| 01 Illegal Function | Table or operation unsupported (for example, FC 04 on a device with no input registers) |
| 02 Illegal Data Address | Start address or start+quantity exceeds a defined range for that table |
| 03 Illegal Data Value | Quantity outside allowed limits, invalid coil value (not 0xFF00 or 0x0000), or out-of-range register value |
| 04 Server Device Failure | Write to a protected register or internal error during access |

**Example**

Writing `0x1234` to a coil with FC 05 returns:

```plaintext
Request:   11 05 00 AC 12 34 (CRC)
Response:  11 85 03 (CRC)
```

FC `0x85` indicates the error response to FC 05, and exception code `03` is Illegal Data Value.

### Mapping Physical and Logical Data

A device's register map ties the four tables to real signals. A representative example for a small motor drive:

| Table | PDU Addr | Name | Type / Scaling | Access |
| --- | --- | --- | --- | --- |
| Coil | 0 | Run command | Bool | R/W |
| Coil | 1 | Fault reset | Bool (self-clearing) | R/W |
| Discrete Input | 0 | Running status | Bool | R |
| Discrete Input | 1 | Fault active | Bool | R |
| Input Register | 0 | Output current | U16, 0.01 A | R |
| Input Register | 1–2 | Energy counter | U32 (CD AB), 0.1 kWh | R |
| Holding Register | 0 | Speed setpoint | U16, 0.1 Hz | R/W |
| Holding Register | 1 | Acceleration time | U16, 0.1 s | R/W |
| Holding Register | 2 | Control word | Bit field | R/W |

This table is a fictional example; real devices differ in layout, scaling, and word order.

**Example: Client Session Against This Map (Python, pymodbus)**

```python
from pymodbus.client import ModbusTcpClient

c = ModbusTcpClient("192.168.1.20", port=502)
c.connect()

c.write_coil(0, True, slave=1)                       # FC 05: run command ON
c.write_register(0, 500, slave=1)                    # FC 06: setpoint = 50.0 Hz

di = c.read_discrete_inputs(0, count=2, slave=1)     # FC 02
ir = c.read_input_registers(0, count=3, slave=1)     # FC 04

if not di.isError() and not ir.isError():
    running, fault = di.bits[0], di.bits[1]
    current_a = ir.registers[0] * 0.01
    energy_raw = (ir.registers[2] << 16) | ir.registers[1]   # CD AB order
    energy_kwh = energy_raw * 0.1
    print(running, fault, current_a, energy_kwh)

c.close()
```

Client library API details, including the unit/slave keyword name (`slave` versus `device_id`), differ across pymodbus versions.

### Design Guidelines for Server Implementers

1. **Choose the table by semantics:** discrete read-only states to discrete inputs, commands to coils, measured values to input registers, and parameters to holding registers, unless compatibility constraints dictate otherwise.
2. **Keep related data contiguous** so clients can fetch it with a single request and receive a consistent snapshot.
3. **Document everything:** address, table, type, scaling, units, word order, access, valid range, and default.
4. **Prefer even-aligned multi-register values** so 32-bit and 64-bit values are easy to group.
5. **Avoid gaps** inside frequently polled blocks, or return zero rather than an exception for reserved addresses.
6. **Use self-clearing commands** for pulse-type coils and document the behavior.
7. **Publish word order and endianness explicitly** and, where feasible, make it configurable.
8. **Enforce write protection** by returning exception 03 or 04, never silently ignoring writes.

### Design Guidelines for Client Implementers

1. Read the register map before the first request, and confirm the addressing base with one known value.
2. Group contiguous addresses into single requests up to the protocol limits (125 registers, 2000 bits).
3. Separate fast-changing measurements from slow-changing configuration to reduce polling load.
4. Read multi-register values in one request to reduce tearing.
5. Validate writes by reading back the value, keeping in mind that some devices apply changes asynchronously.
6. Handle exceptions per request, and fall back to smaller blocks when a large block returns exception 02.

### Efficiency and Limits Summary

| Operation | Maximum Elements | Approximate Payload |
| --- | --- | --- |
| Read Coils / Discrete Inputs | 2000 | 250 bytes |
| Read Holding / Input Registers | 125 | 250 bytes |
| Write Multiple Coils | 1968 | 246 bytes |
| Write Multiple Registers | 123 | 246 bytes |

The limits follow from the 253-byte PDU ceiling. For registers, the response payload is $2N$ bytes plus the function code and byte count, so:

$$2N + 2 \le 253 \Rightarrow N \le 125$$

**Example: Polling Cost**

Reading 100 registers at 19200 baud RTU produces a request of 8 bytes and a response of 205 bytes (1 + 1 + 1 + 200 + 2). Using 11 bits per character:

$$T \approx \frac{(8+205)\cdot 11}{19200} \approx 122\ \text{ms}$$

plus inter-frame gaps and server processing time.

### Common Mistakes

- Treating the reference prefix (4xxxx) as part of the wire address.
- Assuming input registers and holding registers share storage on every device.
- Misreading float values because of a word-order mismatch.
- Forgetting that coils are written with 0xFF00 rather than 0x0001 in FC 05.
- Requesting more than 125 registers, which causes exception 03.
- Using read-modify-write on shared bit-field registers when another client may also be writing.
- Assuming a written value took effect without reading it back.

**Conclusion**

The Modbus data model is deliberately minimal: two bit tables and two 16-bit register tables, each with its own zero-based address space and a fixed read-only or read/write access rule. Function codes select the table and operation, while the PDU address selects the element. Everything richer, including floating-point values, scaling, strings, bit fields, and word order, is convention documented in the vendor's register map. Mastering the distinction between PDU addressing and legacy reference numbering, understanding packing rules for bits, and confirming byte and word order for multi-register values are the key skills for reliable Modbus integration. Device behavior for overlapping tables, gaps, and write protection varies by vendor, so the device documentation always takes precedence.

**Related Topics**

- Modbus Function Codes and Exception Responses
- Modbus Register Mapping and Documentation Practices
- Byte Order and Word Order in Multi-Register Values
- Modbus RTU Framing and CRC Calculation
- Modbus TCP and the MBAP Header
- Modbus Client Polling Strategies and Scan-Time Optimization
- Modbus Gateways and Address Translation
- Modbus Diagnostics and Device Identification (FC 08, FC 43/14)
- Modbus Security and Write Protection Strategies
- Mapping Modbus Data to OPC UA and MQTT
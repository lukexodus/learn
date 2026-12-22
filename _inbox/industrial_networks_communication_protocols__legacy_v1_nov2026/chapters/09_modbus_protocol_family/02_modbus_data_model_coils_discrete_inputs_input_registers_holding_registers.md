## Modbus Data Model: Coils, Discrete Inputs, Input Registers, Holding Registers

### Overview

The Modbus data model is the abstraction that all Modbus function codes operate on. A Modbus server (historically "slave") presents its internal data to clients (historically "master") as **four independent primary tables**. Each table has a fixed element size (1 bit or 16 bits) and a fixed access type (read-only or read-write). A request carries a function code (1 byte) and parameters. Together these form the **Protocol Data Unit (PDU)**, which is carried unchanged over serial RTU/ASCII or Modbus/TCP. The function code selects which table is addressed and whether the operation is a read or a write.

**Key Points**

- Four tables: **Discrete Inputs**, **Coils**, **Input Registers**, **Holding Registers**.
- Two element sizes: **1 bit** (discrete inputs, coils) and **16 bits** (input registers, holding registers).
- Two access types: **read-only** for the client (discrete inputs, input registers), and **read-write** (coils, holding registers).
- The tables are a **logical** model. The device decides how they map to physical I/O and memory, and tables may share the same underlying memory.
- The model has **no data types** beyond bit and 16-bit word. Integers wider than 16 bits, floating-point values, strings, and scaling are conventions defined by each device.

---

### The Four Primary Tables

| Primary Table | Object Size | Client Access | Typical Source / Purpose | Typical Contents |
| --- | --- | --- | --- | --- |
| Discrete Inputs | 1 bit | Read-only | Physical digital inputs, provided by an I/O system | Limit switches, door contacts, alarm status, run feedback |
| Coils | 1 bit | Read / Write | Digital outputs or internal flags altered by the client | Relay outputs, start/stop commands, enable flags, reset pulses |
| Input Registers | 16 bits | Read-only | Analog inputs and measured values provided by an I/O system | Temperature, pressure, voltage, current, energy counters, diagnostics |
| Holding Registers | 16 bits | Read / Write | Configuration and control values, readable and writable | Setpoints, gains, thresholds, time/date, modes, command words |

The "read-only" and "read-write" labels describe what the **client** can do through the Modbus interface. The local application inside the server can update any of the four tables, for example by refreshing discrete inputs and input registers from sensors on each scan cycle.

#### Data Model Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>(svg_diagram) Modbus Primary Tables and Function Codes</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">(svg_diagram) Modbus Primary Tables and Function Codes</text>
<text x="190" y="54" text-anchor="middle" font-weight="bold" fill="#111111">Single-bit objects</text>
<text x="570" y="54" text-anchor="middle" font-weight="bold" fill="#111111">16-bit word objects</text>
<rect x="20" y="66" width="340" height="150" fill="#dbeafe" stroke="#1d4ed8" />
<text x="190" y="90" text-anchor="middle" font-weight="bold" fill="#111111">Discrete Inputs (read-only)</text>
<text x="190" y="112" text-anchor="middle" fill="#111111">Reference convention: 1xxxx</text>
<text x="190" y="134" text-anchor="middle" fill="#111111">Read: FC 02 (up to 2000 bits)</text>
<text x="190" y="156" text-anchor="middle" fill="#111111">Source: field inputs / sensors</text>
<rect x="40" y="170" width="20" height="20" fill="#ffffff" stroke="#1d4ed8" />
<rect x="64" y="170" width="20" height="20" fill="#1d4ed8" stroke="#1d4ed8" />
<rect x="88" y="170" width="20" height="20" fill="#ffffff" stroke="#1d4ed8" />
<rect x="112" y="170" width="20" height="20" fill="#1d4ed8" stroke="#1d4ed8" />
<rect x="136" y="170" width="20" height="20" fill="#ffffff" stroke="#1d4ed8" />
<text x="170" y="185" fill="#111111">... 1 bit per address</text>
<rect x="400" y="66" width="340" height="150" fill="#dcfce7" stroke="#15803d" />
<text x="570" y="90" text-anchor="middle" font-weight="bold" fill="#111111">Input Registers (read-only)</text>
<text x="570" y="112" text-anchor="middle" fill="#111111">Reference convention: 3xxxx</text>
<text x="570" y="134" text-anchor="middle" fill="#111111">Read: FC 04 (up to 125 registers)</text>
<text x="570" y="156" text-anchor="middle" fill="#111111">Source: analog inputs / measurements</text>
<rect x="420" y="170" width="60" height="20" fill="#ffffff" stroke="#15803d" />
<rect x="484" y="170" width="60" height="20" fill="#ffffff" stroke="#15803d" />
<rect x="548" y="170" width="60" height="20" fill="#ffffff" stroke="#15803d" />
<text x="620" y="185" fill="#111111">... 16 bits per address</text>
<rect x="20" y="236" width="340" height="170" fill="#fef9c3" stroke="#a16207" />
<text x="190" y="260" text-anchor="middle" font-weight="bold" fill="#111111">Coils (read-write)</text>
<text x="190" y="282" text-anchor="middle" fill="#111111">Reference convention: 0xxxx</text>
<text x="190" y="304" text-anchor="middle" fill="#111111">Read: FC 01 (up to 2000 bits)</text>
<text x="190" y="326" text-anchor="middle" fill="#111111">Write: FC 05 (single), FC 15 (multiple, up to 1968)</text>
<text x="190" y="348" text-anchor="middle" fill="#111111">Source: digital outputs / control flags</text>
<rect x="40" y="362" width="20" height="20" fill="#a16207" stroke="#a16207" />
<rect x="64" y="362" width="20" height="20" fill="#ffffff" stroke="#a16207" />
<rect x="88" y="362" width="20" height="20" fill="#a16207" stroke="#a16207" />
<rect x="112" y="362" width="20" height="20" fill="#ffffff" stroke="#a16207" />
<text x="146" y="377" fill="#111111">... 1 bit per address</text>
<rect x="400" y="236" width="340" height="170" fill="#fee2e2" stroke="#b91c1c" />
<text x="570" y="260" text-anchor="middle" font-weight="bold" fill="#111111">Holding Registers (read-write)</text>
<text x="570" y="282" text-anchor="middle" fill="#111111">Reference convention: 4xxxx</text>
<text x="570" y="304" text-anchor="middle" fill="#111111">Read: FC 03 (up to 125 registers)</text>
<text x="570" y="326" text-anchor="middle" fill="#111111">Write: FC 06, FC 16 (up to 123), FC 22, FC 23</text>
<text x="570" y="348" text-anchor="middle" fill="#111111">Source: setpoints / configuration / commands</text>
<rect x="420" y="362" width="60" height="20" fill="#b91c1c" stroke="#b91c1c" />
<rect x="484" y="362" width="60" height="20" fill="#ffffff" stroke="#b91c1c" />
<rect x="548" y="362" width="60" height="20" fill="#ffffff" stroke="#b91c1c" />
<text x="620" y="377" fill="#111111">... 16 bits per address</text>
</svg>

#### Function Code to Table Mapping

```mermaid
flowchart LR
    FC01["FC 01 Read Coils"] --> COILS[("Coils<br/>1 bit, R/W")]
    FC05["FC 05 Write Single Coil"] --> COILS
    FC15["FC 15 Write Multiple Coils"] --> COILS
    FC02["FC 02 Read Discrete Inputs"] --> DI[("Discrete Inputs<br/>1 bit, RO")]
    FC04["FC 04 Read Input Registers"] --> IR[("Input Registers<br/>16 bit, RO")]
    FC03["FC 03 Read Holding Registers"] --> HR[("Holding Registers<br/>16 bit, R/W")]
    FC06["FC 06 Write Single Register"] --> HR
    FC16["FC 16 Write Multiple Registers"] --> HR
    FC22["FC 22 Mask Write Register"] --> HR
    FC23["FC 23 Read/Write Multiple Registers"] --> HR
```

---

### Function Codes That Operate on Each Table

| Table | Read | Write |
| --- | --- | --- |
| Discrete Inputs | FC 02 (0x02) Read Discrete Inputs | None (read-only to the client) |
| Coils | FC 01 (0x01) Read Coils | FC 05 (0x05) Write Single Coil; FC 15 (0x0F) Write Multiple Coils |
| Input Registers | FC 04 (0x04) Read Input Registers | None (read-only to the client) |
| Holding Registers | FC 03 (0x03) Read Holding Registers; FC 23 (0x17) Read/Write Multiple Registers (read part) | FC 06 (0x06) Write Single Register; FC 16 (0x10) Write Multiple Registers; FC 22 (0x16) Mask Write Register; FC 23 (write part) |

Other function codes (FC 20/21 file records, FC 24 FIFO queue, FC 43 encapsulated interface) operate on structures outside the four primary tables.

#### Quantity Limits

All quantity limits derive from the 253-byte maximum PDU size.

| Function | Max Quantity | Derivation |
| --- | --- | --- |
| FC 01 / FC 02 (read bits) | 2000 | Response: 1 (FC) + 1 (byte count) + $\lceil N/8 \rceil$ bytes. The specification caps this at 2000 bits (250 data bytes). |
| FC 03 / FC 04 (read registers) | 125 | Response: $1 + 1 + 2N \le 253$ |
| FC 15 (write coils) | 1968 | Request: $1 + 2 + 2 + 1 + \lceil N/8 \rceil \le 253$, capped at 1968 (246 data bytes) |
| FC 16 (write registers) | 123 | Request: $1 + 2 + 2 + 1 + 2N \le 253 \Rightarrow N \le 123$ |
| FC 23 (read/write registers) | 125 read, 121 write | The write request has a larger fixed header (read start/quantity, write start/quantity, byte count) |

A request exceeding these limits is answered with **exception code 0x03 (Illegal Data Value)**.

---

### Addressing

#### Zero-Based Wire Addresses

Inside the PDU, every table is addressed with a **16-bit, zero-based** address (0 to 65535). Each table has its **own independent address space**. Coil 0, discrete input 0, input register 0, and holding register 0 are four different objects, and a single function code never mixes tables.

A multi-object request specifies a **starting address** and a **quantity**. The server must verify that the entire range $[\text{start}, \text{start} + \text{qty} - 1]$ is valid:

$$0 \le \text{start} \quad\text{and}\quad \text{start} + \text{qty} - 1 \le 65535$$

The device additionally rejects any range containing addresses it does not implement. An invalid address or range is answered with **exception code 0x02 (Illegal Data Address)**.

#### Legacy Reference Numbering Convention

Modicon PLC documentation numbers objects starting at **1**, with a leading digit identifying the table. This is a **documentation convention, not part of the wire protocol**:

| Reference Range | Table | Wire Address Formula |
| --- | --- | --- |
| 00001–09999 | Coils | $\text{addr} = \text{ref} - 1$ |
| 10001–19999 | Discrete Inputs | $\text{addr} = \text{ref} - 10001$ |
| 30001–39999 | Input Registers | $\text{addr} = \text{ref} - 30001$ |
| 40001–49999 | Holding Registers | $\text{addr} = \text{ref} - 40001$ |

Examples: `40001` is holding register wire address 0, `40108` is wire address 107 (0x006B), and `30001` is input register wire address 0. Some devices extend the scheme to 6 digits (for example `400001` and `300001`) to reach addresses above 9998. Because the register-number scheme cannot express the full 16-bit space in 5 digits, larger maps use these extended forms.

**Key Points**

- **Off-by-one errors** are the most common integration fault. Software libraries differ on whether they expect wire addresses (zero-based) or reference numbers (one-based). Always determine which one the library and the vendor's register map use.
- The leading-digit prefix (`0`, `1`, `3`, `4`) is **not transmitted**. The function code, not the number, chooses the table.
- Many vendors document addresses in hexadecimal wire form (for example `0x0000`) instead of reference numbers.

---

### Bit-Oriented Tables: Coils and Discrete Inputs

#### Bit Packing in Responses and Write Requests

When reading or writing multiple bits, the data field is **packed into bytes**:

- The first requested bit goes in the **least significant bit (LSB)** of the first data byte.
- Subsequent bits fill the byte from LSB toward MSB, then continue in the next byte.
- The byte count is $\lceil N/8 \rceil$.
- If $N$ is not a multiple of 8, the unused high-order bits of the last byte are **padded with zeros**.

For a request of $N$ bits starting at address $s$, bit $i$ (for $0 \le i < N$) is located at:

$$\text{byte}\ \lfloor i/8 \rfloor,\ \text{bit position}\ i \bmod 8$$

#### Write Single Coil Encoding (FC 05)

A single coil write transmits a 16-bit value with only two legal states:

| Value (hex) | Meaning |
| --- | --- |
| 0xFF00 | Coil ON |
| 0x0000 | Coil OFF |

Any other value is rejected with exception 0x03. Note that `0x0001` is **not** a valid ON value.

#### Typical Usage Patterns

- **Discrete inputs**: status that the client observes but cannot alter, such as equipment running, breaker closed, or alarm active.
- **Coils**: commands and enables such as start, stop, reset, or relay outputs. Many designs use coils as **pulse commands**, where the device clears the coil itself after acting on it. Whether a coil is self-clearing is device-specific, so consult the device manual.

**Example: Read 37 coils (spec example)**

Read coils with wire start address 19 (one-based reference 20), quantity 37. The server returns 5 data bytes ($\lceil 37/8 \rceil = 5$):

```text
Request PDU : 01 00 13 00 25
Response PDU: 01 05 CD 6B B2 0E 1B

Byte 1: 0xCD = 1100 1101 -> coils 27..20 (MSB..LSB)
Byte 2: 0x6B               -> coils 35..28
Byte 3: 0xB2               -> coils 43..36
Byte 4: 0x0E               -> coils 51..44
Byte 5: 0x1B = 0001 1011   -> coils 56..52 (top 3 bits padded with 0)
```

Reading bit 0 of byte 1 (value 1) gives the state of the first requested coil (reference 20, ON). Reading bit 1 (value 0) gives reference 21 (OFF), and so on.

**Example: Write 10 coils (FC 15)**

Set coils starting at wire address 19 to the pattern ON OFF ON ON OFF OFF ON ON ON OFF:

```text
Request PDU : 0F 00 13 00 0A 02 CD 01
Response PDU: 0F 00 13 00 0A

Data byte 1 = 0xCD (first eight coils, LSB first)
Data byte 2 = 0x01 (coils 9 and 10: ON, OFF; remaining bits padded)
```

**Example: Write single coil (FC 05)**

Turn on coil at wire address 172 (0x00AC). The response echoes the request:

```text
Request PDU : 05 00 AC FF 00
Response PDU: 05 00 AC FF 00
```

---

### Register-Oriented Tables: Input Registers and Holding Registers

#### Register Representation

- Each register is a **16-bit word**.
- On the wire, registers are transmitted **big-endian** (high byte first).
- Whether a register holds an unsigned value, a two's-complement signed value, a bit-field, or part of a larger value is **not indicated in the protocol**. The device documentation is the only authority.

#### Common Data Type Conventions

| Logical Type | Registers Used | Notes |
| --- | --- | --- |
| Unsigned 16-bit (UINT16) | 1 | Range 0 to 65535 |
| Signed 16-bit (INT16) | 1 | Two's complement. For example, 0xFF38 represents $-200$ |
| Bit-field / status word | 1 | Individual bits carry flags; often paired with FC 22 for writes |
| Unsigned 32-bit (UINT32) / signed 32-bit (INT32) | 2 | Word order is vendor-specific |
| IEEE 754 single-precision float (FLOAT32) | 2 | Word and byte order are vendor-specific |
| IEEE 754 double-precision float (FLOAT64) / INT64 | 4 | Word order is vendor-specific |
| ASCII string | $\lceil L/2 \rceil$ | Two characters per register; byte order within a register varies |
| Scaled integer | 1 or 2 | Engineering value = raw $\times$ scale factor (for example raw $-200 \times 0.1 = -20.0$) |

#### Multi-Register Byte and Word Order

Because the protocol only defines how a single 16-bit register is sent, devices adopt different layouts for 32-bit values. Using the labels $A, B, C, D$ for the four bytes of a 32-bit value from most to least significant, the common arrangements are:

| Name | Register 0 | Register 1 | Description |
| --- | --- | --- | --- |
| ABCD | A B | C D | "Big-endian": high word first (most common in the Modbus tradition) |
| CDAB | C D | A B | "Word-swapped" / little-endian word order, big-endian bytes |
| BADC | B A | D C | Byte-swapped within each word |
| DCBA | D C | B A | "Little-endian" fully reversed |

The value 123.456 as an IEEE 754 float is `0x42F6E979`. The register pairs for each arrangement are:

| Arrangement | Register 0 | Register 1 |
| --- | --- | --- |
| ABCD | 0x42F6 | 0xE979 |
| CDAB | 0xE979 | 0x42F6 |
| BADC | 0xF642 | 0x79E9 |
| DCBA | 0x79E9 | 0xF642 |

Decoding with the wrong arrangement yields a meaningless number. For instance, the CDAB pair above decoded as ABCD gives approximately $-1.88 \times 10^{25}$. To determine the correct arrangement, read a register pair whose real value is known and compare.

#### Atomicity and Consistency of Multi-Register Values

The protocol does **not** guarantee that a multi-register value is updated atomically relative to the server's internal application. A client reading a 32-bit counter with FC 03 could, if the device is not designed carefully, observe a high word from one scan cycle and a low word from the next ("torn read"). Mitigations, whose availability depends on the device [Inference: support varies by manufacturer]:

- Read all registers of one value in **a single request**, so the server can snapshot them together.
- Use a device-provided latch or snapshot command (for example a coil that freezes a data block).
- Include a sequence counter or timestamp in the same block and verify it is unchanged.

#### Mask Write Register (FC 22)

FC 22 modifies individual bits of a single holding register without a read-modify-write round trip by the client. The server computes:

$$\text{Result} = (\text{Current} \wedge \text{AND\_Mask}) \vee (\text{OR\_Mask} \wedge \neg\text{AND\_Mask})$$

Example from the specification: holding register reference 5 (wire address 4) currently contains `0x0012`, with `AND_Mask = 0x00F2` and `OR_Mask = 0x0025`:

```text
Current   & AND_Mask  = 0x12 & 0xF2          = 0x12
OR_Mask   & ~AND_Mask = 0x25 & 0x0D          = 0x05
Result                = 0x12 | 0x05          = 0x17

Request PDU : 16 00 04 00 F2 00 25
Response PDU: 16 00 04 00 F2 00 25   (echo)
```

**Example: Read holding registers (FC 03)**

Read three registers starting at wire address 107:

```text
Request PDU : 03 00 6B 00 03
Response PDU: 03 06 AE 41 56 52 43 40
              (registers 107..109 = 0xAE41, 0x5652, 0x4340)
```

---

### Logical Model versus Physical Implementation

The specification only requires the externally visible behavior of the four tables. Typical internal implementations:

1. **Separate memory areas**: each table is a distinct block of memory (for example inputs refreshed by the I/O scan and outputs written to hardware).
2. **Overlapping memory**: a device may expose the same underlying words through different tables or addresses. For example, the same measurement may appear as an input register and as a holding register, or a bank of coils may alias the individual bits of a holding register (bit-addressable access to a status word).
3. **Virtual mapping**: a gateway or protocol converter maps incoming addresses to variables, parameters, or remote devices with no direct memory correspondence.

**Key Points**

- Many embedded devices and sensors implement **only holding registers** (or only holding and input registers) and do not populate the bit tables at all.
- Some vendors place read-only measurements in holding registers (read with FC 03) and not in input registers. The table choice has no effect on the protocol mechanics, only on which function code the client must use.
- Writing to a holding register that the device treats as read-only may either be rejected with exception 0x02/0x03 or silently ignored, depending on firmware [Inference: behavior varies by vendor].

---

### Reference Implementation of the Data Model

**Example: Data store with access rules, bit packing, and word-order decoding**

```python
import struct

class ModbusError(Exception):
    def __init__(self, code):
        self.code = code

ILLEGAL_FUNCTION, ILLEGAL_ADDRESS, ILLEGAL_VALUE = 0x01, 0x02, 0x03

class DataStore:
    """Four independent tables; addresses are zero-based PDU addresses."""
    def __init__(self, size=100):
        self.size = size
        self.discrete_inputs = [0] * size   # read-only to clients
        self.coils = [0] * size             # read-write
        self.input_regs = [0] * size        # read-only to clients
        self.holding_regs = [0] * size      # read-write

    def _check(self, table, start, qty, limit):
        if not (1 <= qty <= limit):
            raise ModbusError(ILLEGAL_VALUE)
        if start < 0 or start + qty > len(table):
            raise ModbusError(ILLEGAL_ADDRESS)

    def read_bits(self, table, start, qty):
        self._check(table, start, qty, 2000)
        bits = table[start:start + qty]
        out = bytearray((qty + 7) // 8)
        for i, b in enumerate(bits):
            if b:
                out[i // 8] |= 1 << (i % 8)       # LSB-first packing
        return bytes(out)

    def read_regs(self, table, start, qty):
        self._check(table, start, qty, 125)
        return struct.pack(f">{qty}H", *table[start:start + qty])

    def write_coil(self, addr, value):
        if value not in (0x0000, 0xFF00):
            raise ModbusError(ILLEGAL_VALUE)
        self._check(self.coils, addr, 1, 1)
        self.coils[addr] = 1 if value == 0xFF00 else 0

    def write_regs(self, start, values):
        self._check(self.holding_regs, start, len(values), 123)
        self.holding_regs[start:start + len(values)] = values

    def mask_write(self, addr, and_mask, or_mask):
        self._check(self.holding_regs, addr, 1, 1)
        cur = self.holding_regs[addr]
        self.holding_regs[addr] = (cur & and_mask) | (or_mask & ~and_mask & 0xFFFF)

def regs_to_float(r0, r1, order="ABCD"):
    a, b = r0 >> 8, r0 & 0xFF
    c, d = r1 >> 8, r1 & 0xFF
    seq = {"ABCD": (a, b, c, d), "CDAB": (c, d, a, b),
           "BADC": (b, a, d, c), "DCBA": (d, c, b, a)}[order]
    return struct.unpack(">f", bytes(seq))[0]

def to_signed16(v):
    return v - 0x10000 if v & 0x8000 else v

ds = DataStore()
# Populate a hypothetical device
ds.discrete_inputs[0:3] = [1, 0, 1]                   # e.g. door, alarm, run
ds.input_regs[0:2] = [0xE979, 0x42F6]                 # temperature (float32, CDAB)
ds.input_regs[2] = 0xFF38                             # signed 16-bit: -200 (x0.1 degC)
ds.holding_regs[0] = 1500                             # setpoint, raw units
ds.holding_regs[4] = 0x0012

print("DI  FC02 0..2 :", ds.read_bits(ds.discrete_inputs, 0, 3).hex())
r = struct.unpack(">2H", ds.read_regs(ds.input_regs, 0, 2))
print("IR  FC04 raw  :", [hex(x) for x in r])
print("float CDAB    :", round(regs_to_float(*r, order="CDAB"), 3))
print("float ABCD(!) :", f"{regs_to_float(*r, order='ABCD'):.3e}")
print("signed16 scaled:", to_signed16(ds.input_regs[2]) / 10, "degC")

ds.write_coil(5, 0xFF00)
print("Coil 5 after FC05 ON:", ds.coils[5])
ds.write_regs(10, [100, 200, 300])
print("HR 10..12 after FC16:", ds.holding_regs[10:13])
ds.mask_write(4, 0x00F2, 0x0025)
print("HR 4 after FC22 :", hex(ds.holding_regs[4]))

for label, fn in [("read 126 holding regs", lambda: ds.read_regs(ds.holding_regs, 0, 126)),
                  ("read past end", lambda: ds.read_regs(ds.holding_regs, 98, 5)),
                  ("bad coil value", lambda: ds.write_coil(0, 0x0001))]:
    try:
        fn()
    except ModbusError as e:
        print(f"{label:24s} -> exception 0x{e.code:02X}")
```

**Output**

```text
DI  FC02 0..2 : 05
IR  FC04 raw  : ['0xe979', '0x42f6']
float CDAB    : 123.456
float ABCD(!) : -1.883e+25
signed16 scaled: -20.0 degC
Coil 5 after FC05 ON: 1
HR 10..12 after FC16: [100, 200, 300]
HR 4 after FC22 : 0x17
read 126 holding regs    -> exception 0x03
read past end            -> exception 0x02
bad coil value           -> exception 0x03
```

The discrete input byte `0x05` is binary `0000 0101`: bit 0 = 1 (first input ON), bit 1 = 0, bit 2 = 1, with the remaining five bits zero-padded.

---

### Designing a Register Map

A **register map** is the document that gives the data model meaning for a specific device. Good maps typically include, for each entry:

| Field | Purpose |
| --- | --- |
| Table / function code | Which table and which FC to use |
| Wire address (and reference number) | Removes ambiguity about zero- or one-based addressing |
| Name and description | Human-readable meaning |
| Data type | UINT16, INT16, UINT32, FLOAT32, bit-field, string |
| Word / byte order | Required for any multi-register type |
| Scale and units | For example "0.1 degC per count" |
| Valid range and default | For writable items |
| Access | RO, RW, write-only trigger |
| Persistence | Volatile (RAM) or stored (EEPROM/flash) |

Recommended design patterns:

- **Group related items contiguously**, so a client can obtain them with one FC 03/04 request and receive a consistent snapshot.
- **Separate status from control**: put read-only status in discrete inputs or input registers, and commands in coils or a dedicated command holding register.
- **Use scaled integers** where possible instead of floats, so that single-register values avoid word-order ambiguity.
- **Reserve address gaps deliberately** and document them. Decide whether a read crossing an unimplemented address returns an exception (0x02) or zeros. Strict exception behavior is easier to debug.
- **Protect non-volatile writes**: writing to flash-backed parameters at high rates can wear the memory, so use explicit "save" commands where possible. [Inference: wear characteristics depend on the device's storage technology.]
- **Add a map version register** so clients can detect firmware and map revisions.

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Value appears shifted by one register | Off-by-one between reference numbers and wire addresses | Confirm whether the library expects zero-based addresses |
| Exception 0x02 on a documented address | Wrong table (for example FC 04 used for a holding register), wrong offset, or range crossing an unimplemented address | Try FC 03 versus FC 04, and read one register at a time |
| Exception 0x03 on a read | Quantity above the limit (125 registers / 2000 bits) or zero | Reduce the quantity |
| Float values look random or enormous | Wrong word/byte order | Read a known value and test the four orders |
| 32-bit counter occasionally jumps | Torn read across registers | Read in one request, and use latch/snapshot features if provided |
| Coil write has no effect | Value not `0xFF00` (rejected), or the device overrides the coil from application logic | Verify the encoding and the device's control mode |
| Writes accepted but value reverts | Parameter is read-only, owned by the application, or requires a "write enable" step | Consult the device manual |
| Bit status looks reversed | MSB-first assumed instead of LSB-first packing | Remember bit 0 of byte 0 is the first object |

Behavior in several of these cases is not mandated by the specification and may vary by device and firmware version, so confirm with the vendor documentation and test against the actual hardware.

---

**Conclusion**

The Modbus data model reduces a device to four tables: two single-bit tables (discrete inputs, coils) and two 16-bit word tables (input registers, holding registers). It splits access into read-only and read-write, and each table is addressed independently with zero-based 16-bit addresses. Function codes bind operations to tables, and PDU size limits bound the quantity per request. The protocol defines only bit and 16-bit word semantics, so the practical work of integration lies in the device's register map: addressing base, data types, multi-register ordering, scaling, and write behavior.

---

**Related Topics**

- Modbus Function Codes in Detail (FC 01–FC 24, FC 43)
- Modbus Exception Responses and Error Handling
- Modbus RTU Framing, Timing, and CRC-16
- Modbus TCP and the MBAP Header
- Register Map Design and Documentation Practices
- Handling 32-bit and Floating-Point Values (Word and Byte Order)
- Modbus Gateways, Unit Identifiers, and Address Translation
- Polling Strategies, Block Reads, and Scan-Rate Optimization
- Modbus File Records and FIFO Queues (FC 20, 21, 24)
- Mapping PLC Memory to Modbus Tables
- Modbus Device Identification (FC 43 / MEI Type 14)
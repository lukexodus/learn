## Modbus Function Codes


### Introduction

A Modbus **function code** is the first byte of the Protocol Data Unit (PDU). It tells the server (historically "slave") which operation to perform: read a table, write a table, run diagnostics, or return identification data. The PDU, a one-byte function code followed by function-specific data, is identical in Modbus RTU, Modbus ASCII, and Modbus TCP; only the surrounding Application Data Unit (ADU) differs. The function code space is defined in the *Modbus Application Protocol Specification V1.1b3*, and the serial-only functions are defined in the *Modbus over Serial Line Specification V1.02*.

**Key Points**

- The function code is a single byte; valid request codes are 1 to 127 (`0x01`–`0x7F`).
- Codes 128 to 255 (`0x80`–`0xFF`) are reserved for exception responses; an exception response carries the request code with bit 7 set (FC + `0x80`).
- Codes fall into three categories: Public, User-Defined, and Reserved.
- The function code selects both the operation and the target data table (coils, discrete inputs, input registers, holding registers).
- Some functions are serial-line only (for example FC 07, FC 08, FC 11, FC 12, FC 17) and are not meaningful over Modbus TCP.
- Quantity limits derive from the 253-byte PDU ceiling.
- Server support is optional per function; unsupported codes return exception 01 (Illegal Function).

### Function Code Categories

| Category | Code Ranges (Decimal) | Description |
| --- | --- | --- |
| Public | 1–64, 73–99, 111–127 | Well-defined, publicly documented, validated by the Modbus Organization, unique |
| User-Defined | 65–72, 100–110 | Vendor-specific; the user may implement any function in these ranges, with no guarantee of uniqueness across vendors |
| Reserved | Various (e.g., 9, 10, 13, 14, 41, 42, 90, 91, 125, 126, 127) | Used by some companies for legacy products; not available for public use |

```mermaid
flowchart TD
    FC["Function Codes"]
    FC --> PUB["Public (1-64, 73-99, 111-127)"]
    FC --> USR["User-Defined (65-72, 100-110)"]
    FC --> RSV["Reserved (legacy vendor use)"]
    FC --> EXC["Exception Responses (FC + 0x80)"]
    PUB --> DATA["Data Access"]
    PUB --> DIAG["Diagnostics"]
    PUB --> OTHER["Other (encapsulated interface, FIFO, file record)"]
    DATA --> BIT["Bit Access (coils, discrete inputs)"]
    DATA --> WORD["16-bit Access (registers)"]
```

### Function Code Summary

| Code (Dec) | Hex | Name | Table / Scope | Serial Only |
| --- | --- | --- | --- | --- |
| 01 | 0x01 | Read Coils | Coils | No |
| 02 | 0x02 | Read Discrete Inputs | Discrete Inputs | No |
| 03 | 0x03 | Read Holding Registers | Holding Registers | No |
| 04 | 0x04 | Read Input Registers | Input Registers | No |
| 05 | 0x05 | Write Single Coil | Coils | No |
| 06 | 0x06 | Write Single Register | Holding Registers | No |
| 07 | 0x07 | Read Exception Status | Device | Yes |
| 08 | 0x08 | Diagnostics | Device | Yes |
| 11 | 0x0B | Get Comm Event Counter | Device | Yes |
| 12 | 0x0C | Get Comm Event Log | Device | Yes |
| 15 | 0x0F | Write Multiple Coils | Coils | No |
| 16 | 0x10 | Write Multiple Registers | Holding Registers | No |
| 17 | 0x11 | Report Server ID | Device | Yes |
| 20 | 0x14 | Read File Record | File Records | No |
| 21 | 0x15 | Write File Record | File Records | No |
| 22 | 0x16 | Mask Write Register | Holding Registers | No |
| 23 | 0x17 | Read/Write Multiple Registers | Holding Registers | No |
| 24 | 0x18 | Read FIFO Queue | Holding Registers (FIFO) | No |
| 43 | 0x2B | Encapsulated Interface Transport | MEI types 13 and 14 | No |

### Data Access Functions

#### FC 01: Read Coils

Reads 1 to 2000 contiguous coils. The response packs bits eight per byte, least significant bit first, with the first requested coil in the LSB of the first data byte; unused high bits in the last byte are zero.

**Request PDU**

| Field | Size | Value |
| --- | --- | --- |
| Function code | 1 byte | `0x01` |
| Starting address | 2 bytes | 0x0000–0xFFFF |
| Quantity of coils | 2 bytes | 1–2000 (0x07D0) |

**Response PDU**

| Field | Size | Value |
| --- | --- | --- |
| Function code | 1 byte | `0x01` |
| Byte count | 1 byte | $N = \lceil \text{quantity}/8 \rceil$ |
| Coil status | N bytes | Packed bits |

$$N = \left\lceil \frac{\text{Quantity}}{8} \right\rceil$$

**Example**

Read 19 coils starting at address 19 (0x0013).

```plaintext
Request PDU:  01 00 13 00 13
Response PDU: 01 03 CD 6B 05
```

The byte count is $\lceil 19/8 \rceil = 3$. Byte 1 `0xCD` = `1100 1101`b holds coils 19–26 (coil 19 in bit 0), byte 2 `0x6B` holds coils 27–34, and byte 3 `0x05` holds coils 35–37 with the five high bits zero-padded.

#### FC 02: Read Discrete Inputs

Identical in structure to FC 01 but targets the read-only discrete inputs table. Quantity range is 1–2000. The response byte count and bit packing follow the same rule.

```plaintext
Request PDU:  02 00 C4 00 16
Response PDU: 02 03 AC DB 35
```

The request reads 22 inputs starting at address 196 (0x00C4); the response carries $\lceil 22/8 \rceil = 3$ data bytes.

#### FC 03: Read Holding Registers

Reads 1 to 125 contiguous 16-bit registers. Register values are transmitted big-endian (high byte first).

**Request PDU**

| Field | Size | Value |
| --- | --- | --- |
| Function code | 1 byte | `0x03` |
| Starting address | 2 bytes | 0x0000–0xFFFF |
| Quantity of registers | 2 bytes | 1–125 (0x007D) |

**Response PDU**

| Field | Size | Value |
| --- | --- | --- |
| Function code | 1 byte | `0x03` |
| Byte count | 1 byte | $2 \times$ quantity |
| Register values | $2N$ bytes | Big-endian words |

**Example**

Read 3 registers starting at address 107 (0x006B).

```plaintext
Request PDU:  03 00 6B 00 03
Response PDU: 03 06 02 2B 00 00 00 64
```

Registers 107, 108, 109 contain 555, 0, and 100.

#### FC 04: Read Input Registers

Same structure as FC 03, targeting the read-only input registers table. Quantity range is 1–125.

```plaintext
Request PDU:  04 00 08 00 01
Response PDU: 04 02 00 0A
```

The single register at address 8 contains 10.

#### FC 05: Write Single Coil

Forces one coil ON or OFF. The value field must be exactly `0xFF00` (ON) or `0x0000` (OFF); any other value yields exception 03.

```plaintext
Request PDU:  05 00 AC FF 00
Response PDU: 05 00 AC FF 00     (echo of the request)
```

#### FC 06: Write Single Register

Writes one 16-bit value to a holding register. The normal response echoes the request.

```plaintext
Request PDU:  06 00 01 00 03
Response PDU: 06 00 01 00 03
```

#### FC 15 (0x0F): Write Multiple Coils

Writes 1 to 1968 (0x07B0) consecutive coils. Bits are packed LSB first, eight per byte.

**Request PDU**

| Field | Size | Value |
| --- | --- | --- |
| Function code | 1 byte | `0x0F` |
| Starting address | 2 bytes | 0x0000–0xFFFF |
| Quantity of outputs | 2 bytes | 1–1968 |
| Byte count | 1 byte | $\lceil \text{quantity}/8 \rceil$ |
| Output values | N bytes | Packed bits |

**Response PDU:** function code, starting address, quantity of outputs written.

**Example**

Write 10 coils starting at address 19 with the pattern `CD 01`.

```plaintext
Request PDU:  0F 00 13 00 0A 02 CD 01
Response PDU: 0F 00 13 00 0A
```

#### FC 16 (0x10): Write Multiple Registers

Writes 1 to 123 (0x007B) consecutive holding registers.

**Request PDU**

| Field | Size | Value |
| --- | --- | --- |
| Function code | 1 byte | `0x10` |
| Starting address | 2 bytes | 0x0000–0xFFFF |
| Quantity of registers | 2 bytes | 1–123 |
| Byte count | 1 byte | $2 \times$ quantity |
| Register values | $2N$ bytes | Big-endian words |

**Response PDU:** function code, starting address, quantity of registers.

**Example**

Write 10 and 258 to registers 1 and 2.

```plaintext
Request PDU:  10 00 01 00 02 04 00 0A 01 02
Response PDU: 10 00 01 00 02
```

#### FC 22 (0x16): Mask Write Register

Modifies individual bits of one holding register in a single transaction, using an AND mask and an OR mask:

$$\text{Result} = (\text{Current} \wedge \text{AND\_Mask}) \vee (\text{OR\_Mask} \wedge \neg\text{AND\_Mask})$$

**Example**

Current = `0x0012`, AND_Mask = `0x00F2`, OR_Mask = `0x0025`:

$$\text{Result} = (0x12 \wedge 0xF2) \vee (0x25 \wedge \neg 0xF2) = 0x12 \vee 0x05 = 0x17$$

```plaintext
Request PDU:  16 00 04 00 F2 00 25
Response PDU: 16 00 04 00 F2 00 25     (echo)
```

Setting the OR mask bits where the AND mask bits are 0 sets specific bits; clearing AND mask bits clears them. Whether the read-modify-write is atomic with respect to the device's internal logic depends on the implementation.

#### FC 23 (0x17): Read/Write Multiple Registers

Performs a write followed by a read in one transaction. The write is executed **before** the read.

| Field | Size | Range |
| --- | --- | --- |
| Read starting address | 2 bytes | 0x0000–0xFFFF |
| Quantity to read | 2 bytes | 1–125 |
| Write starting address | 2 bytes | 0x0000–0xFFFF |
| Quantity to write | 2 bytes | 1–121 |
| Write byte count | 1 byte | $2 \times$ quantity to write |
| Write values | $2N$ bytes | Big-endian words |

The response contains the byte count and the register values read. It reduces round trips for command-and-feedback exchanges.

#### FC 24 (0x18): Read FIFO Queue

Reads the contents of a First-In-First-Out queue of holding registers at a given pointer address. The response returns the byte count, FIFO count (up to 31 registers), and the queued values. Support is rare.

### File Record Functions

#### FC 20 (0x14) and FC 21 (0x15)

Read and write file records, addressed by file number (1–0xFFFF), record number (0–0x270F, i.e. 9999), and record length. Each request contains one or more sub-requests with reference type `0x06`. Records are organized as 16-bit registers within numbered files, primarily used on Modicon controllers for extended memory.

```plaintext
Request PDU (FC 20): 14 0E 06 00 04 00 01 00 02 06 00 03 00 09 00 02
```

The byte count `0x0E` = 14 covers two 7-byte sub-requests. Support is limited and device specific.

### Serial-Line-Only Functions

These functions rely on the serial line environment and are typically not supported by Modbus TCP servers.

#### FC 07: Read Exception Status

Returns 8 bits of device-defined exception status (one byte). The meaning of each bit is vendor specific, such as alarm flags or output states.

```plaintext
Request PDU:  07
Response PDU: 07 6D
```

#### FC 08: Diagnostics

Uses a 2-byte sub-function code followed by 2 bytes of data.

| Sub-function | Name | Purpose |
| --- | --- | --- |
| 0x0000 | Return Query Data | Loopback: the server echoes the data sent to it |
| 0x0001 | Restart Communications Option | Re-initializes the port and can clear the listen-only mode |
| 0x0002 | Return Diagnostic Register | Returns a 16-bit diagnostic register |
| 0x0003 | Change ASCII Input Delimiter | Changes the end-of-frame character in ASCII mode |
| 0x0004 | Force Listen Only Mode | Server stops responding |
| 0x000A | Clear Counters and Diagnostic Register | Resets counters |
| 0x000B | Return Bus Message Count | Number of messages detected on the bus |
| 0x000C | Return Bus Communication Error Count | CRC error count |
| 0x000D | Return Bus Exception Error Count | Exception responses returned |
| 0x000E | Return Server Message Count | Messages addressed to this server |
| 0x000F | Return Server No Response Count | Messages with no response sent |
| 0x0010 | Return Server NAK Count | NAK exceptions returned |
| 0x0011 | Return Server Busy Count | Busy exceptions returned |
| 0x0012 | Return Bus Character Overrun Count | Overrun errors |
| 0x0014 | Clear Overrun Counter and Flag | Resets overrun state |

**Example: Loopback Test**

```plaintext
Request PDU:  08 00 00 A5 37
Response PDU: 08 00 00 A5 37
```

The response must echo the sent data. Loopback is a quick check of link integrity and wiring.

#### FC 11 (0x0B): Get Comm Event Counter

Returns a status word and an event count. The count increments for each successfully completed message and is not incremented for exception responses, poll commands, or the counter query itself.

#### FC 12 (0x0C): Get Comm Event Log

Returns the status word, event count, message count, and a log of up to 64 event bytes, listed newest first.

#### FC 17 (0x11): Report Server ID

Returns a device-specific identification block: a server ID, a run indicator status (`0x00` = OFF, `0xFF` = ON), and optional additional data. The format is vendor defined.

### FC 43: Encapsulated Interface Transport

Function code 43 is a container for Modbus Encapsulated Interface (MEI) types, selected by a one-byte MEI type.

| MEI Type | Purpose |
| --- | --- |
| 0x0D (13) | CANopen General Reference Request and Response PDU |
| 0x0E (14) | Read Device Identification |

#### FC 43 / MEI 14: Read Device Identification

Reads identification strings from a device, using a Read Device ID code to choose the category.

| Read Device ID Code | Access |
| --- | --- |
| 01 | Basic stream access (mandatory objects) |
| 02 | Regular stream access (mandatory plus optional objects) |
| 03 | Extended stream access (includes private objects) |
| 04 | Individual access to one specified object |

| Object ID | Name | Category |
| --- | --- | --- |
| 0x00 | VendorName | Basic (mandatory) |
| 0x01 | ProductCode | Basic (mandatory) |
| 0x02 | MajorMinorRevision | Basic (mandatory) |
| 0x03 | VendorUrl | Regular (optional) |
| 0x04 | ProductName | Regular (optional) |
| 0x05 | ModelName | Regular (optional) |
| 0x06 | UserApplicationName | Regular (optional) |
| 0x80–0xFF | Private objects | Extended (device specific) |

**Example**

```plaintext
Request PDU:  2B 0E 01 00
Response PDU: 2B 0E 01 01 00 00 03 00 06 "Vendor" 01 07 "PC-1234" 02 04 "V1.0"
```

Field order in the response: MEI type, Read Device ID code, conformity level, More Follows flag, next object ID, number of objects, then each object as ID, length, and value. The strings are shown quoted here for readability; they are transmitted as ASCII bytes.

### Exception Responses

When a server receives a valid frame but cannot perform the request, it replies with the request function code plus `0x80` and a one-byte exception code.

$$FC_{exception} = FC_{request} + \text{0x80}$$

| Code | Name | Meaning |
| --- | --- | --- |
| 01 | Illegal Function | Function code not supported or not allowed in the current state |
| 02 | Illegal Data Address | Start address, or start plus quantity, is outside the valid range |
| 03 | Illegal Data Value | Quantity or value in the data field is not allowed |
| 04 | Server Device Failure | Unrecoverable error while performing the action |
| 05 | Acknowledge | Request accepted, long processing time; client should poll for completion |
| 06 | Server Device Busy | Server busy with a long-duration command; retry later |
| 07 | Negative Acknowledge | Program function cannot be performed (used with FC 13/14 on some devices) |
| 08 | Memory Parity Error | Parity error detected in extended memory (FC 20/21) |
| 0A | Gateway Path Unavailable | Gateway could not allocate a path |
| 0B | Gateway Target Device Failed to Respond | No response from the target behind the gateway |

**Example**

```plaintext
Request PDU:  03 FF FF 00 01
Response PDU: 83 02
```

The response `0x83` is FC 03 with bit 7 set; `0x02` means Illegal Data Address.

**Client Handling Logic**

```python
def is_exception(resp_pdu: bytes) -> bool:
    return bool(resp_pdu[0] & 0x80)

def exception_code(resp_pdu: bytes) -> int:
    return resp_pdu[1]

def original_fc(resp_pdu: bytes) -> int:
    return resp_pdu[0] & 0x7F
```

### Quantity and Size Limits

The limits follow from the 253-byte PDU maximum.

| Function | Max Quantity | Derivation |
| --- | --- | --- |
| FC 01, 02 | 2000 bits | Response: 1 + 1 + 250 bytes = 252 bytes |
| FC 03, 04 | 125 registers | Response: 1 + 1 + 250 bytes = 252 bytes |
| FC 15 | 1968 bits | Request: 1 + 2 + 2 + 1 + 246 = 252 bytes |
| FC 16 | 123 registers | Request: 1 + 2 + 2 + 1 + 246 = 252 bytes |
| FC 23 | 125 read / 121 write | Write request: 1 + 2 + 2 + 2 + 2 + 1 + 242 = 252 bytes |

$$N_{reg,read} \le \left\lfloor \frac{253 - 2}{2} \right\rfloor = 125, \qquad N_{reg,write} \le \left\lfloor \frac{253 - 6}{2} \right\rfloor = 123$$

Exceeding a limit returns exception 03. Some devices set lower practical limits than the specification; the device manual is authoritative.

### Function Code Selection Guidance

| Task | Recommended Function |
| --- | --- |
| Read status flags or digital outputs | FC 01 (coils) or FC 02 (discrete inputs) |
| Read analog measurements | FC 04, or FC 03 where the vendor exposes them in holding registers |
| Read setpoints and configuration | FC 03 |
| Turn one output on or off | FC 05 |
| Write one setpoint | FC 06 |
| Write a block of setpoints atomically in one request | FC 16 |
| Change a single bit of a register | FC 22 |
| Send a command and read feedback in one round trip | FC 23 |
| Identify a device | FC 43 / MEI 14 |
| Link test on a serial line | FC 08 sub-function 0x0000 |

FC 06 and FC 16 are widely preferred for writes because a few devices do not implement FC 05, FC 15, FC 22, or FC 23. Vendors that do not implement FC 05 sometimes map coils onto holding registers for writing.

### Python Example: Building PDUs

```python
import struct

def read_holding(start: int, qty: int) -> bytes:
    if not 1 <= qty <= 125:
        raise ValueError("quantity out of range")
    return struct.pack(">BHH", 0x03, start, qty)

def write_single_coil(addr: int, on: bool) -> bytes:
    return struct.pack(">BHH", 0x05, addr, 0xFF00 if on else 0x0000)

def write_multiple_registers(start: int, values: list[int]) -> bytes:
    n = len(values)
    if not 1 <= n <= 123:
        raise ValueError("quantity out of range")
    body = b"".join(struct.pack(">H", v) for v in values)
    return struct.pack(">BHHB", 0x10, start, n, 2 * n) + body

def mask_write(addr: int, and_mask: int, or_mask: int) -> bytes:
    return struct.pack(">BHHH", 0x16, addr, and_mask, or_mask)

print(read_holding(107, 3).hex(" "))
print(write_single_coil(172, True).hex(" "))
print(write_multiple_registers(1, [10, 258]).hex(" "))
print(mask_write(4, 0x00F2, 0x0025).hex(" "))
```

**Output**

```plaintext
03 00 6b 00 03
05 00 ac ff 00
10 00 01 00 02 04 00 0a 01 02
16 00 04 00 f2 00 25
```

### User-Defined Function Codes

Vendors can implement functions in the ranges 65–72 and 100–110 for proprietary operations such as firmware update, bulk data transfer, or special configuration. The specification prescribes nothing about their format beyond the leading function code byte, so:

- The same code may mean different things on different vendors' devices.
- Generic clients cannot interpret them; vendor tools or documentation are required.
- Gateways and firewalls may block or mishandle unknown codes.
- Frames must still respect the 253-byte PDU limit and be self-delimiting within the transport (length-based on TCP, timing-based on RTU).

### Security and Safety Considerations

Because Modbus has no authentication, any client that reaches a server can issue any function it supports.

- Write functions (05, 06, 15, 16, 22, 23, 21) and diagnostic functions (08, especially Force Listen Only Mode and Restart Communications) can disrupt or manipulate a process.
- Industrial firewalls and deep-packet inspection devices can whitelist read functions and block write or diagnostic codes from untrusted sources.
- Unexpected function codes, scanning of Unit IDs, or Read Device Identification sweeps are common reconnaissance indicators.
- Servers should validate every field (address range, quantity, byte count consistency) before acting on it, and return the correct exception rather than ignoring bad requests.
- Modbus/TCP Security (TLS) adds encryption and role-based authorization for function codes where supported.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Exception 01 | Function unsupported by the device or by its current mode | Check the device's supported function list; try an equivalent (for example FC 03 instead of FC 04) |
| Exception 02 | Address outside the map or an off-by-one convention error | Verify PDU versus reference addressing; shrink the block |
| Exception 03 | Quantity above the limit, bad coil value, or inconsistent byte count | Reduce the quantity; use `0xFF00` for a coil ON |
| Exception 04 | Write to a protected register or internal fault | Check device state and write protection |
| Exception 06 | Device busy | Retry after a delay |
| Exception 0A / 0B | Gateway routing or target device failure | Check the serial side wiring, address, and gateway timeout |
| FC 08 fails on TCP | Serial-only function | Use TCP-level tools such as ping or a normal read |
| Response function code differs from request | Exception response, or mismatched transaction | Check bit 7 of the response code; match the Transaction ID on TCP |
| Read succeeds with FC 03 but not FC 04 | Device maps measurements to holding registers | Consult the register map |

A protocol analyzer such as Wireshark (`modbus` filter) decodes function codes and exception responses and is the fastest way to confirm what was actually sent.

**Conclusion**

Modbus function codes form a compact, byte-sized command vocabulary. The most common ones (FC 01–06, 15, 16) cover nearly all data access, while FC 22, 23, and 43/14 add bit-level writes, combined transactions, and device identification, and FC 07, 08, 11, 12, and 17 provide serial-line diagnostics. The code also determines the target table, the request and response layout, and the quantity limits that follow from the 253-byte PDU. Exception responses use the request code with bit 7 set, followed by a one-byte exception code. Because support for optional and user-defined functions varies widely between devices and vendors, the device documentation should always be consulted, and write and diagnostic functions should be restricted with network controls.

**Related Topics**

- Modbus Exception Responses and Error Handling
- Modbus Data Model (Coils, Discrete Inputs, Input Registers, Holding Registers)
- Modbus RTU Frame Structure and Timing
- Modbus ASCII Frame Structure
- Modbus TCP Frame Structure and MBAP Header
- Modbus Serial Diagnostics (FC 08) and Counters
- Modbus Device Identification (FC 43 / MEI 14)
- User-Defined Function Codes and Vendor Extensions
- Deep Packet Inspection and Function Code Filtering
- Modbus Client Polling Strategies
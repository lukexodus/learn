## Modbus Function Codes


### Overview

A Modbus **function code** is the first byte of every **Protocol Data Unit (PDU)**. It tells the server which action to perform: read a table, write a table, run diagnostics, access file records, and so on. The PDU is the transport-independent core of Modbus: it is wrapped with an address and CRC (serial RTU), an address and LRC (serial ASCII), or the 7-byte MBAP header (Modbus TCP). Function codes operate on the Modbus data model of four tables: **coils** (1-bit, read/write), **discrete inputs** (1-bit, read-only), **input registers** (16-bit, read-only), and **holding registers** (16-bit, read/write). All multi-byte fields in PDUs are **big-endian**.

**Key Points**

- Valid function codes are **1–127**. The high bit (0x80) is reserved to flag **exception responses**.
- The code space is split into **public** codes (standardized, unique), **user-defined** codes (65–72 and 100–110, vendor-specific), and **reserved** codes (legacy use).
- The most-used codes are 01, 02, 03, 04 (reads), 05, 06, 15, 16 (writes), and 43/14 (device identification).
- A successful response repeats the request's function code. An error response carries **function code + 0x80** followed by a one-byte **exception code**.
- Quantity limits (125 registers per read, 123 per write, 2000 bits per read) all derive from the **253-byte PDU limit**.
- Several codes (07, 08, 11, 12, 17) are defined for **serial line** devices only.

---

### Function Code Space

| Category | Ranges | Meaning |
| --- | --- | --- |
| Public | 1–64, 73–99, 111–127 | Well defined, validated by the Modbus Organization, publicly documented, unique |
| User-defined | 65–72, 100–110 | Free for vendor-specific functions. Not guaranteed unique across vendors |
| Reserved | Some public-range codes (for example 9, 10, 13, 14, 41, 42, 90, 91, 125, 126, 127, plus some Diagnostics sub-functions) | Used by legacy products. Avoid in new designs |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>(svg_diagram) Modbus Function Code Ranges</title>
<rect x="0" y="0" width="800" height="260" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">(svg_diagram) Modbus Function Code Ranges</text>
<rect x="50" y="60" width="353" height="60" fill="#dcfce7" stroke="#15803d" />
<text x="226" y="86" text-anchor="middle" font-weight="bold" fill="#111111">Public</text>
<text x="226" y="106" text-anchor="middle" fill="#111111">1 to 64</text>
<rect x="403" y="60" width="44" height="60" fill="#fef9c3" stroke="#a16207" />
<text x="425" y="86" text-anchor="middle" font-weight="bold" fill="#111111">User</text>
<text x="425" y="106" text-anchor="middle" fill="#111111">65-72</text>
<rect x="447" y="60" width="149" height="60" fill="#dcfce7" stroke="#15803d" />
<text x="521" y="86" text-anchor="middle" font-weight="bold" fill="#111111">Public</text>
<text x="521" y="106" text-anchor="middle" fill="#111111">73 to 99</text>
<rect x="596" y="60" width="60" height="60" fill="#fef9c3" stroke="#a16207" />
<text x="626" y="86" text-anchor="middle" font-weight="bold" fill="#111111">User</text>
<text x="626" y="106" text-anchor="middle" fill="#111111">100-110</text>
<rect x="656" y="60" width="94" height="60" fill="#dcfce7" stroke="#15803d" />
<text x="703" y="86" text-anchor="middle" font-weight="bold" fill="#111111">Public</text>
<text x="703" y="106" text-anchor="middle" fill="#111111">111-127</text>
<text x="50" y="142" text-anchor="middle" fill="#444444">1</text>
<text x="403" y="142" text-anchor="middle" fill="#444444">65</text>
<text x="447" y="142" text-anchor="middle" fill="#444444">73</text>
<text x="596" y="142" text-anchor="middle" fill="#444444">100</text>
<text x="656" y="142" text-anchor="middle" fill="#444444">111</text>
<text x="750" y="142" text-anchor="middle" fill="#444444">127</text>
<rect x="20" y="160" width="760" height="84" fill="#f3f4f6" stroke="#6b7280" />
<text x="400" y="184" text-anchor="middle" font-weight="bold" fill="#111111">Response conventions</text>
<text x="400" y="206" text-anchor="middle" fill="#111111">Normal response: same function code as the request</text>
<text x="400" y="224" text-anchor="middle" fill="#111111">Exception response: function code + 0x80 (for example 0x03 becomes 0x83), then 1 exception code byte</text>
</svg>

---

### Request/Response Structure and Exceptions

A transaction is one request PDU and one response PDU. The response is one of:

| Response Type | PDU Layout |
| --- | --- |
| Normal | `Function Code (same as request) |
| Exception | `Function Code + 0x80 |

#### Typical Server Validation Sequence

```mermaid
flowchart TD
    A["Request PDU received"] --> B{"Function code supported?"}
    B -->|No| E1["Exception 0x01<br/>Illegal Function"]
    B -->|Yes| C{"Quantity / value fields valid?"}
    C -->|No| E3["Exception 0x03<br/>Illegal Data Value"]
    C -->|Yes| D{"Whole address range implemented?"}
    D -->|No| E2["Exception 0x02<br/>Illegal Data Address"]
    D -->|Yes| F{"Execution succeeds?"}
    F -->|No| E4["Exception 0x04<br/>Server Device Failure"]
    F -->|Yes| G["Normal response"]
```

The order in which devices test the data value and the data address is not uniform, so a bad quantity combined with a bad address may yield 0x02 or 0x03 depending on the device [Inference: implementation-specific].

#### Exception Codes

| Code | Name | Meaning |
| --- | --- | --- |
| 0x01 | Illegal Function | Function code unsupported, or not allowed in the server's current state |
| 0x02 | Illegal Data Address | Address, or address plus quantity, outside the implemented range |
| 0x03 | Illegal Data Value | Quantity, byte count, or value field not acceptable |
| 0x04 | Server Device Failure | Unrecoverable error while performing the action |
| 0x05 | Acknowledge | Request accepted, long processing time. Client should poll to learn completion |
| 0x06 | Server Device Busy | Server busy with a long-duration command. Client should retry later |
| 0x08 | Memory Parity Error | Parity error found in extended memory (file record access: FC 20, 21) |
| 0x0A | Gateway Path Unavailable | Gateway cannot route to the target (misconfiguration or overload) |
| 0x0B | Gateway Target Device Failed To Respond | No response from the device behind the gateway |

A code 0x07 (Negative Acknowledge) appears in legacy Modicon documents for programming functions. It is not part of the commonly implemented set.

---

### Function Code Catalog

| Dec | Hex | Name | Table / Target | Serial only? |
| --- | --- | --- | --- | --- |
| 01 | 0x01 | Read Coils | Coils | No |
| 02 | 0x02 | Read Discrete Inputs | Discrete inputs | No |
| 03 | 0x03 | Read Holding Registers | Holding registers | No |
| 04 | 0x04 | Read Input Registers | Input registers | No |
| 05 | 0x05 | Write Single Coil | Coils | No |
| 06 | 0x06 | Write Single Register | Holding registers | No |
| 07 | 0x07 | Read Exception Status | Device-defined 8 outputs | Yes |
| 08 | 0x08 | Diagnostics | Diagnostic counters and tests | Yes |
| 11 | 0x0B | Get Comm Event Counter | Communication event counter | Yes |
| 12 | 0x0C | Get Comm Event Log | Communication event log | Yes |
| 15 | 0x0F | Write Multiple Coils | Coils | No |
| 16 | 0x10 | Write Multiple Registers | Holding registers | No |
| 17 | 0x11 | Report Server ID | Device identification and run status | Yes |
| 20 | 0x14 | Read File Record | File records | No |
| 21 | 0x15 | Write File Record | File records | No |
| 22 | 0x16 | Mask Write Register | Holding registers | No |
| 23 | 0x17 | Read/Write Multiple Registers | Holding registers | No |
| 24 | 0x18 | Read FIFO Queue | FIFO queue | No |
| 43 | 0x2B | Encapsulated Interface Transport | MEI types (0x0E device identification, 0x0D CANopen) | No |

Codes marked "serial only" are defined for the serial line profile. Some Modbus TCP devices implement them anyway, but they are not defined for TCP in the standard [Inference: support varies by vendor].

---

### Reading and Writing Bits

#### FC 01 and FC 02: Read Coils / Read Discrete Inputs

|  | Field | Size | Value |
| --- | --- | --- | --- |
| Request | Function code | 1 | 0x01 or 0x02 |
|  | Starting address | 2 | 0x0000–0xFFFF |
|  | Quantity | 2 | 1–2000 (0x07D0) |
| Response | Function code | 1 | Echo |
|  | Byte count | 1 | $\lceil N/8 \rceil$ |
|  | Status bytes | $\lceil N/8 \rceil$ | Bits packed **LSB first**: the first requested bit is bit 0 of the first byte. Unused high bits of the last byte are zero |

#### FC 05: Write Single Coil

Request fields: function code (0x05), output address (2), output value (2). The value must be **0xFF00 (ON)** or **0x0000 (OFF)**. Any other value is rejected with exception 0x03. The response echoes the request.

#### FC 15: Write Multiple Coils

Request: function code (0x0F), starting address (2), quantity (2, 1–1968 = 0x07B0), byte count (1, $\lceil N/8 \rceil$), coil values ($\lceil N/8 \rceil$ bytes, packed LSB first). Response: function code, starting address, quantity.

---

### Reading and Writing Registers

#### FC 03 and FC 04: Read Holding Registers / Read Input Registers

|  | Field | Size | Value |
| --- | --- | --- | --- |
| Request | Function code | 1 | 0x03 or 0x04 |
|  | Starting address | 2 | 0x0000–0xFFFF |
|  | Quantity of registers | 2 | 1–125 (0x7D) |
| Response | Function code | 1 | Echo |
|  | Byte count | 1 | $2N$ |
|  | Register values | $2N$ | Big-endian, one 16-bit word per register |

#### FC 06: Write Single Register

Request: function code (0x06), register address (2), register value (2). The response echoes the request.

#### FC 16: Write Multiple Registers

Request: function code (0x10), starting address (2), quantity (2, 1–123 = 0x7B), byte count (1, equal to $2N$), values ($2N$ bytes). Response: function code, starting address, quantity.

#### FC 22: Mask Write Register

Modifies selected bits of one holding register without a client-side read-modify-write. Request: function code (0x16), reference address (2), AND mask (2), OR mask (2). The server computes:

$$\text{Result} = (\text{Current} \wedge \text{AND\_Mask}) \vee (\text{OR\_Mask} \wedge \neg\text{AND\_Mask})$$

The response echoes the request. Example: current value 0x0012, AND mask 0x00F2, OR mask 0x0025 gives $0\text{x}12 \vee 0\text{x}05 = 0\text{x}17$. To set bit $n$, use AND mask with bit $n$ cleared... more precisely: set bit $n$ with $\text{OR} = 1 \ll n$ and $\text{AND} = \text{0xFFFF} \wedge \neg(1 \ll n)$. To clear bit $n$, use $\text{OR} = 0$ and $\text{AND} = \text{0xFFFF} \wedge \neg(1 \ll n)$.

#### FC 23: Read/Write Multiple Registers

Combines a write and a read in one transaction:

| Field | Size | Value |
| --- | --- | --- |
| Function code | 1 | 0x17 |
| Read starting address | 2 |  |
| Quantity to read | 2 | 1–125 |
| Write starting address | 2 |  |
| Quantity to write | 2 | 1–121 (0x79) |
| Write byte count | 1 | $2 \times$ write quantity |
| Write values | $2N_w$ |  |

The server performs the **write first, then the read**. The response contains function code (0x17), byte count ($2N_r$), and the read register values. If the read range overlaps the write range, the response reflects the newly written values.

---

### Diagnostic and Serial-Line Functions

| FC | Request | Response |
| --- | --- | --- |
| 07 Read Exception Status | Function code only | Function code + 1 byte of device-defined exception status outputs |
| 08 Diagnostics | Function code, sub-function (2), data (2) | Function code, sub-function, data (echo or counter value) |
| 11 Get Comm Event Counter | Function code only | Function code, status (2: 0x0000 ready, 0xFFFF busy), event count (2) |
| 12 Get Comm Event Log | Function code only | Function code, byte count, status (2), event count (2), message count (2), event bytes (up to 64) |
| 17 Report Server ID | Function code only | Function code, byte count, server ID (device-specific), run indicator (0x00 OFF, 0xFF ON), optional additional data |

#### FC 08 Diagnostic Sub-Functions

| Sub-function | Name | Purpose |
| --- | --- | --- |
| 0x0000 | Return Query Data | Loopback: the server echoes the data field |
| 0x0001 | Restart Communications Option | Reinitialize the communications port, clear counters, leave listen-only mode |
| 0x0002 | Return Diagnostic Register | Read the 16-bit diagnostic register |
| 0x0003 | Change ASCII Input Delimiter | Change the end-of-frame character in ASCII mode |
| 0x0004 | Force Listen Only Mode | Server stops responding until restarted |
| 0x000A | Clear Counters and Diagnostic Register | Reset all counters |
| 0x000B | Return Bus Message Count | Messages detected on the bus |
| 0x000C | Return Bus Communication Error Count | CRC or other errors detected |
| 0x000D | Return Bus Exception Error Count | Exception responses returned |
| 0x000E | Return Server Message Count | Messages addressed to this server |
| 0x000F | Return Server No Response Count | Requests received with no response sent |
| 0x0010 | Return Server NAK Count | Negative acknowledge responses |
| 0x0011 | Return Server Busy Count | Busy responses |
| 0x0012 | Return Bus Character Overrun Count | Overrun errors |
| 0x0014 | Clear Overrun Counter and Flag | Reset overrun status |

---

### File Records, FIFO, and Encapsulated Interface

#### FC 20 and FC 21: Read / Write File Record

File records are addressed by **file number** (1–0xFFFF) and **record number** (0x0000–0x270F), each record being a sequence of 16-bit registers. A request contains one or more sub-requests.

| Field (per sub-request) | Size | Value |
| --- | --- | --- |
| Reference type | 1 | 0x06 (the only defined value) |
| File number | 2 | 1–0xFFFF |
| Record number | 2 | 0x0000–0x270F |
| Record length (registers) | 2 | Number of registers |
| Record data (FC 21 only) | $2 \times$ length |  |

Both requests start with the function code and a byte count. Requests and responses are limited by the 253-byte PDU size. Errors in the file area may produce exception 0x08 (memory parity error).

#### FC 24: Read FIFO Queue

Request: function code (0x18), FIFO pointer address (2). Response: function code, byte count (2), FIFO count (2), up to **31** register values. A FIFO count above 31 is invalid and yields exception 0x03.

#### FC 43: Encapsulated Interface Transport

FC 43 (0x2B) carries a **MEI (Modbus Encapsulated Interface) Type** byte that selects the sub-protocol.

| MEI Type | Purpose |
| --- | --- |
| 0x0E | **Read Device Identification** |
| 0x0D | CANopen General Reference command |

**Read Device Identification (FC 43 / MEI 0x0E)**

Request: `2B 0E <Read Device ID code> <Object ID>`.

| Read Device ID code | Access |
| --- | --- |
| 0x01 | Basic: stream access to the basic objects |
| 0x02 | Regular: stream access to basic and regular objects |
| 0x03 | Extended: stream access including private objects |
| 0x04 | Specific: individual access to one object |

| Object ID | Name | Category |
| --- | --- | --- |
| 0x00 | VendorName | Basic (mandatory) |
| 0x01 | ProductCode | Basic (mandatory) |
| 0x02 | MajorMinorRevision | Basic (mandatory) |
| 0x03 | VendorUrl | Regular (optional) |
| 0x04 | ProductName | Regular (optional) |
| 0x05 | ModelName | Regular (optional) |
| 0x06 | UserApplicationName | Regular (optional) |
| 0x80–0xFF | Private objects | Extended (device-defined) |

Response layout: `2B 0E <code> <Conformity level> <More follows> <Next object ID> <Number of objects>` followed by repeated `<Object ID> <Object length> <Object value>` entries. When "More follows" is 0xFF, the client repeats the request starting at "Next object ID" to continue the stream.

---

### Limits Derived from the PDU Size

The maximum PDU is 253 bytes (256 minus the address byte and two CRC bytes of the serial ADU). Each quantity limit is the largest value that keeps the request or response within that size:

| Function | Constraint | Limit |
| --- | --- | --- |
| FC 03 / 04 response | $1 + 1 + 2N \le 253$ | $N \le 125$ |
| FC 16 request | $1 + 2 + 2 + 1 + 2N \le 253$ | $N \le 123$ |
| FC 23 write | $1 + 2 + 2 + 2 + 2 + 1 + 2N_w \le 253$ | $N_w \le 121$ |
| FC 01 / 02 response | $1 + 1 + \lceil N/8 \rceil \le 253$ | Arithmetic allows 2008, specification caps at **2000** |
| FC 15 request | $1 + 2 + 2 + 1 + \lceil N/8 \rceil \le 253$ | Arithmetic allows 1976, specification caps at **1968** |

A request violating these limits is answered with exception 0x03. Many devices implement **tighter** limits than the specification, so confirm in the device manual.

---

### Selecting Function Codes

| Task | Recommended Function | Notes |
| --- | --- | --- |
| Read many registers | FC 03 / 04 block read | One transaction is far cheaper than many single reads |
| Read many bits | FC 01 / 02 | Up to 2000 bits per request |
| Write one register | FC 06 (or FC 16 with quantity 1) | Some devices support only one of the two |
| Write several registers | FC 16 | Atomic application of the whole block is **not guaranteed by the protocol** |
| Change individual bits in a register | FC 22 | Avoids the race of client-side read-modify-write |
| Write then read in one round trip | FC 23 | Reduces latency for command/response register pairs |
| Switch an output | FC 05 | Use 0xFF00, not 0x0001 |
| Identify the device | FC 43 / 14 | Vendor, product code, revision |
| Communication health on serial links | FC 08 counters | Serial devices only |

Practical guidance:

- Most simple devices implement only a subset (commonly 03, 04, 06, 16, sometimes 01, 02, 05, 15). Consult the device's function code list.
- Legacy "conformance class" groupings exist: roughly Class 0 (FC 03 and 16), Class 1 (adds 01, 02, 04, 05, 06, 07), Class 2 (adds 15, 20, 21, 22, 23, 24) [Unverified: verify against current documentation].
- Broadcast (serial address 0) is meaningful only for **write** functions, and the server returns **no response**.
- **User-defined codes** (65–72, 100–110) allow vendor extensions, but a generic client cannot interpret them. Document the PDU layout, and expect different vendors to reuse the same number for different purposes.

---

### Reference Implementation

**Example: A PDU processor covering the main function codes, with exceptions**

```python
import struct

ILLEGAL_FUNCTION, ILLEGAL_ADDRESS, ILLEGAL_VALUE = 0x01, 0x02, 0x03

class ModbusException(Exception):
    def __init__(self, code):
        self.code = code

def pack_bits(bits):
    out = bytearray((len(bits) + 7) // 8)
    for i, b in enumerate(bits):
        if b:
            out[i // 8] |= 1 << (i % 8)                 # first bit -> LSB of first byte
    return bytes(out)

def unpack_bits(data, qty):
    return [(data[i // 8] >> (i % 8)) & 1 for i in range(qty)]

class Server:
    def __init__(self, size=200):
        self.coils = [0] * size
        self.discrete = [0] * size
        self.holding = [0] * size
        self.input = [0] * size
        self.device_id = {0x00: b"Acme", 0x01: b"XP-100", 0x02: b"V1.2"}

    def _rng(self, table, start, qty, lo, hi):
        if not lo <= qty <= hi:
            raise ModbusException(ILLEGAL_VALUE)
        if start + qty > len(table):
            raise ModbusException(ILLEGAL_ADDRESS)

    def handle(self, pdu: bytes) -> bytes:
        fc = pdu[0]
        try:
            return self._dispatch(fc, pdu)
        except ModbusException as e:
            return bytes([fc | 0x80, e.code])           # exception response
        except (struct.error, IndexError):
            return bytes([fc | 0x80, ILLEGAL_VALUE])

    def _dispatch(self, fc, pdu):
        if fc in (0x01, 0x02):
            start, qty = struct.unpack(">HH", pdu[1:5])
            table = self.coils if fc == 1 else self.discrete
            self._rng(table, start, qty, 1, 2000)
            data = pack_bits(table[start:start + qty])
            return bytes([fc, len(data)]) + data
        if fc in (0x03, 0x04):
            start, qty = struct.unpack(">HH", pdu[1:5])
            table = self.holding if fc == 3 else self.input
            self._rng(table, start, qty, 1, 125)
            return bytes([fc, 2 * qty]) + struct.pack(f">{qty}H", *table[start:start + qty])
        if fc == 0x05:
            addr, val = struct.unpack(">HH", pdu[1:5])
            if val not in (0x0000, 0xFF00): raise ModbusException(ILLEGAL_VALUE)
            self._rng(self.coils, addr, 1, 1, 1)
            self.coils[addr] = int(val == 0xFF00)
            return pdu[:5]
        if fc == 0x06:
            addr, val = struct.unpack(">HH", pdu[1:5])
            self._rng(self.holding, addr, 1, 1, 1)
            self.holding[addr] = val
            return pdu[:5]
        if fc == 0x08:
            sub, data = struct.unpack(">HH", pdu[1:5])
            if sub == 0x0000:
                return pdu[:5]                          # Return Query Data: echo
            raise ModbusException(ILLEGAL_VALUE)
        if fc == 0x0F:
            start, qty, bc = struct.unpack(">HHB", pdu[1:6])
            if bc != (qty + 7) // 8 or len(pdu) != 6 + bc: raise ModbusException(ILLEGAL_VALUE)
            self._rng(self.coils, start, qty, 1, 1968)
            self.coils[start:start + qty] = unpack_bits(pdu[6:], qty)
            return pdu[:5]
        if fc == 0x10:
            start, qty, bc = struct.unpack(">HHB", pdu[1:6])
            if bc != 2 * qty or len(pdu) != 6 + bc: raise ModbusException(ILLEGAL_VALUE)
            self._rng(self.holding, start, qty, 1, 123)
            self.holding[start:start + qty] = struct.unpack(f">{qty}H", pdu[6:])
            return pdu[:5]
        if fc == 0x16:
            addr, and_m, or_m = struct.unpack(">HHH", pdu[1:7])
            self._rng(self.holding, addr, 1, 1, 1)
            cur = self.holding[addr]
            self.holding[addr] = (cur & and_m) | (or_m & ~and_m & 0xFFFF)
            return pdu[:7]
        if fc == 0x17:
            rs, rq, ws, wq, bc = struct.unpack(">HHHHB", pdu[1:10])
            if bc != 2 * wq or len(pdu) != 10 + bc: raise ModbusException(ILLEGAL_VALUE)
            self._rng(self.holding, rs, rq, 1, 125)
            self._rng(self.holding, ws, wq, 1, 121)
            self.holding[ws:ws + wq] = struct.unpack(f">{wq}H", pdu[10:])   # write first, then read
            return bytes([fc, 2 * rq]) + struct.pack(f">{rq}H", *self.holding[rs:rs + rq])
        if fc == 0x2B and pdu[1] == 0x0E:
            code, obj = pdu[2], pdu[3]
            if code not in (1, 2, 3, 4): raise ModbusException(ILLEGAL_VALUE)
            objs = b"".join(bytes([i, len(v)]) + v for i, v in sorted(self.device_id.items()) if i >= obj)
            return bytes([0x2B, 0x0E, code, 0x01, 0x00, 0x00, len(self.device_id)]) + objs
        raise ModbusException(ILLEGAL_FUNCTION)

def hx(b): return b.hex(" ").upper()
srv = Server()
# preload data
srv.coils[19:56] = unpack_bits(bytes.fromhex("CD 6B B2 0E 1B"), 37)
srv.holding[107:110] = [0xAE41, 0x5652, 0x4340]
srv.holding[4] = 0x0012

tests = [
    ("FC01 read 37 coils @19",        "01 00 13 00 25"),
    ("FC03 read 3 holding @107",      "03 00 6B 00 03"),
    ("FC05 coil 172 ON",              "05 00 AC FF 00"),
    ("FC06 holding 1 = 3",            "06 00 01 00 03"),
    ("FC15 10 coils @19",             "0F 00 13 00 0A 02 CD 01"),
    ("FC16 2 registers @1",           "10 00 01 00 02 04 00 0A 01 02"),
    ("FC22 mask write @4",            "16 00 04 00 F2 00 25"),
    ("FC23 write 2 @20, read 3 @19",  "17 00 13 00 03 00 14 00 02 04 11 11 22 22"),
    ("FC08 sub 0 echo",               "08 00 00 A5 37"),
    ("FC43/14 device id basic",       "2B 0E 01 00"),
    ("FC03 quantity 0",               "03 00 00 00 00"),
    ("FC03 address past end",         "03 00 C7 00 05"),
    ("FC05 bad coil value",           "05 00 01 00 01"),
    ("FC 0x41 (user-defined)",        "41 00 00"),
]
for name, h in tests:
    req = bytes.fromhex(h)
    rsp = srv.handle(req)
    tag = "EXC" if rsp[0] & 0x80 else "OK "
    print(f"{tag} {name:30s} req={hx(req)}")
    print(f"    {'':30s} rsp={hx(rsp)}")

print()
print("coils 19..28 now   :", srv.coils[19:29])
print("coil 172           :", srv.coils[172])
print("holding[4] after FC22:", hex(srv.holding[4]))
print("holding[20..21] after FC23:", [hex(x) for x in srv.holding[20:22]])

print()
print("max FC03/04 qty (resp 2+2N<=253):", (253 - 2) // 2)
print("max FC16 qty (req 6+2N<=253)    :", (253 - 6) // 2)
print("max FC23 write qty (req 10+2N<=253):", (253 - 10) // 2)
print("FC01 bytes cap (2+B<=253):", 253 - 2, "-> bits", (253 - 2) * 8, "(spec caps at 2000)")
print("FC15 bytes cap (6+B<=253):", 253 - 6, "-> bits", (253 - 6) * 8, "(spec caps at 1968)")
```

**Output**

```text
OK  FC01 read 37 coils @19         req=01 00 13 00 25
                                   rsp=01 05 CD 6B B2 0E 1B
OK  FC03 read 3 holding @107       req=03 00 6B 00 03
                                   rsp=03 06 AE 41 56 52 43 40
OK  FC05 coil 172 ON               req=05 00 AC FF 00
                                   rsp=05 00 AC FF 00
OK  FC06 holding 1 = 3             req=06 00 01 00 03
                                   rsp=06 00 01 00 03
OK  FC15 10 coils @19              req=0F 00 13 00 0A 02 CD 01
                                   rsp=0F 00 13 00 0A
OK  FC16 2 registers @1            req=10 00 01 00 02 04 00 0A 01 02
                                   rsp=10 00 01 00 02
OK  FC22 mask write @4             req=16 00 04 00 F2 00 25
                                   rsp=16 00 04 00 F2 00 25
OK  FC23 write 2 @20, read 3 @19   req=17 00 13 00 03 00 14 00 02 04 11 11 22 22
                                   rsp=17 06 00 00 11 11 22 22
OK  FC08 sub 0 echo                req=08 00 00 A5 37
                                   rsp=08 00 00 A5 37
OK  FC43/14 device id basic        req=2B 0E 01 00
                                   rsp=2B 0E 01 01 00 00 03 00 04 41 63 6D 65 01 06 58 50 2D 31 30 30 02 04 56 31 2E 32
EXC FC03 quantity 0                req=03 00 00 00 00
                                   rsp=83 03
EXC FC03 address past end          req=03 00 C7 00 05
                                   rsp=83 02
EXC FC05 bad coil value            req=05 00 01 00 01
                                   rsp=85 03
EXC FC 0x41 (user-defined)         req=41 00 00
                                   rsp=C1 01

coils 19..28 now   : [1, 0, 1, 1, 0, 0, 1, 1, 1, 0]
coil 172           : 1
holding[4] after FC22: 0x17
holding[20..21] after FC23: ['0x1111', '0x2222']

max FC03/04 qty (resp 2+2N<=253): 125
max FC16 qty (req 6+2N<=253)    : 123
max FC23 write qty (req 10+2N<=253): 121
FC01 bytes cap (2+B<=253): 251 -> bits 2008 (spec caps at 2000)
FC15 bytes cap (6+B<=253): 247 -> bits 1976 (spec caps at 1968)
```

Points visible in the output: the FC 23 response `17 06 00 00 11 11 22 22` shows the read of register 19 (still zero) and registers 20–21 (just written), confirming write-before-read ordering. The three failure cases return distinct exceptions: quantity zero gives 0x03, an address range past the table gives 0x02, and an unknown function code 0x41 gives 0x01 with the high bit set in the function byte (0xC1).

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Exception 0x01 | Function not implemented (for example FC 06 on a device that only supports FC 16), or a serial-only code on TCP | Consult the device's supported function code list |
| Exception 0x02 on a documented address | Wrong table (FC 03 versus FC 04), off-by-one addressing, or range crosses unimplemented registers | Read single registers, and test both zero-based and one-based addresses |
| Exception 0x03 on a read or write | Quantity zero or above the limit, byte count mismatch, or coil value not 0xFF00 / 0x0000 | Check quantity limits and field lengths |
| Exception 0x04 | Device fault while executing, or write to a protected parameter | Check the device state and write-protection |
| Exception 0x06 | Device busy (for example saving to flash) | Retry after a delay |
| Exception 0x0A / 0x0B | Gateway routing or downstream device failure | Check the gateway and the serial target |
| Coil write ignored | Value 0x0001 used instead of 0xFF00, or the application overrides the coil | Use 0xFF00 for ON |
| Multi-register write partially visible | Device applies registers individually rather than atomically | Use device-specific latch or commit mechanisms |
| Bit order reversed in coil reads | MSB-first unpacking | First coil is the **least significant bit** of the first byte |
| FC 08 / 11 / 12 / 17 rejected on TCP | Serial-only functions | Use FC 43 / 14 or vendor registers instead |

Behavior in several areas (which exception is returned when multiple errors coexist, atomicity of multi-register writes, support for optional codes) is not uniformly mandated and varies by vendor and firmware, so confirm against the device documentation and test with real hardware.

---

**Conclusion**

Function codes define everything a Modbus client can ask a server to do. A small core set (FC 01–06, 15, 16) covers most data access, while FC 22 and 23 optimize bit manipulation and round trips, FC 20, 21, and 24 reach file and FIFO structures, FC 43/14 supplies device identification, and the serial-only family (07, 08, 11, 12, 17) provides link diagnostics. Every limit follows from the 253-byte PDU, every error follows the single pattern "function code + 0x80 plus exception code", and device-specific subsets, tighter quantity limits, and varying validation order make the device manual the final authority.

---

**Related Topics**

- Modbus Data Model: Coils, Discrete Inputs, Input Registers, Holding Registers
- Modbus Exception Responses and Error Handling
- Modbus Diagnostics Function (FC 08) and Communication Counters
- Modbus Device Identification (FC 43 / MEI Type 14)
- Modbus File Records and FIFO Queues (FC 20, 21, 24)
- Modbus RTU Framing, CRC, and Timing
- Modbus ASCII Framing and LRC
- Modbus TCP Frame and MBAP Header
- User-Defined Function Codes and Vendor Extensions
- Polling Strategies and Block Read Optimization
- Modbus Gateways and Gateway Exception Codes
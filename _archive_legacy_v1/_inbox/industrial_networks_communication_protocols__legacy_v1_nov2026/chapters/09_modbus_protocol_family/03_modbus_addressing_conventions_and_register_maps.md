## Modbus Addressing Conventions and Register Maps

### Overview

Modbus addressing answers two separate questions: **which device** is being addressed, and **which data object inside that device** is being addressed. A **register map** is the device documentation that binds each object to a meaning: name, data type, scaling, units, and access rights. Modbus itself defines only bits and 16-bit words, so the register map is the part of the specification that makes a device usable.

Refresher on the underlying data model: a Modbus server exposes four independent tables (**coils**, **discrete inputs**, **input registers**, **holding registers**). The request's function code selects the table, and a 16-bit address field selects the object within it. Coils and discrete inputs are 1-bit objects. Input and holding registers are 16-bit words. Discrete inputs and input registers are read-only to the client, while coils and holding registers are read-write.

**Key Points**

- The wire protocol uses **zero-based, 16-bit data addresses** (0 to 65535), and each table has its own address space.
- Documentation frequently uses **one-based "reference numbers"** (for example `40001`) or vendor-specific schemes, and the difference is the single most common source of integration errors.
- The prefix digit of a reference number is **never transmitted**. The function code selects the table.
- Device addressing (serial address or TCP Unit Identifier) is **independent** of data addressing.
- Multi-register data types (32-bit integers, floats, strings) have word/byte-order conventions that the protocol does not define, so the register map must.

---

### Addressing Layers

A complete Modbus access to a value involves four layers of addressing:

| Layer | Question Answered | Where It Appears | Range |
| --- | --- | --- | --- |
| Network / bus address | Which physical or network node? | Serial line wiring, or IP address and TCP port (502 by default) | Bus-dependent |
| Device (unit) address | Which server on that bus or behind that gateway? | Serial ADU address byte, or MBAP Unit Identifier | 1–247 individual, 0 broadcast, 248–255 reserved (serial) |
| Table selection | Which of the four primary tables? | Function code | FC 01/02/03/04/05/06/15/16/22/23 |
| Data address | Which object in the table? | 16-bit starting address in the PDU | 0–65535 |
| Sub-object (optional) | Which bit inside a register? | Convention in the register map, or FC 22 masks | Bit 0–15 |

#### Device Addressing

- **Serial (RTU/ASCII):** a one-byte address. Value 0 is the **broadcast** address (write functions only, no response). Values 1–247 identify individual servers, and 248–255 are reserved. Every device on a multi-drop segment must have a unique address.
- **Modbus/TCP:** the server is located by **IP address and TCP port** (502 by default). The 1-byte **Unit Identifier** in the MBAP header is mostly used by **gateways** to select a downstream serial server. Native TCP devices often ignore it, or require a specific value (commonly 0x00 or 0xFF) [Inference: behavior is device-specific, so verify in the device manual].
- **Gateways:** a TCP-to-serial gateway commonly maps Unit ID $n$ to serial address $n$. Some gateways instead use IP/port to select the downstream device, or translate IDs through a configuration table.

---

### Wire Address versus Reference Number

#### Wire (Protocol) Addresses

The PDU carries a 16-bit starting address and a quantity. Address 0 is the first object of the table selected by the function code. For a request of quantity $q$ starting at $s$, the last accessed object is $s + q - 1$, and the range must satisfy:

$$0 \le s \quad\text{and}\quad s + q - 1 \le 65535$$

The device additionally rejects any range containing unimplemented addresses with **exception 0x02 (Illegal Data Address)**, and rejects an invalid quantity with **exception 0x03 (Illegal Data Value)**.

#### Modicon Reference Numbering (5-Digit)

Legacy Modicon documentation numbers objects from 1 and prefixes a digit indicating the table. This convention is **not part of the wire protocol**.

| Table | 5-Digit Range | Prefix | Wire Address Formula | Max Objects Expressible |
| --- | --- | --- | --- | --- |
| Coils | 00001–09999 | 0 | $\text{wire} = \text{ref} - 1$ | 9999 |
| Discrete Inputs | 10001–19999 | 1 | $\text{wire} = \text{ref} - 10001$ | 9999 |
| Input Registers | 30001–39999 | 3 | $\text{wire} = \text{ref} - 30001$ | 9999 |
| Holding Registers | 40001–49999 | 4 | $\text{wire} = \text{ref} - 40001$ | 9999 |

The prefix `2` and `5`–`9` are not used for the four primary tables in this scheme.

#### Extended 6-Digit Reference Numbers

Five digits can express only 9999 objects per table, while the wire address space has 65536. Many vendors therefore use 6-digit references:

| Table | 6-Digit Range | Wire Address Formula |
| --- | --- | --- |
| Coils | 000001–065536 | $\text{wire} = \text{ref} - 1$ |
| Discrete Inputs | 100001–165536 | $\text{wire} = \text{ref} - 100001$ |
| Input Registers | 300001–365536 | $\text{wire} = \text{ref} - 300001$ |
| Holding Registers | 400001–465536 | $\text{wire} = \text{ref} - 400001$ |

#### Conversion Examples

| Documentation Says | Interpretation | Wire Address (dec / hex) | Function Code |
| --- | --- | --- | --- |
| `40001` | Holding register 1 | 0 / 0x0000 | FC 03 |
| `40108` | Holding register 108 | 107 / 0x006B | FC 03 |
| `30001` | Input register 1 | 0 / 0x0000 | FC 04 |
| `10001` | Discrete input 1 | 0 / 0x0000 | FC 02 |
| `00020` | Coil 20 | 19 / 0x0013 | FC 01 |
| `400109` | Holding register 109 (6-digit) | 108 / 0x006C | FC 03 |
| `465536` | Holding register 65536 | 65535 / 0xFFFF | FC 03 |

**Example: Reference `40108` on the wire**

Reading three registers beginning at reference `40108` from serial server 0x11:

```text
Reference 40108  ->  wire address 107 = 0x006B
PDU (FC 03, start 0x006B, qty 3): 03 00 6B 00 03
RTU frame: 11 03 00 6B 00 03 76 87     (CRC-16 0x8776, low byte first)
```

The reference number `40108` and the string `0x006B` never appear together in the frame. The frame contains only the zero-based wire address.

---

### Address Conventions Found in the Field

Documentation and tooling use several conventions, and no universal rule identifies which is in use. Common variants:

| Convention | Example for First Holding Register | Notes |
| --- | --- | --- |
| Wire / protocol address (zero-based) | `0`, `0x0000` | What is transmitted in the PDU |
| 5-digit reference (one-based) | `40001` | Legacy Modicon style |
| 6-digit reference (one-based) | `400001` | Extended range |
| "PLC address" / base-1 offset | `1` | One-based number without the table prefix, with the table given by the function code or a label (`HR1`) |
| Hex notation | `0x0000` or `0000h` | Usually wire addresses |
| Vendor memory notation | `%MW0`, `D0`, `R0`... | PLC-native variable names that the vendor maps onto holding registers (or coils) with a vendor-defined offset |

**Key Points**

- Library parameters are **frequently zero-based wire addresses**, while many graphical master tools offer a setting to display addresses as zero-based or one-based ("PLC addresses"). [Unverified: defaults differ by tool and version, so check the specific tool's documentation.]
- PLC-native names (`%MW`, `D`, `R`, `V`...) are mapped onto Modbus tables by the vendor, and the mapping may include a base offset or scaling (for example byte versus word addressing). Never assume the numeric part equals the wire address.
- A PLC can also configure which of its memory areas is exposed on which Modbus addresses, so the same PLC program may be reachable at different addresses on different projects.

#### Determining the Address Base Empirically

When documentation is ambiguous:

1. Identify a register with a **known, stable value** (serial number, model code, or firmware version).
2. Read the register using the documented number as a wire address $N$, and also $N-1$ and $N+1$.
3. Compare results with the expected value. The offset that returns the expected value reveals the convention.
4. Confirm with a **second known register** at a different address, to rule out coincidence.
5. Record the conclusion in the project's integration notes.

```mermaid
flowchart TD
    A["Register address in vendor documentation"] --> B{"Written with a table prefix<br/>such as 4xxxx or 4xxxxx?"}
    B -->|Yes| C["Reference number (one-based)<br/>wire = ref - prefix*10^(digits-1) - 1"]
    B -->|No| D{"Documentation states<br/>'protocol address' or hex?"}
    D -->|Yes| E["Likely a zero-based wire address"]
    D -->|No| F["Unknown base: test N-1, N, N+1<br/>against a register with a known value"]
    C --> G["Select function code from table prefix"]
    E --> G
    F --> G
    G --> H["Check what the master library expects:<br/>zero-based wire address or one-based number"]
    H --> I["Build PDU: FC + 16-bit start + quantity"]
```

#### Address Translation Chain

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" font-family="Helvetica, Arial, sans-serif" font-size="13">
<title>(svg_diagram) Address Translation Chain from Documentation to Wire</title>
<rect x="0" y="0" width="780" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">(svg_diagram) Address Translation Chain from Documentation to Wire</text>
<rect x="20" y="60" width="170" height="90" fill="#dbeafe" stroke="#1d4ed8" />
<text x="105" y="86" text-anchor="middle" font-weight="bold" fill="#111111">Register map</text>
<text x="105" y="108" text-anchor="middle" fill="#111111">Reference 40108</text>
<text x="105" y="128" text-anchor="middle" fill="#111111">(one-based)</text>
<rect x="215" y="60" width="170" height="90" fill="#fef9c3" stroke="#a16207" />
<text x="300" y="86" text-anchor="middle" font-weight="bold" fill="#111111">Master library</text>
<text x="300" y="108" text-anchor="middle" fill="#111111">Parameter: 107</text>
<text x="300" y="128" text-anchor="middle" fill="#111111">(base set by library)</text>
<rect x="410" y="60" width="170" height="90" fill="#dcfce7" stroke="#15803d" />
<text x="495" y="86" text-anchor="middle" font-weight="bold" fill="#111111">PDU on the wire</text>
<text x="495" y="108" text-anchor="middle" fill="#111111">FC 03, start 0x006B</text>
<text x="495" y="128" text-anchor="middle" fill="#111111">(zero-based)</text>
<rect x="605" y="60" width="155" height="90" fill="#fee2e2" stroke="#b91c1c" />
<text x="682" y="86" text-anchor="middle" font-weight="bold" fill="#111111">Device firmware</text>
<text x="682" y="108" text-anchor="middle" fill="#111111">Internal variable</text>
<text x="682" y="128" text-anchor="middle" fill="#111111">(vendor mapping)</text>
<line x1="190" y1="105" x2="215" y2="105" stroke="#444444" stroke-width="2" />
<line x1="385" y1="105" x2="410" y2="105" stroke="#444444" stroke-width="2" />
<line x1="580" y1="105" x2="605" y2="105" stroke="#444444" stroke-width="2" />
<text x="105" y="176" text-anchor="middle" fill="#444444">ref - 40001</text>
<text x="300" y="176" text-anchor="middle" fill="#444444">pass-through or +/- 1</text>
<text x="495" y="176" text-anchor="middle" fill="#444444">big-endian 16-bit</text>
<text x="682" y="176" text-anchor="middle" fill="#444444">table lookup</text>
<rect x="20" y="210" width="740" height="100" fill="#f3f4f6" stroke="#6b7280" />
<text x="390" y="236" text-anchor="middle" font-weight="bold" fill="#111111">Where off-by-one errors enter</text>
<text x="390" y="260" text-anchor="middle" fill="#111111">1. The documentation base is misread (one-based reference taken as wire address)</text>
<text x="390" y="280" text-anchor="middle" fill="#111111">2. The library applies its own offset on top of a value that was already converted</text>
<text x="390" y="300" text-anchor="middle" fill="#111111">3. The device uses a vendor-specific internal offset not stated in the map</text>
</svg>

---

### Addressing Multi-Register Values

A value larger than 16 bits occupies **consecutive registers**, and the register map lists the **first (lowest) address** and the register count.

| Data Type | Register Count | Addressing Rule |
| --- | --- | --- |
| UINT16 / INT16 / bit-field | 1 | Single address |
| UINT32 / INT32 / FLOAT32 | 2 | Address $a$ and $a+1$ |
| UINT64 / INT64 / FLOAT64 | 4 | Addresses $a$ to $a+3$ |
| ASCII string of $L$ characters | $\lceil L/2 \rceil$ | Two characters per register |

Practical rules:

- **Word order** (which register holds the high-order word) and **byte order** within a register are not defined by the protocol. The four common layouts, labeled from most significant byte $A$ to least significant byte $D$, are `ABCD`, `CDAB`, `BADC`, and `DCBA`. The register map must state which layout each type uses.
- A request must contain **all registers of a value**. A block boundary that splits a 32-bit value can produce a torn value if the device updates between the two requests.
- Some devices require 32-bit values to start at **even addresses** (alignment). Others forbid reading or writing half of a multi-register value, answering with exception 0x02 or 0x03 [Inference: behavior is device-specific].
- Multi-register writes with FC 16 are applied by many devices as one operation, but atomicity is **not guaranteed by the protocol**. Consult the device manual if consistency matters.

---

### Bit Addressing

Two mechanisms access individual bits:

1. **Bit-in-register notation.** Register maps document status and command words as bit-fields (for example "bit 3 of holding register 40003"). Common notations include `40003.3`, `HR3:3`, or a table of bit meanings. Bit numbering usually starts at **bit 0 = least significant bit**, but some documents number bits 1–16, or place bit 0 at the most significant end [Inference: verify per device].
2. **Coil or discrete-input aliasing.** Some devices make register bits visible in the coil or discrete-input table. The mapping is device-specific, commonly of the form:

$$\text{coil address} = \text{coil base} + 16 \cdot r + b$$

where $r$ is the register offset and $b$ is the bit number (0–15). Not all devices provide this.

To change a single bit without disturbing the others, options in order of preference are: a dedicated coil, **FC 22 (Mask Write Register)**, or a client-side read-modify-write. The client-side approach is **non-atomic**, because the device or another client may change the register between the read and the write. FC 22 computes:

$$\text{Result} = (\text{Current} \wedge \text{AND\_Mask}) \vee (\text{OR\_Mask} \wedge \neg\text{AND\_Mask})$$



---

### Anatomy of a Register Map

A register map is effectively the **interface specification** for the device. A complete map has two parts: general information and the per-entry table.

#### General Information Section

| Item | Why It Matters |
| --- | --- |
| Supported function codes | Defines which operations are available |
| Address base convention | Resolves zero-based versus one-based ambiguity |
| Default word/byte order | Applies to all multi-register types unless overridden |
| Maximum quantity per request | Device limits can be lower than the protocol maximums (125 registers, 2000 bits) |
| Serial parameters / TCP settings | Baud rate, parity, stop bits, default address, port, Unit ID behavior |
| Behavior on invalid access | Exception code returned, or silent zero |
| Persistence rules | Which writes are saved to non-volatile memory |
| Map version | Allows clients to detect firmware-dependent differences |

#### Per-Entry Fields

| Field | Description | Example |
| --- | --- | --- |
| Table / function code | Table and FC used to access it | Input register, FC 04 |
| Wire address | Zero-based address (and reference number as a convenience) | 3 (30004) |
| Count | Registers or bits occupied | 2 |
| Name | Unambiguous identifier | `energy_total` |
| Data type | UINT16, INT16, UINT32, FLOAT32, bit-field, string | UINT32 |
| Word / byte order | Required for multi-register types | ABCD |
| Scale / offset | Engineering value $= \text{raw} \times \text{scale} + \text{offset}$ | 0.1 |
| Unit | Engineering unit | kWh |
| Range / enumeration | Valid values and enum meanings | 0–65535 |
| Access | RO, RW, write-only trigger | RO |
| Persistence | Volatile or stored | n/a |
| Notes | Update rate, latching, dependencies | Updates every 1 s |

The conversion from a raw value to an engineering value is:

$$\text{value} = \text{raw} \times \text{scale} + \text{offset}$$

For example, a raw INT16 of $-200$ with scale 0.1 and offset 0 represents $-20.0$.

#### Example Register Map (Hypothetical Energy Meter)

| Ref | Wire | Count | Name | Type | Order | Scale | Unit | Access |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 30001 | 0 | 1 | voltage_l1 | UINT16 | n/a | 0.1 | V | RO |
| 30002 | 1 | 1 | current_l1 | UINT16 | n/a | 0.01 | A | RO |
| 30003 | 2 | 1 | active_power | INT16 | n/a | 1 | W | RO |
| 30004 | 3 | 2 | energy_total | UINT32 | ABCD | 0.1 | kWh | RO |
| 30006 | 5 | 2 | frequency | FLOAT32 | CDAB | 1 | Hz | RO |
| 30021 | 20 | 1 | temperature | INT16 | n/a | 0.1 | degC | RO |
| 40001 | 0 | 1 | setpoint | UINT16 | n/a | 1 | rpm | RW |
| 10001 | 0 | 1 | alarm_door | bit | n/a | n/a | n/a | RO |

#### Recommended Map Organization

Group entries by function so that polling blocks stay contiguous:

1. **Identification** (vendor ID, model, serial number, firmware, map version): read once at connection.
2. **Fast measurements**: contiguous block read every cycle.
3. **Slow measurements and counters**: block read at a lower rate.
4. **Status and alarm words**: read often, with bit-field definitions.
5. **Configuration parameters**: read and written occasionally.
6. **Commands**: coils or command registers, with documented handshake behavior.
7. **Diagnostics**: communication counters, error codes.

---

### Block Planning and Polling Cost

Each Modbus transaction has a fixed overhead, so reading **one contiguous block** is almost always cheaper than many small reads. A planner merges adjacent entries into blocks, subject to the maximum quantity (125 registers for FC 03/04) and a maximum tolerated gap (reading unused registers between entries costs line time but saves a transaction).

Number of requests needed to read $N$ contiguous registers:

$$\text{requests} = \left\lceil \frac{N}{125} \right\rceil$$

For example, 1000 registers need $\lceil 1000/125 \rceil = 8$ requests.

**RTU line time for a 125-register read.** The request ADU is 8 bytes (address, FC, start, quantity, CRC) and the response ADU is $1 + 1 + 1 + 250 + 2 = 255$ bytes. At 11 bits per character:

$$t_{\text{line}} = \frac{(8 + 255) \times 11}{\text{baud}}$$

| Baud Rate | Line Time (approx.) |
| --- | --- |
| 9600 | 301.4 ms |
| 19200 | 150.7 ms |
| 115200 | 25.1 ms |

Inter-frame silent intervals, server processing time, and master turnaround add to these figures. Behavior and processing time vary by device. Modbus/TCP avoids the serial line time but adds network and stack latency.

---

### Machine-Readable Register Maps and Reference Implementation

Register maps are best captured in a machine-readable format (CSV, JSON, YAML, or a vendor description file) so that clients, simulators, and documentation share a single source of truth. A minimal JSON entry might look like:

```json
{
  "name": "energy_total",
  "table": "input_register",
  "address": 3,
  "count": 2,
  "type": "uint32",
  "word_order": "ABCD",
  "scale": 0.1,
  "unit": "kWh",
  "access": "ro"
}
```

**Example: Reference conversion, block planning, and decoding**

```python
import struct, math

TABLES = {0: "coil", 1: "discrete_input", 3: "input_register", 4: "holding_register"}
FC_READ = {"coil": 0x01, "discrete_input": 0x02, "holding_register": 0x03, "input_register": 0x04}

def ref_to_wire(ref: str):
    """Convert a Modicon-style reference string (5 or 6 digits) to (table, wire_address)."""
    if not ref.isdigit() or len(ref) not in (5, 6):
        raise ValueError("reference must be a 5- or 6-digit string")
    unit = 10 ** (len(ref) - 1)
    prefix = int(ref[0])
    if prefix not in TABLES:
        raise ValueError(f"unknown table prefix {prefix}")
    wire = int(ref) - prefix * unit - 1
    if not 0 <= wire <= 0xFFFF:
        raise ValueError("address out of 16-bit range")
    return TABLES[prefix], wire

def wire_to_ref(table: str, wire: int, digits: int = 5):
    prefix = {v: k for k, v in TABLES.items()}[table]
    return f"{prefix * 10 ** (digits - 1) + wire + 1:0{digits}d}"

for r in ("00001", "10001", "30001", "40001", "40108", "400001", "465536"):
    print(r, "->", ref_to_wire(r))
print(wire_to_ref("holding_register", 107), wire_to_ref("holding_register", 107, 6))

# ---- register map ----
REGMAP = [
    dict(name="voltage_l1",  table="input_register",   addr=0,  count=1, type="uint16",  scale=0.1,  unit="V"),
    dict(name="current_l1",  table="input_register",   addr=1,  count=1, type="uint16",  scale=0.01, unit="A"),
    dict(name="active_power",table="input_register",   addr=2,  count=1, type="int16",   scale=1,    unit="W"),
    dict(name="energy_total",table="input_register",   addr=3,  count=2, type="uint32",  scale=0.1,  unit="kWh", order="ABCD"),
    dict(name="frequency",   table="input_register",   addr=5,  count=2, type="float32", scale=1,    unit="Hz",  order="CDAB"),
    dict(name="temperature", table="input_register",   addr=20, count=1, type="int16",   scale=0.1,  unit="degC"),
    dict(name="setpoint",    table="holding_register", addr=0,  count=1, type="uint16",  scale=1,    unit="rpm"),
    dict(name="alarm_door",  table="discrete_input",   addr=0,  count=1, type="bit"),
]

def plan_blocks(regmap, max_gap=8, max_len=125):
    blocks = []
    for e in sorted((e for e in regmap if e["table"] in ("input_register", "holding_register")),
                    key=lambda e: (e["table"], e["addr"])):
        end = e["addr"] + e["count"]
        if blocks and blocks[-1]["table"] == e["table"] \
           and e["addr"] - blocks[-1]["end"] <= max_gap \
           and end - blocks[-1]["start"] <= max_len:
            blocks[-1]["end"] = max(blocks[-1]["end"], end)
            blocks[-1]["items"].append(e)
        else:
            blocks.append(dict(table=e["table"], start=e["addr"], end=end, items=[e]))
    return blocks

def decode(e, regs):
    t, o = e["type"], e.get("order", "ABCD")
    if t == "uint16": v = regs[0]
    elif t == "int16": v = regs[0] - 0x10000 if regs[0] & 0x8000 else regs[0]
    else:
        a, b, c, d = regs[0] >> 8, regs[0] & 0xFF, regs[1] >> 8, regs[1] & 0xFF
        seq = bytes({"ABCD": (a,b,c,d), "CDAB": (c,d,a,b), "BADC": (b,a,d,c), "DCBA": (d,c,b,a)}[o])
        v = struct.unpack(">I", seq)[0] if t == "uint32" else struct.unpack(">f", seq)[0]
    return round(v * e["scale"], 3)

# simulated device input register image (wire addresses 0..20)
img = {i: 0 for i in range(0, 25)}
img[0] = 2304; img[1] = 1234; img[2] = (-150) & 0xFFFF
img[3], img[4] = 0x0012, 0xD687
raw = struct.pack(">f", 50.02)             # ABCD bytes
img[5], img[6] = struct.unpack(">HH", bytes([raw[2], raw[3], raw[0], raw[1]]))   # CDAB
img[20] = 215

blocks = plan_blocks(REGMAP)
print(f"{len(blocks)} read blocks:")
for b in blocks:
    qty = b["end"] - b["start"]
    fc = FC_READ[b["table"]]
    pdu = struct.pack(">BHH", fc, b["start"], qty)
    print(f"  {b['table']:17s} start={b['start']:3d} qty={qty:2d} PDU={pdu.hex(' ')}")
    if b["table"] == "input_register":
        for e in b["items"]:
            regs = [img[e['addr'] + i] for i in range(e['count'])]
            print(f"      {e['name']:13s} regs={[hex(x) for x in regs]} -> {decode(e, regs)} {e['unit']}")

# RTU timing for 125-register read
req = 8; resp = 1 + 1 + 1 + 250 + 2
for baud in (9600, 19200, 115200):
    t = (req + resp) * 11 / baud
    print(baud, "baud:", round(t * 1000, 1), "ms (line time only)", "bytes:", req + resp)
print(math.ceil(1000 / 125), "requests for 1000 registers")
```

**Output**

```text
00001 -> ('coil', 0)
10001 -> ('discrete_input', 0)
30001 -> ('input_register', 0)
40001 -> ('holding_register', 0)
40108 -> ('holding_register', 107)
400001 -> ('holding_register', 0)
465536 -> ('holding_register', 65535)
40108 400108
3 read blocks:
  holding_register  start=  0 qty= 1 PDU=03 00 00 00 01
  input_register    start=  0 qty= 7 PDU=04 00 00 00 07
      voltage_l1    regs=['0x900'] -> 230.4 V
      current_l1    regs=['0x4d2'] -> 12.34 A
      active_power  regs=['0xff6a'] -> -150 W
      energy_total  regs=['0x12', '0xd687'] -> 123456.7 kWh
      frequency     regs=['0x147b', '0x4248'] -> 50.02 Hz
  input_register    start= 20 qty= 1 PDU=04 00 14 00 01
      temperature   regs=['0xd7'] -> 21.5 degC
9600 baud: 301.4 ms (line time only) bytes: 263
19200 baud: 150.7 ms (line time only) bytes: 263
115200 baud: 25.1 ms (line time only) bytes: 263
8 requests for 1000 registers
```

The planner merges the five measurement entries at addresses 0–6 into one 7-register read, and keeps the temperature at address 20 as a separate request because the 13-register gap exceeds the configured `max_gap` of 8. The 32-bit energy value `0x0012D687` equals 1234567, which scaled by 0.1 gives 123456.7 kWh.

---

### Common Pitfalls and Troubleshooting

| Symptom | Likely Cause | Corrective Action |
| --- | --- | --- |
| Every value is shifted by one register | Reference number used as wire address (or double conversion) | Determine the library and documentation base, and test $N-1$, $N$, $N+1$ |
| Exception 0x02 on a documented address | Wrong table or function code, wrong base, or range crosses an unimplemented address | Try FC 03 versus FC 04, read single registers, and verify the base |
| Exception 0x03 on a read | Quantity above device or protocol limit, or zero | Reduce quantity, and check the device's documented maximum |
| 32-bit value is garbage or wildly off | Wrong word or byte order | Decode a known value using all four layouts |
| Counter values occasionally jump | Value split across two requests, or torn read | Plan blocks that never split a multi-register value |
| High addresses (above 9999) unreachable | 5-digit reference scheme exhausted | Use 6-digit references or wire addresses |
| Works on bench, fails on site | Different device address, Unit ID behavior, or gateway translation | Check serial address, Unit ID and gateway mapping |
| Bit flags misinterpreted | Bit numbering differs (0 versus 1 based, MSB versus LSB) | Compare against a documented state, and test with a known flag |
| Writes accepted but value reverts | Parameter is application-owned, read-only, or requires an unlock sequence | Consult the device manual for write-enable procedures |
| Read-modify-write corrupts neighbor bits | Non-atomic client-side update | Use FC 22 or a dedicated coil |

Device behavior in several of these cases is not mandated by the specification and may vary by vendor and firmware version, so verify against the manual and test with the actual hardware.

---

### Best Practices Checklist

- Always record, per project, whether addresses in use are **wire (zero-based) or reference (one-based)**, and encode this in configuration names (for example `wire_address`).
- Store the register map in a **machine-readable file** under version control, along with a **map version** that the device can report.
- Specify **word order, byte order, scale, offset, unit, and signedness** for every entry. Never leave defaults implicit.
- Plan polling in **contiguous blocks** that respect the 125-register limit and never split multi-register values.
- Validate with **known-value registers** (model code, serial number) at commissioning.
- Document **bit numbering** and, for command bits, whether they are self-clearing.
- For writes, document the **persistence behavior** and any write-protection or unlock sequence.
- Build simulators from the same register map to test clients before connecting real hardware.

**Conclusion**

Modbus addressing is simple on the wire (a function code, a zero-based 16-bit address, and a quantity), but practical interoperability depends on understanding the conventions layered on top: one-based reference numbers with table prefixes, 5- versus 6-digit schemes, tool-specific base settings, and vendor-specific PLC mappings. The register map is the authoritative document that resolves these ambiguities by stating each entry's address base, data type, word order, scaling, and access. A disciplined approach combines an explicit address-base convention, a machine-readable register map, contiguous block planning, and empirical verification against known values.

---

**Related Topics**

- Modbus Data Model: Coils, Discrete Inputs, Input Registers, Holding Registers
- Modbus Function Codes in Detail
- Modbus Exception Responses and Error Handling
- Handling 32-bit, 64-bit, and Floating-Point Values (Word and Byte Order)
- Modbus Gateways, Unit Identifiers, and Address Translation
- Polling Strategies and Scan-Rate Optimization
- Modbus RTU Framing, Timing, and CRC-16
- Modbus TCP and the MBAP Header
- Register Map Documentation Formats (CSV, JSON, YAML, EDS-style files)
- Modbus Simulators and Test Tools
- Mapping PLC Memory Areas to Modbus Tables
- Modbus Device Identification (FC 43 / MEI Type 14)
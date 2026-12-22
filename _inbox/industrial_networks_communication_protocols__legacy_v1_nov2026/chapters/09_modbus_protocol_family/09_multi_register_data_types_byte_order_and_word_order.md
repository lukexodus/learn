## Multi Register Data Types, Byte Order, and Word Order

### Overview

A Modbus **register** is a 16-bit unit. Many real-world quantities do not fit in 16 bits: 32-bit counters, IEEE 754 floating-point values, 64-bit energy totals, text strings, and timestamps. Devices store these values across **two or more consecutive registers**.

The Modbus Application Protocol Specification defines only how a single 16-bit register is transmitted, which is most significant byte first. It does **not** define how a 32-bit or 64-bit value is split across registers. Each vendor chooses its own convention, so the same register pair can decode to entirely different numbers depending on assumptions about **byte order** and **word order**.

**Key Points**

- Within one register, the wire format is always big-endian: the high byte is sent first. This holds for Modbus RTU, ASCII, and TCP.
- Multi-register types (int32, uint32, float32, int64, float64, strings, and so on) are **vendor-defined conventions**, not part of the protocol.
- Two independent properties define the layout of a multi-register value:
  - **Word order**: which register holds the most significant word.
  - **Byte order**: whether the two bytes inside each register are swapped relative to the Modbus standard.
- Four layouts are possible for a 32-bit value (ABCD, BADC, CDAB, DCBA), and $2^{n-1} \cdot 2$ distinct byte permutations are conceivable for larger types, though only a handful appear in practice.
- The device's register map is the authoritative source. Empirical detection is a fallback.

---

### Modbus Register Fundamentals

| Property | Definition |
| --- | --- |
| Register width | 16 bits (2 bytes) |
| Wire representation | High byte first, then low byte |
| Holding registers | Read/write, accessed with FC `0x03`, `0x06`, `0x10`, `0x16`, `0x17` |
| Input registers | Read-only, accessed with FC `0x04` |
| Maximum registers per read (FC `0x03`/`0x04`) | 125 |
| Maximum registers per write (FC `0x10`) | 123 |
| Bit numbering within a register | Bit 0 is the least significant bit (device documentation may number differently) |

A register read response carrying a byte count of $2n$ contains $n$ registers, each transmitted high byte then low byte. A single register with value `0x1234` appears on the wire as `12 34`.

**Example**

Modbus TCP read of two registers at address `0x0010` from unit 1:

```text
Request:   00 01 00 00 00 06 01 03 00 10 00 02
Response:  00 01 00 00 00 07 01 03 04 42 F6 E9 79
```

| Field | Bytes | Meaning |
| --- | --- | --- |
| Transaction ID | `00 01` | Echoed from request |
| Protocol ID | `00 00` | Always 0 |
| Length | `00 07` | Unit ID + FC + byte count + 4 data bytes |
| Unit ID | `01` | Server address |
| Function code | `03` | Read Holding Registers |
| Byte count | `04` | 2 registers × 2 bytes |
| Register 0 | `42 F6` | `0x42F6` |
| Register 1 | `E9 79` | `0xE979` |

Whether `0x42F6, 0xE979` means `123.456` (as a float32) or something else is **not** determined by the protocol.

---

### Terminology: Byte Order vs Word Order

**Byte order** is the arrangement of the two bytes within one 16-bit register. Standard Modbus is big-endian, but some devices effectively swap the bytes within each register.

**Word order** is the arrangement of the 16-bit registers within a multi-register value:

- **MSW first** (most significant word first, also called "big-endian word order" or "high word first"): the lowest address holds the most significant register.
- **LSW first** (least significant word first, also called "little-endian word order", "low word first", or "word swapped"): the lowest address holds the least significant register.

For a 32-bit value, label the bytes from most to least significant as **A B C D**:

| Label | Bit range | Role |
| --- | --- | --- |
| A | 31–24 | Most significant byte |
| B | 23–16 |  |
| C | 15–8 |  |
| D | 7–0 | Least significant byte |

**Key Points**

- Tool and vendor labels such as "little-endian", "swapped", or "inverse" are inconsistent. One tool's "little-endian" may mean word swap only, byte swap only, or both. Always reduce a label to explicit ABCD-style notation by testing with a known value.
- The letters describe the **significance of bytes**, not their addresses on the wire.

---

### The Four Canonical 32-Bit Layouts

| Layout | Common names | Register N | Register N+1 | Word order | Byte order in register |
| --- | --- | --- | --- | --- | --- |
| **ABCD** | Big-endian, high word first, no swap | A B | C D | MSW first | Standard |
| **BADC** | Byte swapped | B A | D C | MSW first | Swapped |
| **CDAB** | Word swapped, low word first | C D | A B | LSW first | Standard |
| **DCBA** | Little-endian, byte and word swapped | D C | B A | LSW first | Swapped |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 255" width="640" height="255" font-family="sans-serif" font-size="14">
<rect x="0" y="0" width="640" height="255" fill="#ffffff" />
<text x="20" y="24" font-size="15" font-weight="bold" fill="#000000">32-bit Value Layouts in Two Modbus Registers (svg_diagram)</text>
<text x="197" y="52" text-anchor="middle" fill="#000000">Register N</text>
<text x="352" y="52" text-anchor="middle" fill="#000000">Register N+1</text>
<text x="450" y="52" fill="#000000">Wire bytes for 123.456 (float32)</text>
<text x="20" y="92" font-weight="bold" fill="#000000">ABCD</text>
<rect x="130" y="70" width="65" height="34" fill="#f8cecc" stroke="#333333" />
<text x="162" y="92" text-anchor="middle" fill="#000000">A</text>
<rect x="200" y="70" width="65" height="34" fill="#ffe6cc" stroke="#333333" />
<text x="232" y="92" text-anchor="middle" fill="#000000">B</text>
<rect x="285" y="70" width="65" height="34" fill="#d5e8d4" stroke="#333333" />
<text x="317" y="92" text-anchor="middle" fill="#000000">C</text>
<rect x="355" y="70" width="65" height="34" fill="#dae8fc" stroke="#333333" />
<text x="387" y="92" text-anchor="middle" fill="#000000">D</text>
<text x="450" y="92" fill="#000000">42 F6 E9 79</text>
<text x="20" y="137" font-weight="bold" fill="#000000">BADC</text>
<rect x="130" y="115" width="65" height="34" fill="#ffe6cc" stroke="#333333" />
<text x="162" y="137" text-anchor="middle" fill="#000000">B</text>
<rect x="200" y="115" width="65" height="34" fill="#f8cecc" stroke="#333333" />
<text x="232" y="137" text-anchor="middle" fill="#000000">A</text>
<rect x="285" y="115" width="65" height="34" fill="#dae8fc" stroke="#333333" />
<text x="317" y="137" text-anchor="middle" fill="#000000">D</text>
<rect x="355" y="115" width="65" height="34" fill="#d5e8d4" stroke="#333333" />
<text x="387" y="137" text-anchor="middle" fill="#000000">C</text>
<text x="450" y="137" fill="#000000">F6 42 79 E9</text>
<text x="20" y="182" font-weight="bold" fill="#000000">CDAB</text>
<rect x="130" y="160" width="65" height="34" fill="#d5e8d4" stroke="#333333" />
<text x="162" y="182" text-anchor="middle" fill="#000000">C</text>
<rect x="200" y="160" width="65" height="34" fill="#dae8fc" stroke="#333333" />
<text x="232" y="182" text-anchor="middle" fill="#000000">D</text>
<rect x="285" y="160" width="65" height="34" fill="#f8cecc" stroke="#333333" />
<text x="317" y="182" text-anchor="middle" fill="#000000">A</text>
<rect x="355" y="160" width="65" height="34" fill="#ffe6cc" stroke="#333333" />
<text x="387" y="182" text-anchor="middle" fill="#000000">B</text>
<text x="450" y="182" fill="#000000">E9 79 42 F6</text>
<text x="20" y="227" font-weight="bold" fill="#000000">DCBA</text>
<rect x="130" y="205" width="65" height="34" fill="#dae8fc" stroke="#333333" />
<text x="162" y="227" text-anchor="middle" fill="#000000">D</text>
<rect x="200" y="205" width="65" height="34" fill="#d5e8d4" stroke="#333333" />
<text x="232" y="227" text-anchor="middle" fill="#000000">C</text>
<rect x="285" y="205" width="65" height="34" fill="#ffe6cc" stroke="#333333" />
<text x="317" y="227" text-anchor="middle" fill="#000000">B</text>
<rect x="355" y="205" width="65" height="34" fill="#f8cecc" stroke="#333333" />
<text x="387" y="227" text-anchor="middle" fill="#000000">A</text>
<text x="450" y="227" fill="#000000">79 E9 F6 42</text>
</svg>

**Why these variants arise** [Inference]:

- **ABCD** results when firmware serializes a value most significant byte first, which matches the Modbus convention directly.
- **DCBA** commonly results when a little-endian microcontroller copies a 32-bit variable's memory straight into the register image and the bytes are then sent in memory order.
- **CDAB** commonly results when a 32-bit variable is stored as two 16-bit registers with the low word at the lower address, while each 16-bit register is still sent in standard order.
- **BADC** is less common and often results from a byte-swapping step applied to each register without a matching word swap.

---

### Worked Example: 32-Bit Integers

Consider the unsigned value $305{,}419{,}896 = \text{0x12345678}$, with bytes A=`12`, B=`34`, C=`56`, D=`78`.

| Layout | Register N | Register N+1 | Wire bytes |
| --- | --- | --- | --- |
| ABCD | `0x1234` | `0x5678` | `12 34 56 78` |
| BADC | `0x3412` | `0x7856` | `34 12 78 56` |
| CDAB | `0x5678` | `0x1234` | `56 78 12 34` |
| DCBA | `0x7856` | `0x3412` | `78 56 34 12` |

For MSW-first order with standard byte order:

$$V = R_0 \cdot 2^{16} + R_1 = 4660 \cdot 65536 + 22136 = 305{,}419{,}896$$

**Signed 32-bit values** use two's complement over the combined 32 bits. Only the high word carries the sign.

$$V_{\text{signed}} = \begin{cases} V & V < 2^{31} \\ V - 2^{32} & V \ge 2^{31} \end{cases}$$

**Example**

Registers `0xFFFF, 0xFFFE` in ABCD layout:

- Correct: combine into `0xFFFFFFFE`, which is $-2$.
- Common bug: treating each register as a signed int16 gives $(-1 \cdot 65536) + (-2) = -65538$.

The low word of a 32-bit value must always be treated as **unsigned**.

**Key Points**

- Combine registers as unsigned 16-bit quantities first, then reinterpret the 32-bit result as signed if required.
- In languages with sign-extending arithmetic, mask the registers with `0xFFFF` before shifting.

---

### Worked Example: IEEE 754 Single-Precision Float

A float32 has a 1-bit sign $s$, an 8-bit biased exponent $e$, and a 23-bit mantissa $m$:

$$V = (-1)^{s} \cdot 2^{e-127} \cdot \left(1 + \frac{m}{2^{23}}\right)$$

The value $123.456$ is encoded as `0x42F6E979`, with A=`42`, B=`F6`, C=`E9`, D=`79`.

| Layout | Register N | Register N+1 |
| --- | --- | --- |
| ABCD | `0x42F6` | `0xE979` |
| BADC | `0xF642` | `0x79E9` |
| CDAB | `0xE979` | `0x42F6` |
| DCBA | `0x79E9` | `0xF642` |

**Consequence of a wrong assumption.** If a device sends registers `0x42F6, 0xE979` (ABCD) and the client decodes them under other layouts, approximate results are:

| Assumed layout | Reconstructed 32-bit word | Decoded float (approx.) |
| --- | --- | --- |
| ABCD (correct) | `0x42F6E979` | 123.456 |
| CDAB | `0xE97942F6` | $-1.9 \times 10^{25}$ |
| BADC | `0xF64279E9` | $-9.9 \times 10^{32}$ |
| DCBA | `0x79E9F642` | $1.5 \times 10^{35}$ |

Wildly implausible magnitudes are a strong indicator of the wrong layout.

**Useful test patterns.** The value $1.0$ encodes as `0x3F800000`:

| Layout | Register N | Register N+1 |
| --- | --- | --- |
| ABCD | `0x3F80` | `0x0000` |
| BADC | `0x803F` | `0x0000` |
| CDAB | `0x0000` | `0x3F80` |
| DCBA | `0x0000` | `0x803F` |

**Write example (FC `0x10`).** Writing $123.456$ in ABCD layout to address `0x0020`:

```text
RTU:  01 10 00 20 00 02 04 42 F6 E9 79 [CRC_L] [CRC_H]
```

Both registers must be written in a single request (see the atomicity section).

---

### 64-Bit Types

A 64-bit integer or IEEE 754 double occupies **four registers**. Label the bytes **A B C D E F G H** from most to least significant. The principle is identical to the 32-bit case, but more permutations exist in practice.

Using the value `0x0102030405060708` (A=`01` through H=`08`):

| Layout | Reg N | Reg N+1 | Reg N+2 | Reg N+3 | Description |
| --- | --- | --- | --- | --- | --- |
| ABCDEFGH | `0x0102` | `0x0304` | `0x0506` | `0x0708` | MSW first, standard byte order |
| GHEFCDAB | `0x0708` | `0x0506` | `0x0304` | `0x0102` | LSW first (full word reversal), standard byte order |
| BADCFEHG | `0x0201` | `0x0403` | `0x0605` | `0x0807` | MSW first, bytes swapped in each register |
| HGFEDCBA | `0x0807` | `0x0605` | `0x0403` | `0x0201` | LSW first, bytes swapped (fully little-endian) |

Some devices use unusual word permutations, such as swapping only pairs of words. Verify against a known value.

The 64-bit integer formula for MSW-first order generalizes as:

$$V = \sum_{i=0}^{N-1} R_i \cdot 2^{16(N-1-i)}$$

and for LSW-first order:

$$V = \sum_{i=0}^{N-1} R_i \cdot 2^{16i}$$

where $N$ is the number of registers and $R_i$ is the register at offset $i$ from the starting address.

---

### Other Multi-Register and Packed Types

| Type | Registers | Typical encoding | Notes |
| --- | --- | --- | --- |
| uint48 / int48 | 3 | $V = R_0 \cdot 2^{32} + R_1 \cdot 2^{16} + R_2$ (MSW first) | Used for large energy accumulators; word order still varies |
| ASCII string | $\lceil L/2 \rceil$ | Two characters per register, first character in high byte | Some devices put the first character in the low byte; padding is often `0x00` or `0x20` |
| Packed BCD | 1 per 4 digits | Each nibble is one decimal digit | `0x1234` means 1234; two registers `0x1234, 0x5678` mean 12345678 |
| Unix timestamp | 2 | uint32 seconds since 1970-01-01 UTC | `1700000000` is `0x6553F100`, giving registers `0x6553, 0xF100` in ABCD |
| Multi-field date/time | 3–7 | One register per field (year, month, day, hour, minute, second) or fields packed into bytes | Entirely vendor-defined |
| Fixed-point scaled | 1–2 | Integer with scale factor | $x = \text{raw} \cdot k + b$ |
| Bit field | 1–2 | Flags, bit 0 as least significant bit | 32-bit flag words follow the same word-order rules |
| Float16 / Q-format | 1 | Half-precision float or fixed-point with fixed fractional bits | Rare; follow the device manual |

**Example (string)**

The string `"Modbus"` is `4D 6F 64 62 75 73`.

| Packing | Registers |
| --- | --- |
| First character in high byte (common) | `0x4D6F`, `0x6462`, `0x7573` |
| First character in low byte (byte-swapped) | `0x6F4D`, `0x6264`, `0x7375` |

**Example (scaled value)**

An energy counter stored as a uint32 in units of 0.01 kWh with raw value $1{,}234{,}567$ represents:

$$E = 1{,}234{,}567 \cdot 0.01 = 12{,}345.67 \text{ kWh}$$

**Counter rollover.** For a free-running 32-bit counter, compute deltas modulo $2^{32}$:

$$\Delta = (V_{\text{new}} - V_{\text{old}}) \bmod 2^{32}$$

**Sentinel values.** Many devices report "invalid" or "not available" using special raw values such as `0x7FFF`, `0x8000`, `0xFFFF`, or float NaN (`0x7FC00000`). These are device-defined; check the register map before treating them as measurements.

---

### Decoding Pipeline

```mermaid
flowchart LR
    A["Wire bytes: big-endian per register"] --> B["16-bit registers R0 to Rn-1"]
    B --> C{"Word order"}
    C -- "MSW first" --> D["Keep register sequence"]
    C -- "LSW first" --> E["Reverse register sequence"]
    D --> F{"Byte order within register"}
    E --> F
    F -- "Standard" --> G["Keep high and low byte"]
    F -- "Swapped" --> H["Swap high and low byte"]
    G --> I["Canonical big-endian byte string"]
    H --> I
    I --> J["Interpret type: int, uint, float, double, string"]
    J --> K["Apply scale and offset"]
```

The pipeline normalizes every device convention into a canonical big-endian byte string. A single parameterized decoder then handles all layouts.

---

### Implementation: Python

#### Parameterized Encoder and Decoder

```python
import struct

def decode(regs, fmt, word_order="big", byte_order="big"):
    """
    regs: list of 16-bit register values (as read from the device)
    fmt: struct code in big-endian terms: 'f','d','I','i','Q','q'
    word_order: 'big' = MSW first, 'little' = LSW first
    byte_order: 'big' = standard, 'little' = bytes swapped inside each register
    """
    words = list(regs) if word_order == "big" else list(reversed(regs))
    raw = b"".join(w.to_bytes(2, byte_order) for w in words)
    return struct.unpack(">" + fmt, raw)[0]

def encode(value, fmt, word_order="big", byte_order="big"):
    raw = struct.pack(">" + fmt, value)
    words = [int.from_bytes(raw[i:i + 2], byte_order) for i in range(0, len(raw), 2)]
    return words if word_order == "big" else list(reversed(words))

LAYOUTS = {
    "ABCD": ("big", "big"),
    "BADC": ("big", "little"),
    "CDAB": ("little", "big"),
    "DCBA": ("little", "little"),
}

for name, (wo, bo) in LAYOUTS.items():
    regs = encode(123.456, "f", wo, bo)
    print(name, [f"0x{r:04X}" for r in regs],
          round(decode(regs, "f", wo, bo), 3))
```

**Output**

```text
ABCD ['0x42F6', '0xE979'] 123.456
BADC ['0xF642', '0x79E9'] 123.456
CDAB ['0xE979', '0x42F6'] 123.456
DCBA ['0x79E9', '0xF642'] 123.456
```

#### Layout Detection by Plausible Range

```python
def detect_layout(regs, fmt, lo, hi):
    hits = []
    for wo in ("big", "little"):
        for bo in ("big", "little"):
            v = decode(regs, fmt, wo, bo)
            if v == v and lo <= v <= hi:      # v == v excludes NaN
                hits.append((wo, bo, round(v, 3)))
    return hits

print(detect_layout([0xE979, 0x42F6], "f", 0.0, 1000.0))
```

**Output**

```text
[('little', 'big', 123.456)]
```

A unique hit is only a **candidate**. Confirm with several distinct values, including negative and large ones.

#### Reading with pymodbus

```python
from pymodbus.client import ModbusTcpClient

client = ModbusTcpClient("192.168.1.50", port=502)
client.connect()
rr = client.read_holding_registers(address=0x0010, count=2, slave=1)
if not rr.isError():
    value = decode(rr.registers, "f", word_order="little", byte_order="big")
    print(value)
client.close()
```

[Inference] Recent pymodbus 3.x releases provide `convert_from_registers` and `convert_to_registers` helpers on the client with a `word_order` argument, and older releases provided `BinaryPayloadDecoder`/`BinaryPayloadBuilder`, which are deprecated in newer versions. API names, argument names (`slave` vs `unit` vs `device_id`), and byte-order support vary between versions, so a small self-contained helper like the one above avoids version dependence.

---

### Implementation: C

```c
#include <stdint.h>
#include <string.h>

static inline uint16_t swap16(uint16_t v)
{
    return (uint16_t)((v >> 8) | (v \<\< 8));
}

/* word_msw_first: 1 = register[0] holds the most significant word
   byte_swapped:   1 = bytes inside each register are swapped        */
static inline uint32_t mb_regs_to_u32(const uint16_t r[2],
                                      int word_msw_first,
                                      int byte_swapped)
{
    uint16_t hi = word_msw_first ? r[0] : r[1];
    uint16_t lo = word_msw_first ? r[1] : r[0];
    if (byte_swapped) {
        hi = swap16(hi);
        lo = swap16(lo);
    }
    return ((uint32_t)hi << 16) | lo;
}

static inline float mb_u32_to_float(uint32_t u)
{
    float f;
    memcpy(&f, &u, sizeof f);   /* avoids strict-aliasing violations */
    return f;
}

static inline void mb_float_to_regs(float f, uint16_t r[2],
                                    int word_msw_first, int byte_swapped)
{
    uint32_t u;
    memcpy(&u, &f, sizeof u);
    uint16_t hi = (uint16_t)(u \>\> 16);
    uint16_t lo = (uint16_t)(u & 0xFFFFu);
    if (byte_swapped) { hi = swap16(hi); lo = swap16(lo); }
    r[0] = word_msw_first ? hi : lo;
    r[1] = word_msw_first ? lo : hi;
}
```

**Key Points**

- Combine registers with explicit shifts instead of casting a `uint16_t` array to `uint32_t *`. Pointer casts depend on host endianness and alignment and can violate strict aliasing.
- The `memcpy` float conversion assumes the platform's `float` is IEEE 754 binary32 and that integer and floating-point byte orders agree, which is true on mainstream platforms. [Inference] Exotic targets may differ.

---

### Request Sizing and Register Count

Because Modbus limits the registers per request, the number of multi-register values per transaction is bounded:

$$N_{\text{read}} = \left\lfloor \frac{125}{k} \right\rfloor \qquad N_{\text{write}} = \left\lfloor \frac{123}{k} \right\rfloor$$

where $k$ is the number of registers per value.

| Type | $k$ | Max values per read | Max values per write |
| --- | --- | --- | --- |
| int16 / uint16 | 1 | 125 | 123 |
| int32 / float32 | 2 | 62 | 61 |
| int48 | 3 | 41 | 41 |
| int64 / float64 | 4 | 31 | 30 |

Individual devices may enforce lower limits, and exceeding them typically produces exception `0x03` (Illegal Data Value) or `0x02` (Illegal Data Address).

**Key Points**

- A 32-bit value at starting address $A$ occupies addresses $A$ and $A+1$. The next 32-bit value starts at $A+2$.
- Documentation often lists a pair as "40001–40002" (1-based, with a 4xxxx prefix). The protocol address is `0x0000`. Mixing the two conventions causes off-by-one errors that look like byte-order problems.

---

### Atomicity and Consistency

The protocol does not guarantee that two registers are sampled at the same instant.

- **Reads in separate requests** can produce **torn values**. If a counter rolls from `0x0000FFFF` to `0x00010000` between a read of the low word and a read of the high word, the client may assemble `0x0000_0000` or `0x0001_FFFF`.
- **Reads within one request** are normally consistent, because most devices copy the registers from a snapshot or from a single critical section. [Inference] This is implementation-dependent and not mandated by the specification.
- **Writes** should use FC `0x10` with all registers in a single request. Two FC `0x06` writes expose an intermediate state where only half of the value has changed. For setpoints, this can briefly produce an unintended value.

**Recommended practice**

1. Read all registers of a value in a single request.
2. For free-running counters on devices without snapshot guarantees, read twice and compare the high words, retrying if they differ.
3. Write multi-register setpoints with FC `0x10`.

---

### Alignment and Partial Access

Some devices restrict how multi-register values may be accessed:

- A request that starts in the **middle** of a 32-bit value (for example, reading only the second register) may return exception `0x02`, or may return meaningless data.
- Some devices require the starting address to be even for 32-bit values and a multiple of four for 64-bit values.
- A write that covers only half of a value may be rejected or may be applied as a partial update.

Device behavior varies, so confirm access rules in the register map.

---

### Determining the Layout of an Unknown Device

```mermaid
flowchart TD
    A["Read N registers at the documented address"] --> B["Decode with all four layouts"]
    B --> C{"Exactly one layout gives a plausible value?"}
    C -- Yes --> D["Candidate layout identified"]
    C -- No --> E{"Known test value available or writable?"}
    E -- Yes --> F["Compare raw registers with expected pattern"]
    E -- No --> G["Vary the process value and observe which register changes fastest"]
    F --> D
    G --> D
    D --> H["Confirm with two or more distinct values including negative and large"]
    H --> I["Record layout in the device profile"]
```

**Techniques**

1. **Consult the manual.** Look for explicit statements such as "32-bit values are transmitted low word first".
2. **Use a known test value.** Write or force $1.0$ and compare the registers against the float32 pattern table: ABCD `3F80 0000`, BADC `803F 0000`, CDAB `0000 3F80`, DCBA `0000 803F`.
3. **Check small integers.** A small positive counter has a high word of `0x0000`. If the first register is `0x0000` and the second varies, the layout is MSW first. If the first varies and the second is `0x0000`, the layout is LSW first.
4. **Observe volatility.** For a noisy float, the register holding the low mantissa bits fluctuates the most, while the register holding the sign and exponent barely changes. For a monotonic counter, the least significant word changes fastest.
5. **Check magnitudes.** Values on the order of $10^{20}$ or beyond, or tiny denormal values, for quantities such as voltage or temperature indicate a wrong layout.
6. **Distinguish byte swap from word swap.** If the exponent byte `0x42` or `0x43` (typical for values from tens to hundreds) appears in the high byte of the second register, only the word order is swapped. If it appears in the low byte of the first register, only the byte order is swapped.

---

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Assuming one layout for an entire device family | Some values correct, others absurd | Maintain per-point or per-model profiles; some devices mix layouts between points |
| Sign-extending the low word of an int32 | Off-by-65536 negative values | Mask with `0xFFFF` and treat the low word as unsigned |
| Casting a register array to a wider pointer | Works on one CPU, fails on another | Combine with explicit shifts or `memcpy` |
| Applying a byte swap on the host, then a second swap in the library | Double-swapped data | Apply each transformation exactly once and test on all target platforms |
| Off-by-one address base | Exception `0x02`, or data that appears shifted by one register | Check the 0-based vs 1-based convention first |
| Using NaN comparisons | Detection logic never matches | Test `v == v` or use `isnan` |
| Reading 64-bit values as two 32-bit reads | Torn values | Read all four registers in one request |
| Float precision loss | Counters stored as float32 lose integer precision above $2^{24} = 16{,}777{,}216$ | Prefer int32/int64 for large counters |
| Treating sentinel values as data | Spikes such as 32767 or `NaN` in trends | Filter documented invalid markers |

---

### Gateways and Protocol Converters

- A standard Modbus TCP-to-RTU gateway forwards register payloads without interpreting them, so the layout is determined by the end device.
- Some gateways, data concentrators, and PLC mapping tools provide **byte swap**, **word swap**, or **type conversion** options. These alter the register image, so the downstream client must decode according to the converted layout, not the original device's.
- When troubleshooting, capture frames on both sides of the gateway to determine where a swap occurs.

---

### Best Practices

1. **Document the layout explicitly** in every register map entry: register address, count, data type, word order, byte order, scale, units, and valid range.
2. **Prefer MSW-first with standard byte order (ABCD)** when designing new devices, as it matches the Modbus big-endian convention and is the least surprising to clients.
3. **Use a single canonical decoder** parameterized by word order and byte order, rather than ad-hoc swaps scattered through application code.
4. **Store the layout per device profile**, not as a global setting.
5. **Read and write multi-register values in single requests** to keep them consistent.
6. **Provide a test register or known constant** in firmware, for example a read-only float32 holding $123.456$ or a uint32 holding `0x12345678`, to make commissioning verification trivial.
7. **Validate after decoding** with range checks, NaN checks, and sentinel handling.
8. **Include unit tests** with all four layouts for each supported type.

---

### Conclusion

Modbus fixes only the byte order inside a single 16-bit register. Everything larger, including 32-bit integers, floats, 64-bit values, strings, and timestamps, depends on vendor conventions for **word order** and **byte order**. A 32-bit value has four common layouts (ABCD, BADC, CDAB, DCBA), and a 64-bit value has even more. Reliable integrations treat the layout as an explicit configuration property, decode through a single normalizing pipeline, confirm it with known test values, read and write multi-register quantities atomically within one request, and watch for related issues such as sign handling, address base, partial access, and sentinel values.

---

**Related Topics**

- Modbus Data Model: Coils, Discrete Inputs, Holding Registers, and Input Registers
- Modbus Addressing Conventions (0-based vs 1-based, 4xxxx notation)
- IEEE 754 Floating-Point Representation in Industrial Devices
- Two's Complement and Signed Integer Handling
- Modbus Function Codes for Register Access (FC 03, 04, 06, 16, 22, 23)
- Modbus Exception Responses
- Scaling, Engineering Units, and Fixed-Point Representation
- Modbus Register Map Documentation and Device Profiles
- Modbus Gateways and Data Concentrators
- Endianness in Other Industrial Protocols (EtherNet/IP, PROFINET, OPC UA, S7)
- Polling Strategies and Consistent Data Snapshots
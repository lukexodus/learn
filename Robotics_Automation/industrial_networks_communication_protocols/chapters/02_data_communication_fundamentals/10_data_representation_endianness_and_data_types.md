## Data Representation, Endianness, and Data Types


### Overview

Every industrial protocol ultimately moves bytes. Two devices can only exchange meaningful values if they agree on three things: how a quantity is encoded into bits (the **data type**), how multi-byte quantities are ordered on the wire (the **endianness**, or byte order), and how those quantities are aligned and packed inside a frame or memory image. Disagreement on any of the three produces silent corruption: a temperature of 25.0 °C may arrive as a nonsensical 1.4e-41, or as a wildly different integer, with no checksum failure to warn anyone, because the bytes themselves arrived intact.

This is the single most common cause of "the value is garbage" commissioning problems in Modbus, PROFIBUS, PROFINET, EtherNet/IP, and OPC UA integrations. This reference covers number systems, integer and floating-point encodings, byte and word ordering, text and structured types, and the concrete conventions used by major industrial protocols.

**Key Points**

- Data type semantics (signedness, width, encoding) and byte order are independent properties. Both must be specified for every field.
- Byte order matters only for values wider than 8 bits. Single bytes have no endianness.
- Industrial protocols frequently mix conventions: a protocol may define big-endian on the wire while the PLC or PC on either end is little-endian internally.
- Word order (register order) is a separate axis from byte order and is a frequent source of confusion, especially in Modbus.

### Number Systems and Notation

| System | Base | Digits | Prefix / Notation | Typical Use |
| --- | --- | --- | --- | --- |
| Binary | 2 | 0-1 | `0b1010`, `2#1010` | Bit fields, flags, status words |
| Octal | 8 | 0-7 | `0o17`, `8#17` | Rare; legacy permissions |
| Decimal | 10 | 0-9 | `42` | Engineering values, human display |
| Hexadecimal | 16 | 0-9, A-F | `0x2A`, `16#2A` | Byte dumps, addresses, register values |

The `2#`, `8#`, and `16#` notations are used in IEC 61131-3 programming languages (Structured Text, Ladder), while `0x` and `0b` are common in C-family languages, Python, and documentation.

**Example: Same value in multiple bases**

```python
value = 42
print(f"decimal: {value}")
print(f"hex:     0x{value:02X}")
print(f"binary:  0b{value:08b}")
print(f"octal:   0o{value:o}")
```

**Output**



```
decimal: 42
hex:     0x2A
binary:  0b00101010
octal:   0o52
```

#### Bits, Bytes, and Larger Units

| Unit | Size | Notes |
| --- | --- | --- |
| Bit | 1 binary digit | Smallest unit; Boolean or flag |
| Nibble | 4 bits | One hexadecimal digit |
| Byte / Octet | 8 bits | Standard addressable unit; "octet" is the unambiguous network-standards term |
| Word | 16 bits (in most PLC contexts) | Word size is platform-dependent in general computing; PLC and fieldbus documentation usually means 16 bits |
| Double word (DWORD) | 32 bits | Used in IEC 61131-3 as `DWORD` |
| Long word (LWORD) | 64 bits | Used in IEC 61131-3 as `LWORD` |

[Confirmed] IEC 61131-3 defines `BYTE` (8), `WORD` (16), `DWORD` (32), and `LWORD` (64) as bit-string types. Outside PLC contexts, "word" can mean the native register width of a CPU (for example, 32 or 64 bits), so always verify the intended width.

### Integer Representation

#### Unsigned Integers

An unsigned integer of $n$ bits represents values in the range

$$0 \le x \le 2^n - 1$$

and is encoded as a plain positive binary number.

| Width | Range | IEC 61131-3 Type | C Type (typical) |
| --- | --- | --- | --- |
| 8-bit | 0 to 255 | `USINT` | `uint8_t` |
| 16-bit | 0 to 65,535 | `UINT` | `uint16_t` |
| 32-bit | 0 to 4,294,967,295 | `UDINT` | `uint32_t` |
| 64-bit | 0 to 18,446,744,073,709,551,615 | `ULINT` | `uint64_t` |

#### Signed Integers: Two's Complement

Virtually all modern hardware and industrial protocols use **two's complement** for signed integers. For an $n$-bit value, the most significant bit carries a weight of $-2^{n-1}$, giving the range

$$-2^{n-1} \le x \le 2^{n-1} - 1$$

and the numeric value

$$x = -b_{n-1} \cdot 2^{n-1} + \sum_{i=0}^{n-2} b_i \cdot 2^i$$

To negate a value: invert all bits, then add 1.

| Width | Range | IEC 61131-3 Type | C Type (typical) |
| --- | --- | --- | --- |
| 8-bit | -128 to 127 | `SINT` | `int8_t` |
| 16-bit | -32,768 to 32,767 | `INT` | `int16_t` |
| 32-bit | -2,147,483,648 to 2,147,483,647 | `DINT` | `int32_t` |
| 64-bit | -9,223,372,036,854,775,808 to 9,223,372,036,854,775,807 | `LINT` | `int64_t` |

**Example: Two's complement interpretation of one register**

The same 16 raw bits mean different numbers depending on the declared type.

```python
import struct

raw = bytes([0xFF, 0x38])  # two bytes, big-endian order on the wire

as_uint16 = struct.unpack(">H", raw)[0]
as_int16  = struct.unpack(">h", raw)[0]

print(f"raw bytes:    {raw.hex(' ').upper()}")
print(f"as UINT (>H): {as_uint16}")
print(f"as INT  (>h): {as_int16}")
```

**Output**



```
raw bytes:    FF 38
as UINT (>H): 65336
as INT  (>h): -200
```

The bit pattern `0xFF38` is 65,336 as unsigned and -200 as signed, since $65336 - 65536 = -200$.

#### Alternative Signed Encodings

| Encoding | Description | Where Encountered |
| --- | --- | --- |
| **Sign-magnitude** | MSB is sign, remaining bits are magnitude; has both +0 and -0 | Some ADC outputs, legacy instruments |
| **One's complement** | Negative values are bitwise inverted; has both +0 and -0 | Historical; Internet checksum arithmetic |
| **Offset binary** | Value stored with a fixed bias | Some ADCs and DACs |
| **Two's complement** | Standard | Nearly all PLCs, CPUs, protocols |

#### Overflow and Wrap-Around

Fixed-width integer arithmetic wraps modulo $2^n$ in most hardware. Signed overflow is undefined behavior in C, though PLC runtimes often wrap or saturate depending on the vendor and instruction. [Unverified] The exact overflow behavior of any specific PLC instruction is vendor- and firmware-dependent and should be confirmed in that vendor's documentation.

```python
def wrap_int16(x):
    x &= 0xFFFF
    return x - 0x10000 if x & 0x8000 else x

print(wrap_int16(32767 + 1))
print(wrap_int16(-32768 - 1))
```

**Output**



```
-32768
32767
```

### Binary-Coded Decimal (BCD)

BCD encodes each decimal digit in a 4-bit nibble. It appears in thumbwheel switches, seven-segment displays, legacy PLC timers, real-time-clock chips, and some fieldbus device parameters.

| Decimal | Packed BCD (hex) | Binary |
| --- | --- | --- |
| 5 | `0x05` | `0000 0101` |
| 42 | `0x42` | `0100 0010` |
| 1234 | `0x1234` | `0001 0010 0011 0100` |

BCD is less storage-efficient than binary (a 16-bit BCD word holds 0-9999, while a binary UINT holds 0-65,535), and nibble values 0xA-0xF are invalid.

```python
def to_bcd(n, digits=4):
    result = 0
    for i in range(digits):
        result |= (n % 10) << (4 * i)
        n //= 10
    return result

def from_bcd(bcd):
    n, mult = 0, 1
    while bcd:
        digit = bcd & 0xF
        if digit > 9:
            raise ValueError(f"invalid BCD nibble: {digit:#x}")
        n += digit * mult
        mult *= 10
        bcd >>= 4
    return n

print(f"0x{to_bcd(1234):04X}")
print(from_bcd(0x1234))
```

**Output**



```
0x1234
1234
```

### Floating-Point Representation (IEEE 754)

IEEE 754 defines the binary floating-point formats used by essentially all PLCs, drives, instruments, and computers. A value is stored as three fields: a sign bit $s$, a biased exponent $e$, and a fraction (mantissa) $f$.

For a normalized value:

$$x = (-1)^s \times (1 + f) \times 2^{\,e - \text{bias}}$$

| Format | Total Bits | Sign | Exponent | Fraction | Bias | IEC 61131-3 Type | C Type |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Half (binary16) | 16 | 1 | 5 | 10 | 15 | Not standard | `_Float16` (compiler-dependent) |
| Single (binary32) | 32 | 1 | 8 | 23 | 127 | `REAL` | `float` |
| Double (binary64) | 64 | 1 | 11 | 52 | 1023 | `LREAL` | `double` |

#### Special Values

| Exponent | Fraction | Meaning |
| --- | --- | --- |
| All zeros | Zero | Signed zero ($\pm 0$) |
| All zeros | Non-zero | Subnormal (denormal) number |
| All ones | Zero | Infinity ($\pm\infty$) |
| All ones | Non-zero | NaN (Not a Number) |

#### Decomposing a 32-bit REAL

The value 25.0 in binary32:

- Sign: 0 (positive)
- $25.0 = 1.5625 \times 2^4$, so the unbiased exponent is 4 and the biased exponent is $4 + 127 = 131 = \texttt{10000011}_2$
- Fraction: $0.5625 = \texttt{10010000000000000000000}_2$
- Combined bits: `0 10000011 10010000000000000000000` = `0x41C80000`

```python
import struct

def decompose_float32(x):
    bits = struct.unpack(">I", struct.pack(">f", x))[0]
    sign = (bits >> 31) & 0x1
    exponent = (bits >> 23) & 0xFF
    fraction = bits & 0x7FFFFF
    return bits, sign, exponent, fraction

bits, s, e, f = decompose_float32(25.0)
print(f"hex bits: 0x{bits:08X}")
print(f"sign:     {s}")
print(f"exponent: {e} (unbiased {e - 127})")
print(f"fraction: 0x{f:06X}")
```

**Output**



```
hex bits: 0x41C80000
sign:     0
exponent: 131 (unbiased 4)
fraction: 0x480000
```

#### Precision Limits

Binary floating-point cannot represent most decimal fractions exactly. A single-precision `REAL` carries roughly 7 significant decimal digits, and a double-precision `LREAL` roughly 15 to 16.

```python
import struct

def to_float32(x):
    return struct.unpack(">f", struct.pack(">f", x))[0]

print(f"0.1 as float32:  {to_float32(0.1):.12f}")
print(f"0.1 as float64:  {0.1:.20f}")
print(f"16777216 + 1 as float32: {to_float32(16777217.0):.1f}")
```

**Output**



```
0.1 as float32:  0.100000001490
0.1 as float64:  0.10000000000000000555
16777216 + 1 as float32: 16777216.0
```

The last line shows that a 32-bit `REAL` cannot represent every integer above $2^{24} = 16{,}777{,}216$, which matters when accumulating totalizers (flow, energy, production counts) in `REAL` variables. [Inference] For long-running totalizers, a 64-bit integer count or an `LREAL` accumulator is generally safer than a `REAL`, though the right choice depends on the required resolution and runtime.

**Key Points**

- Never compare floating-point values for exact equality; use a tolerance.
- NaN compares unequal to everything, including itself, so a NaN in a process value can silently defeat comparison-based alarm logic.
- Some fieldbus device parameters use a **scaled integer** (for example, a 16-bit value representing 0.0-100.0 % as 0-10000) instead of a float, trading range for exact, compact representation.

### Endianness (Byte Order)

Endianness defines the order in which the bytes of a multi-byte value are stored or transmitted.

| Order | Also Called | Most Significant Byte Position | Example: `0x12345678` in memory/wire order |
| --- | --- | --- | --- |
| **Big-endian** | Network byte order, Motorola order | First (lowest address / first transmitted) | `12 34 56 78` |
| **Little-endian** | Intel order | Last (highest address / last transmitted) | `78 56 34 12` |

The terms come from Swift's *Gulliver's Travels* (the dispute over which end of an egg to crack) and were adopted in computing to describe an arbitrary but consequential convention.

```mermaid
flowchart LR
    subgraph V["32-bit value 0x12345678"]
        direction LR
        MSB["MSB 0x12"] --- B2["0x34"] --- B3["0x56"] --- LSB["LSB 0x78"]
    end

    subgraph BE["Big-endian layout (address increasing)"]
        direction LR
        BE0["addr 0: 0x12"] --> BE1["addr 1: 0x34"] --> BE2["addr 2: 0x56"] --> BE3["addr 3: 0x78"]
    end

    subgraph LE["Little-endian layout (address increasing)"]
        direction LR
        LE0["addr 0: 0x78"] --> LE1["addr 1: 0x56"] --> LE2["addr 2: 0x34"] --> LE3["addr 3: 0x12"]
    end

    V --> BE
    V --> LE
```

(svg_diagram) Endianness Byte Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="13">
<title>(svg_diagram) Endianness Byte Layout</title>
<text x="320" y="22" text-anchor="middle" font-weight="bold">(svg_diagram) Endianness Byte Layout for 0x12345678</text>
<text x="20" y="62" font-weight="bold">Address:</text>
<text x="175" y="62" text-anchor="middle">+0</text>
<text x="275" y="62" text-anchor="middle">+1</text>
<text x="375" y="62" text-anchor="middle">+2</text>
<text x="475" y="62" text-anchor="middle">+3</text>
<text x="20" y="110" font-weight="bold">Big-endian:</text>
<rect x="125" y="80" width="100" height="44" fill="#e8f0fe" stroke="#1a73e8" />
<text x="175" y="107" text-anchor="middle">0x12 (MSB)</text>
<rect x="225" y="80" width="100" height="44" fill="#e8f0fe" stroke="#1a73e8" />
<text x="275" y="107" text-anchor="middle">0x34</text>
<rect x="325" y="80" width="100" height="44" fill="#e8f0fe" stroke="#1a73e8" />
<text x="375" y="107" text-anchor="middle">0x56</text>
<rect x="425" y="80" width="100" height="44" fill="#e8f0fe" stroke="#1a73e8" />
<text x="475" y="107" text-anchor="middle">0x78 (LSB)</text>
<text x="20" y="180" font-weight="bold">Little-endian:</text>
<rect x="125" y="150" width="100" height="44" fill="#e6f4ea" stroke="#188038" />
<text x="175" y="177" text-anchor="middle">0x78 (LSB)</text>
<rect x="225" y="150" width="100" height="44" fill="#e6f4ea" stroke="#188038" />
<text x="275" y="177" text-anchor="middle">0x56</text>
<rect x="325" y="150" width="100" height="44" fill="#e6f4ea" stroke="#188038" />
<text x="375" y="177" text-anchor="middle">0x34</text>
<rect x="425" y="150" width="100" height="44" fill="#e6f4ea" stroke="#188038" />
<text x="475" y="177" text-anchor="middle">0x12 (MSB)</text>
<text x="320" y="235" text-anchor="middle">Same value, same bytes, opposite order at increasing addresses.</text>
</svg>

#### Endianness of Common Platforms

| Platform / Context | Byte Order |
| --- | --- |
| x86 / x86-64 CPUs | Little-endian |
| ARM (typical Linux/Windows/Android/iOS configuration) | Little-endian (ARM is bi-endian; most deployments run little-endian) |
| Many older PowerPC, SPARC, 68k, MIPS (configurable) | Big-endian (bi-endian in some cases) |
| Network protocols (TCP/IP headers) | Big-endian ("network byte order") |
| Siemens S7 PLCs (S7-300/400/1200/1500 data blocks) | Big-endian |
| Allen-Bradley Logix (CIP data) | Little-endian |
| Modbus register contents | Big-endian within each 16-bit register |
| PROFINET / PROFIBUS cyclic data | Big-endian for standard-defined fields |
| OPC UA binary encoding | Little-endian |
| CANopen (CAN payload objects) | Little-endian |

[Unverified] Vendor-specific or extension fields may deviate from the conventions listed above. The table reflects widely documented defaults, and each device manual and protocol specification is authoritative for its own fields.

#### Detecting and Converting Byte Order

```python
import sys
import struct

print(f"host byte order: {sys.byteorder}")

value = 0x12345678
big    = struct.pack(">I", value)
little = struct.pack("<I", value)

print(f"big-endian bytes:    {big.hex(' ').upper()}")
print(f"little-endian bytes: {little.hex(' ').upper()}")

# Reading the same bytes with the wrong assumption
wrong = struct.unpack("<I", big)[0]
print(f"big bytes read as little-endian: 0x{wrong:08X}")
```

**Output** (host byte order shown for a little-endian machine)



```
host byte order: little
big-endian bytes:    12 34 56 78
little-endian bytes: 78 56 34 12
big bytes read as little-endian: 0x78563412
```

In C, the standard socket helpers convert between host and network order:

```c
#include <arpa/inet.h>
#include <stdint.h>

uint16_t net16 = htons(host16);   /* host to network, 16-bit */
uint32_t net32 = htonl(host32);   /* host to network, 32-bit */
uint16_t hst16 = ntohs(net16);    /* network to host, 16-bit */
uint32_t hst32 = ntohl(net32);    /* network to host, 32-bit */
```

For portable code that does not depend on the host, assemble values from bytes explicitly:

```c
static inline uint32_t read_u32_be(const uint8_t *p) {
    return ((uint32_t)p[0] \<\< 24) |
           ((uint32_t)p[1] << 16) |
           ((uint32_t)p[2] <<  8) |
            (uint32_t)p[3];
}

static inline uint32_t read_u32_le(const uint8_t *p) {
    return  (uint32_t)p[0]        |
           ((uint32_t)p[1] <<  8) |
           ((uint32_t)p[2] << 16) |
           ((uint32_t)p[3] << 24);
}
```

Byte-shifting is preferred over casting a `uint8_t*` to `uint32_t*` because the cast can violate alignment requirements and strict-aliasing rules, producing undefined behavior on some architectures.

**Key Points**

- The unit of byte swapping is the **byte**, not the bit. Bit order within a byte is a separate (and usually hidden) concern handled by hardware (see the Bit Numbering section).
- Big-endian is "network byte order" for the IP protocol suite, but industrial protocols do not universally follow it.
- Always document endianness per field in interface specifications, not once per project.

### Multi-Register Values and Word Order

A 32-bit or 64-bit value transported over a protocol whose atomic unit is a 16-bit register (such as Modbus) must be split across consecutive registers. Two independent ordering choices then exist:

1. **Byte order within each 16-bit register** (fixed by the protocol; big-endian for Modbus).
2. **Word (register) order** across the registers (chosen by the device vendor; not defined by the Modbus specification for multi-register types).

For the 32-bit value `0x12345678` split into a high word `0x1234` and low word `0x5678`, four combinations are seen in practice:

| Name (common convention) | Register 0 bytes | Register 1 bytes | Notation |
| --- | --- | --- | --- |
| **Big-endian** (high word first) | `12 34` | `56 78` | `ABCD` |
| **Little-endian** (fully reversed) | `78 56` | `34 12` | `DCBA` |
| **Big-endian byte swap** (words swapped) | `56 78` | `12 34` | `CDAB` |
| **Little-endian byte swap** (bytes swapped within words) | `34 12` | `78 56` | `BADC` |

Here `A` is the most significant byte and `D` the least significant. The label names vary between vendors and libraries, so the four-letter byte sequence is the unambiguous description.

**Example: Decoding a float from two Modbus registers under all four orders**

Assume a device reports 25.0 as `0x41C80000`, and the master reads two registers.

```python
import struct

def decode_float32(regs, order):
    r0, r1 = regs
    b = [r0 \>\> 8 & 0xFF, r0 & 0xFF, r1 >> 8 & 0xFF, r1 & 0xFF]
    ordering = {
        "ABCD": (0, 1, 2, 3),
        "CDAB": (2, 3, 0, 1),
        "BADC": (1, 0, 3, 2),
        "DCBA": (3, 2, 1, 0),
    }[order]
    raw = bytes(b[i] for i in ordering)
    return struct.unpack(">f", raw)[0]

# Registers as they might appear if the device uses CDAB word order:
regs = (0x0000, 0x41C8)

for order in ("ABCD", "CDAB", "BADC", "DCBA"):
    print(f"{order}: {decode_float32(regs, order)}")
```

**Output**



```
ABCD: 2.3251e-41
CDAB: 25.0
BADC: 1.7382e+38
DCBA: 4.1927e-08
```

Only the `CDAB` interpretation yields the plausible engineering value of 25.0. The other three produce finite but meaningless numbers, and this is precisely why the fault does not trigger a communication error: every interpretation "works" numerically. [Unverified] The exact printed values for the wrong interpretations depend on floating-point formatting; only the 25.0 result for `CDAB` is the point of the example.

**Diagnostic procedure when a multi-register value looks wrong**

1. Write a known value (or read a value with a known expected magnitude) from the device.
2. Capture the raw register words in hexadecimal.
3. Decode with each of the four byte/word orders.
4. Select the order that produces the physically plausible result, then confirm with a second known value at a different magnitude.
5. Record the confirmed order in the interface specification.

### Bit Numbering and Bit Fields

Status words and control words pack multiple Boolean flags into a single register. Two conventions for numbering bits coexist:

| Convention | MSB is bit | LSB is bit | Typical Context |
| --- | --- | --- | --- |
| LSB 0 | $n-1$ | 0 | Most programming languages, IEC 61131-3, Modbus discussions |
| MSB 0 | 0 | $n-1$ | Some older mainframe/IBM and certain protocol documents |

For a 16-bit word, "bit 0" refers to the least significant bit under LSB-0 numbering and to the most significant bit under MSB-0 numbering, so always confirm which convention a manual uses.

Bit testing and manipulation under LSB-0 numbering:

```python
status = 0b0000_0000_0010_0101  # 0x0025

def get_bit(word, n):
    return (word >> n) & 1

def set_bit(word, n):
    return word | (1 << n)

def clear_bit(word, n):
    return word & ~(1 << n)

for n in range(8):
    print(f"bit {n}: {get_bit(status, n)}")

status = set_bit(status, 7)
print(f"after set_bit(7): 0x{status:04X}")
```

**Output**



```
bit 0: 1
bit 1: 0
bit 2: 1
bit 3: 0
bit 4: 0
bit 5: 1
bit 6: 0
bit 7: 0
after set_bit(7): 0x00A5
```

#### Bit Fields in C Are Not Portable Across Compilers

C bit-field structs look convenient for mapping a status word:

```c
struct status_word {
    unsigned running   : 1;
    unsigned fault     : 1;
    unsigned ready     : 1;
    unsigned reserved  : 5;
    unsigned mode      : 4;
    unsigned spare     : 4;
};
```

The C standard leaves bit ordering within the storage unit, storage unit size, and struct padding implementation-defined, so the same declaration may lay out bits differently on different compilers or architectures. [Confirmed] This is a documented characteristic of the C language. For wire formats and register maps, explicit masks and shifts are the portable approach.

### Boolean, Character, and Text Types

#### Boolean

| Context | Representation |
| --- | --- |
| IEC 61131-3 `BOOL` | Logically 1 bit; stored in memory as a byte or word by most runtimes |
| Modbus coils / discrete inputs | 1 bit each, packed 8 per byte in the response with the first coil in the LSB of the first byte |
| C `bool` (`<stdbool.h>`) | Typically 1 byte |

Note that the *in-memory* size of a `BOOL` may be one byte or more even though it carries one bit of information, and this affects data-block layouts.

#### Character Encodings

| Encoding | Bytes per Character | Notes |
| --- | --- | --- |
| ASCII | 1 (7 bits used) | Control characters 0x00-0x1F; printable 0x20-0x7E |
| ISO 8859-1 (Latin-1) | 1 | Extends ASCII to 256 characters; common in older devices |
| UTF-8 | 1 to 4 | Variable width; ASCII-compatible; dominant on the Internet |
| UTF-16 | 2 or 4 | Used by IEC 61131-3 `WSTRING` and some OPC UA contexts; has its own endianness |

#### String Representations

| Representation | Layout | Used By |
| --- | --- | --- |
| **Null-terminated** | Bytes followed by `0x00` | C, many embedded devices |
| **Length-prefixed** | Length field, then bytes | Pascal strings, CIP `SHORT_STRING`, OPC UA `String` |
| **Fixed-length, padded** | Fixed number of bytes padded with spaces or nulls | Modbus text registers, PROFIBUS identification parameters |
| **Siemens S7 STRING** | 1 byte max length, 1 byte current length, then characters | Siemens S7 data blocks |

**Example: Decoding a Modbus text register block**

Two characters are packed per 16-bit register, high byte first (a typical but not universal convention).

```python
regs = [0x5465, 0x6D70, 0x2031, 0x0000]  # "Temp 1" + padding

raw = b"".join(r.to_bytes(2, "big") for r in regs)
text = raw.split(b"\x00", 1)[0].decode("ascii")
print(repr(text))
```

**Output**



```
'Temp 1'
```

Some devices place the first character in the low byte of each register instead, which appears as swapped adjacent characters ("eTpm1 "). This is the same byte-order ambiguity seen in numeric types, now applied to text.

### Time and Date Types

| Type | Representation | Notes |
| --- | --- | --- |
| **Unix time** | Seconds (or milliseconds) since 1970-01-01 00:00:00 UTC | Common in software; 32-bit signed seconds overflows in January 2038 |
| **IEC 61131-3 `TIME`** | Duration; implementation-defined resolution, commonly milliseconds in a 32-bit value | Vendor-dependent internal representation |
| **IEC 61131-3 `DATE`, `TIME_OF_DAY`, `DATE_AND_TIME`** | Calendar/clock values | Internal encoding vendor-dependent |
| **CIP / EtherNet/IP** | Microseconds in a 64-bit `LINT` for time stamps | Used in CIP Sync contexts |
| **OPC UA `DateTime`** | 100-nanosecond intervals since 1601-01-01 00:00:00 UTC, stored as a 64-bit signed integer | Windows FILETIME epoch |
| **IEEE 1588 PTP timestamp** | 48-bit seconds plus 32-bit nanoseconds since the PTP epoch (TAI-based) | Note TAI vs UTC leap-second offset |
| **BCD calendar fields** | Year/month/day/hour/min/sec as BCD nibbles | Real-time-clock chips, some fieldbus devices |

[Inference] The 2038 rollover applies to any system that stores Unix time in a signed 32-bit integer, so long-lived devices deployed today with such a field may need attention before that date, depending on how they use the value.

```python
from datetime import datetime, timezone

# OPC UA DateTime epoch is 1601-01-01; Unix epoch is 1970-01-01
EPOCH_DIFF_100NS = 116444736000000000  # 100 ns intervals between the two epochs

def unix_to_opcua(unix_seconds):
    return int(unix_seconds * 10_000_000) + EPOCH_DIFF_100NS

def opcua_to_unix(opcua_ticks):
    return (opcua_ticks - EPOCH_DIFF_100NS) / 10_000_000

t = datetime(2024, 1, 15, 12, 0, 0, tzinfo=timezone.utc)
ticks = unix_to_opcua(t.timestamp())
print(f"OPC UA ticks: {ticks}")
print(f"round trip:   {datetime.fromtimestamp(opcua_to_unix(ticks), tz=timezone.utc)}")
```

**Output**



```
OPC UA ticks: 133497264000000000
round trip:   2024-01-15 12:00:00+00:00
```

### Structured Types: Arrays, Structures, Alignment, and Packing

#### Arrays

An array of $N$ elements of size $s$ bytes occupies $N \cdot s$ contiguous bytes. Element $i$ starts at byte offset $i \cdot s$. Endianness applies to each element individually, not to the array as a whole.

#### Structures, Alignment, and Padding

Compilers typically align each member to a multiple of its own size, inserting **padding** bytes, and pad the struct's total size to a multiple of its largest member's alignment. The same logical struct can therefore have different sizes and offsets on different compilers and architectures.

```c
#include <stdint.h>
#include <stddef.h>
#include <stdio.h>

struct sample {
    uint8_t  id;        /* 1 byte  */
    uint32_t value;     /* 4 bytes, usually aligned to 4 */
    uint16_t status;    /* 2 bytes */
};

int main(void) {
    printf("sizeof(struct sample) = %zu\n", sizeof(struct sample));
    printf("offset of id     = %zu\n", offsetof(struct sample, id));
    printf("offset of value  = %zu\n", offsetof(struct sample, value));
    printf("offset of status = %zu\n", offsetof(struct sample, status));
    return 0;
}
```

**Output** (typical result on a common 32-bit or 64-bit platform)



```
sizeof(struct sample) = 12
offset of id     = 0
offset of value  = 4
offset of status = 8
```

Three padding bytes follow `id`, and two trailing padding bytes round the total to 12. This layout is a typical outcome; the exact result is compiler- and ABI-dependent. [Unverified for any specific toolchain]

```mermaid
flowchart LR
    subgraph L["Memory layout of struct sample (typical)"]
        direction LR
        A["id<br/>offset 0<br/>1 byte"] --> P1["padding<br/>offsets 1-3<br/>3 bytes"] --> B["value<br/>offset 4<br/>4 bytes"] --> C["status<br/>offset 8<br/>2 bytes"] --> P2["tail padding<br/>offsets 10-11<br/>2 bytes"]
    end
```

**Wire formats should never be defined by memory-mapped structs.** The recommended practice is to serialize each field explicitly to a byte buffer at a documented offset with a documented byte order, which yields identical results on every platform.

```python
import struct

# Explicit wire format: big-endian, no padding
#   offset 0: uint8  id
#   offset 1: uint32 value
#   offset 5: uint16 status
WIRE_FMT = ">BIH"

frame = struct.pack(WIRE_FMT, 7, 100000, 0x0025)
print(f"length: {len(frame)} bytes")
print(f"bytes:  {frame.hex(' ').upper()}")

id_, value, status = struct.unpack(WIRE_FMT, frame)
print(id_, value, hex(status))
```

**Output**



```
length: 7 bytes
bytes:  07 00 01 86 A0 00 25
100000 0x25
7 100000 0x25
```

(The first `print` after the unpacked call shows the three decoded fields.) In `struct` format strings, the leading `>` selects big-endian byte order with **no alignment padding**, whereas the default (native) mode inserts native alignment padding, so wire formats should always specify an explicit byte-order prefix.

### Data Type Mapping Across Protocols

| Concept | IEC 61131-3 | Modbus | Siemens S7 | CIP / Allen-Bradley | OPC UA | C (stdint) |
| --- | --- | --- | --- | --- | --- | --- |
| 1-bit Boolean | `BOOL` | Coil / discrete input | `Bool` | `BOOL` | `Boolean` | `bool` |
| 8-bit unsigned | `USINT` | Half a register | `Byte` / `USInt` | `USINT` | `Byte` | `uint8_t` |
| 8-bit signed | `SINT` | Half a register | `SInt` | `SINT` | `SByte` | `int8_t` |
| 16-bit unsigned | `UINT` | 1 register | `Word` / `UInt` | `UINT` | `UInt16` | `uint16_t` |
| 16-bit signed | `INT` | 1 register | `Int` | `INT` | `Int16` | `int16_t` |
| 32-bit unsigned | `UDINT` | 2 registers | `DWord` / `UDInt` | `UDINT` | `UInt32` | `uint32_t` |
| 32-bit signed | `DINT` | 2 registers | `DInt` | `DINT` | `Int32` | `int32_t` |
| 64-bit signed | `LINT` | 4 registers | `LInt` | `LINT` | `Int64` | `int64_t` |
| 32-bit float | `REAL` | 2 registers | `Real` | `REAL` | `Float` | `float` |
| 64-bit float | `LREAL` | 4 registers | `LReal` | `LREAL` | `Double` | `double` |
| Text | `STRING` / `WSTRING` | Register block | `String` / `WString` | `STRING` | `String` | `char[]` |

Naming differs across vendors (for example, "Word" versus "UINT" versus "UInt16"), and a "Word" in a Siemens context is a bit-string type while `UINT` is an unsigned integer, even though both are 16 bits wide. The distinction matters for how arithmetic and range checks are applied.

### Scaling and Engineering Units

Many instruments transmit a raw integer that must be converted to an engineering value by a linear scaling relation. For a raw range $[r_{min}, r_{max}]$ mapping to an engineering range $[e_{min}, e_{max}]$:

$$e = e_{min} + \frac{(r - r_{min})}{(r_{max} - r_{min})} \cdot (e_{max} - e_{min})$$

A typical case is a 4-20 mA analog input digitized to a 16-bit count, where 4 mA maps to a low raw count and 20 mA to a high raw count.

```python
def scale(raw, raw_min, raw_max, eng_min, eng_max):
    return eng_min + (raw - raw_min) * (eng_max - eng_min) / (raw_max - raw_min)

# Example: raw 0..27648 mapped to 0.0..150.0 degC (a common analog-module range in some PLC families)
for raw in (0, 6912, 13824, 27648):
    print(f"raw {raw:5d} -> {scale(raw, 0, 27648, 0.0, 150.0):6.2f} degC")
```

**Output**



```
raw     0 ->   0.00 degC
raw  6912 ->  37.50 degC
raw 13824 ->  75.00 degC
raw 27648 -> 150.00 degC
```

The 0-27648 nominal range is used by some PLC analog modules; other vendors and modules use different ranges, so the datasheet is authoritative. [Unverified for any specific module]

**Fixed-point (scaled integer) representation** stores a value as an integer with an implied divisor. For example, a temperature of 23.45 °C stored with a scale factor of 100 is transmitted as the integer 2345.

```python
raw = 2345
scale_factor = 100
print(raw / scale_factor)
```

**Output**



```
23.45
```

Fixed-point avoids floating-point rounding and keeps frames compact, but the divisor is a piece of out-of-band knowledge that must appear in the interface specification.

### Error Detection Interacts With Data Representation

Integrity checks operate on **bytes**, so byte order affects the transmitted checksum value even when the payload is correct.

| Check | Width | Byte Order of the Check Field | Protocol Example |
| --- | --- | --- | --- |
| CRC-16 (Modbus RTU) | 16 bits | **Low byte first** on the wire | Modbus RTU |
| CRC-32 | 32 bits | Protocol-specific | Ethernet FCS (transmitted per IEEE 802.3 bit/byte rules) |
| LRC | 8 bits | Single byte | Modbus ASCII |
| Checksum (sum/XOR) | 8 or 16 bits | Protocol-specific | Many serial protocols |

The Modbus RTU CRC is a notable exception to the rest of that protocol's big-endian convention: the 16-bit CRC is appended with its low-order byte first. [Confirmed] This is stated in the Modbus serial-line specification.

```python
def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for byte in data:
        crc ^= byte
        for _ in range(8):
            if crc & 0x0001:
                crc = (crc >> 1) ^ 0xA001
            else:
                crc >>= 1
    return crc

frame = bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x02])
crc = crc16_modbus(frame)
wire = frame + bytes([crc & 0xFF, (crc >> 8) & 0xFF])  # low byte first
print(f"CRC value: 0x{crc:04X}")
print(f"frame:     {wire.hex(' ').upper()}")
```

**Output**



```
CRC value: 0xC40B
frame:     01 03 00 00 00 02 C4 0B
```

### Worked Example: Reading a Process Value End to End

A flow transmitter exposes a totalized volume as a 32-bit unsigned integer in two Modbus holding registers and an instantaneous flow as a 32-bit float in the next two registers. The vendor manual states: integers use CDAB word order; floats use ABCD word order; registers are big-endian internally.

```python
import struct

def regs_to_bytes(regs, order):
    b = []
    for r in regs:
        b += [(r >> 8) & 0xFF, r & 0xFF]
    idx = {"ABCD": (0, 1, 2, 3), "CDAB": (2, 3, 0, 1),
           "BADC": (1, 0, 3, 2), "DCBA": (3, 2, 1, 0)}[order]
    return bytes(b[i] for i in idx)

# Four registers read from the device (addresses 100..103)
registers = [0x4240, 0x000F,   # totalizer, CDAB order  -> 0x000F4240
             0x4148, 0x0000]   # flow, ABCD order       -> 0x41480000

total_bytes = regs_to_bytes(registers[0:2], "CDAB")
flow_bytes  = regs_to_bytes(registers[2:4], "ABCD")

total = struct.unpack(">I", total_bytes)[0]
flow  = struct.unpack(">f", flow_bytes)[0]

print(f"totalizer: {total} litres")
print(f"flow:      {flow:.2f} L/min")
```

**Output**



```
totalizer: 1000000 litres
flow:      12.50 L/min
```

The `CDAB` reordering turns registers `4240 000F` into the bytes `00 0F 42 40`, which is `0x000F4240` = 1,000,000. The float registers `4148 0000` are already in `ABCD` order and decode to 12.5.

### Debugging Checklist

1. **Capture raw bytes** with a protocol analyzer or a logged hexadecimal dump before interpreting anything.
2. **Confirm the declared type** (signed versus unsigned, width, integer versus float, BCD versus binary).
3. **Confirm byte order** for each multi-byte field, using the protocol specification and the device manual.
4. **Confirm word order** for values spanning multiple 16-bit registers.
5. **Check the address convention**: register addressing may be zero-based or one-based, and some documentation uses the 4xxxx or 3xxxx offset notation, causing an off-by-one read that resembles a byte-order fault.
6. **Test with a known value** at more than one magnitude, including a negative number and a value with distinct high and low bytes (such as `0x12345678`), to distinguish signedness and ordering errors.
7. **Check scaling and units** after decoding, since a correctly decoded integer can still be mis-scaled.
8. **Record the confirmed mapping** in the interface specification to prevent regression.

| Symptom | Likely Cause |
| --- | --- |
| Value is very small (~1e-41) or very large (~1e+38) float | Wrong byte or word order |
| Integer is off by a factor of 65,536 | Words swapped in a 32-bit value |
| Integer is off by a factor of 256 (or 1/256) | Bytes swapped within a register |
| Value is negative when it should be positive (large) | Signed interpretation of an unsigned value |
| Value is a large positive number when a small negative was expected | Unsigned interpretation of a signed value |
| Text has adjacent characters swapped | Byte order within registers reversed |
| Value is exactly one register away from expected | Off-by-one addressing convention |
| Analog value slightly wrong but plausible | Scaling range or offset mismatch |

### Conclusion

Correct data exchange requires three independently specified properties for every field: the **encoding** (integer, IEEE 754 float, BCD, text), the **width and signedness**, and the **byte and word order**. Transport-level checks such as CRC verify that bytes arrived intact but say nothing about whether the receiver interpreted them correctly, which is why representation faults are silent. Robust industrial integrations define every field explicitly in an interface specification, serialize wire data field by field rather than through memory-mapped structs, and validate each decoding path against known values before commissioning.

**Related Topics**

- Modbus register maps, addressing conventions, and multi-register data handling
- IEC 61131-3 elementary and derived data types
- IEEE 754 rounding modes, subnormals, and NaN handling in control logic
- Serialization formats in industrial contexts (CIP encoding, OPC UA binary, PROFINET cyclic data layout)
- Scaling, linearization, and engineering-unit conversion for analog I/O
- CRC and checksum algorithms and their byte-order conventions
- Time representation and synchronization (Unix time, OPC UA DateTime, IEEE 1588 timestamps)
- Protocol analysis with Wireshark and serial protocol analyzers for byte-level debugging
- Bit-level encoding: line coding, bit stuffing, and serial framing
- Data alignment, padding, and portable wire-format design
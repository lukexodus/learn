## Endianness and Data Representation


### Introduction

On any industrial network, the data actually transmitted is a sequence of **octets** (8-bit bytes). **Data representation** is the set of rules that map engineering values (a temperature, a counter, a recipe name, a timestamp, a set of alarm flags) onto those octets and back. **Endianness** is the rule that decides in which order the octets of a multi-byte value appear.

Representation errors are dangerous because they are usually **silent**. A frame with swapped bytes still has a valid checksum, passes every link-layer check and is delivered correctly. The receiver simply decodes the wrong number. A pressure of 25.5 bar can become a tiny denormal number, a value near $-5\times10^{7}$, or a plausible but wrong reading.

Data representation covers these areas:

- **Ordering**: byte order, word order within multi-register values, bit order and bit numbering.
- **Number formats**: unsigned and signed integers, IEEE 754 floating point, fixed-point and scaled integers, BCD.
- **Encodings**: strings and character sets, timestamps, serialization formats.
- **Layout**: alignment, padding, bit fields and register or process-image maps.

```mermaid
flowchart LR
    DR["Data Representation"] --> BO["Ordering"]
    DR --> NF["Number formats"]
    DR --> EN["Encodings"]
    DR --> LA["Layout"]
    BO --> B1["Byte order - endianness"]
    BO --> B2["Word order in multi-register values"]
    BO --> B3["Bit order and bit numbering"]
    NF --> N1["Signed and unsigned integers"]
    NF --> N2["IEEE 754 floating point"]
    NF --> N3["Fixed point and scaled integers"]
    NF --> N4["BCD"]
    EN --> E1["Strings and character sets"]
    EN --> E2["Timestamps"]
    EN --> E3["Serialization formats - TLV, protobuf, JSON"]
    LA --> L1["Alignment and padding"]
    LA --> L2["Bit fields and packed booleans"]
    LA --> L3["Process image and register maps"]
```

### Foundational Concepts

#### Bits, Bytes, Octets and Words

| Term | Meaning |
| --- | --- |
| Bit | A single binary digit, 0 or 1 |
| Nibble | 4 bits, one hexadecimal digit or one BCD digit |
| Octet | Exactly 8 bits. Protocol specifications use it to avoid ambiguity. |
| Byte | Usually 8 bits. The smallest addressable unit on a given CPU, which is 16 bits on some DSPs. |
| Word | Architecture or protocol dependent. A Modbus register and an IEC 61131-3 `WORD` are 16 bits. |
| Double word | Two 16-bit words, 32 bits (`DWORD`) |
| Long word | 64 bits (`LWORD`) |

Some industrial DSPs, such as the TI C2000 family, have a 16-bit minimum addressable unit, so `char` is 16 bits wide. Code that assumes 8-bit bytes must be written with explicit octet extraction when it runs on such devices. Behavior varies by compiler and target.

#### Three Different "Orders"

Three separate concepts are often confused:

| Concept | Question it answers | Example |
| --- | --- | --- |
| **Byte order** (endianness) | In what order do the octets of a multi-byte value appear in memory or on the wire? | 0x1234 stored as `12 34` or `34 12` |
| **Bit order / numbering** | Which bit in an octet is called bit 0, and which bit is sent first? | Bit 0 is the least significant bit |
| **Transmission order** | In what order do bits and octets physically leave the interface? | Ethernet sends the LSB of each octet first, CAN sends the MSB first |

Application software normally sees only byte order. Bit transmission order is handled by the PHY or UART, but it becomes visible when decoding bit-level frames such as CAN signals or bit-banged serial protocols.

#### Bit Numbering Conventions

- **LSB 0** (common in software and in PLC notation): bit $n$ has weight $2^n$, so bit 0 is the least significant bit. Siemens addressing such as `DB1.DBX0.0` follows this, where bit 0 of byte 0 is the least significant.
- **MSB 0** (common in older standards and RFC-style diagrams): bit 0 is the most significant bit of the field.

A specification table that lists "bit 0" without stating the convention is ambiguous. Check the worked examples in the document.

### Endianness

#### Definition

- **Big-endian**: the **most significant byte** (MSB) is stored or sent first, at the lowest address.
- **Little-endian**: the **least significant byte** (LSB) is stored or sent first, at the lowest address.
- **Mixed-endian (middle-endian)**: bytes are ordered inconsistently, usually a 16-bit word order that differs from the byte order within each word.

The terms come from Jonathan Swift's *Gulliver's Travels* and were popularized for computing by Danny Cohen's 1980 paper *On Holy Wars and a Plea for Peace*. Neither order is technically superior in general, and the practical problem is that both are in common use.

#### Layout of a 32-bit Value

For the 32-bit value 0x12345678, where the bytes from most to least significant are A=0x12, B=0x34, C=0x56, D=0x78:

| Order name | Byte sequence (lowest address first) | Notation |
| --- | --- | --- |
| Big-endian | `12 34 56 78` | ABCD |
| Little-endian | `78 56 34 12` | DCBA |
| Big-endian bytes, swapped words | `56 78 12 34` | CDAB |
| Byte-swapped within words | `34 12 78 56` | BADC |

The last two are the mixed orders. BADC corresponds to the classic PDP-11 layout, and CDAB frequently appears in Modbus devices.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img" aria-labelledby="endianTitle">
<title id="endianTitle">Byte Layout of 0x12345678 (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Byte Layout of 0x12345678 (svg_diagram)</text>
<text x="270" y="58" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">addr + 0</text>
<text x="380" y="58" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">addr + 1</text>
<text x="490" y="58" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">addr + 2</text>
<text x="600" y="58" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">addr + 3</text>
<text x="205" y="98" text-anchor="end" font-family="sans-serif" font-size="13" fill="currentColor">Big-endian</text>
<rect x="220" y="70" width="100" height="46" fill="#f59e0b" fill-opacity="0.55" stroke="currentColor" />
<text x="270" y="99" text-anchor="middle" font-family="monospace" font-size="16" fill="currentColor">12</text>
<rect x="330" y="70" width="100" height="46" fill="#9ca3af" fill-opacity="0.35" stroke="currentColor" />
<text x="380" y="99" text-anchor="middle" font-family="monospace" font-size="16" fill="currentColor">34</text>
<rect x="440" y="70" width="100" height="46" fill="#9ca3af" fill-opacity="0.35" stroke="currentColor" />
<text x="490" y="99" text-anchor="middle" font-family="monospace" font-size="16" fill="currentColor">56</text>
<rect x="550" y="70" width="100" height="46" fill="#3b82f6" fill-opacity="0.45" stroke="currentColor" />
<text x="600" y="99" text-anchor="middle" font-family="monospace" font-size="16" fill="currentColor">78</text>
<text x="205" y="168" text-anchor="end" font-family="sans-serif" font-size="13" fill="currentColor">Little-endian</text>
<rect x="220" y="140" width="100" height="46" fill="#3b82f6" fill-opacity="0.45" stroke="currentColor" />
<text x="270" y="169" text-anchor="middle" font-family="monospace" font-size="16" fill="currentColor">78</text>
<rect x="330" y="140" width="100" height="46" fill="#9ca3af" fill-opacity="0.35" stroke="currentColor" />
<text x="380" y="169" text-anchor="middle" font-family="monospace" font-size="16" fill="currentColor">56</text>
<rect x="440" y="140" width="100" height="46" fill="#9ca3af" fill-opacity="0.35" stroke="currentColor" />
<text x="490" y="169" text-anchor="middle" font-family="monospace" font-size="16" fill="currentColor">34</text>
<rect x="550" y="140" width="100" height="46" fill="#f59e0b" fill-opacity="0.55" stroke="currentColor" />
<text x="600" y="169" text-anchor="middle" font-family="monospace" font-size="16" fill="currentColor">12</text>
<text x="380" y="212" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Addresses (or transmission order) increase from left to right</text>
<rect x="220" y="228" width="16" height="16" fill="#f59e0b" fill-opacity="0.55" stroke="currentColor" />
<text x="244" y="241" font-family="sans-serif" font-size="12" fill="currentColor">Most significant byte</text>
<rect x="430" y="228" width="16" height="16" fill="#3b82f6" fill-opacity="0.45" stroke="currentColor" />
<text x="454" y="241" font-family="sans-serif" font-size="12" fill="currentColor">Least significant byte</text>
</svg>

#### Endianness of Common Processor Architectures

| Architecture | Typical byte order | Notes |
| --- | --- | --- |
| x86, x86-64 | Little-endian | Dominant on industrial PCs and HMIs |
| ARM (Cortex-A, -M, -R) | Little-endian in practice | The architecture is bi-endian capable, but nearly all industrial designs run little-endian |
| RISC-V | Little-endian | Big-endian variants are defined but rare |
| PowerPC / Power | Bi-endian | Classic embedded parts and some PLC CPUs run big-endian. Modern Linux on 64-bit Power often runs little-endian. |
| MIPS | Bi-endian | Configuration dependent |
| SPARC, Motorola 68k, ColdFire | Big-endian | Legacy and some embedded controllers |
| TI C2000 (C28x) | Little-endian | 16-bit minimum addressable unit |

The endianness of the CPU matters only when memory is copied directly onto the wire. A protocol defines its own byte order independent of any CPU, and correct code produces that order on every host.

#### Network Byte Order

The Internet protocol suite specifies **big-endian** as **network byte order** for multi-byte header fields (IP addresses, ports, lengths, checksums). Ethernet header fields such as EtherType and the type/length field are also sent most significant byte first. Standard library functions convert between host and network order:

| Function | Purpose |
| --- | --- |
| `htons`, `ntohs` | Host to network and network to host, 16-bit |
| `htonl`, `ntohl` | 32-bit |
| `htobe64`, `be64toh`, `htole64`, `le64toh` | 64-bit and explicit little/big conversions (glibc `<endian.h>`, BSD `<sys/endian.h>`) |
| Python `struct`, `int.from_bytes`, `int.to_bytes` | Explicit order via format character or argument |
| Java `ByteBuffer.order(...)` | Big-endian by default |
| C# `BinaryPrimitives` | Explicit read/write in either order |
| Rust `to_be_bytes`, `from_le_bytes` and similar | Explicit conversion methods |

On a little-endian host, `htons(0x1234)` returns 0x3412, and on a big-endian host it returns its argument unchanged. These functions do not touch the bytes of floating-point values. Convert a float by copying it into a same-size integer first.

#### Portable Serialization in C

The robust way to read or write a protocol field is to compute each octet with shifts. The code then produces the same result on every CPU and does not depend on alignment or struct layout.

**Example**

```c
#include <stdint.h>

/* Write a 32-bit value in big-endian (network) order. */
static inline void put_u32_be(uint8_t *p, uint32_t v) {
    p[0] = (uint8_t)(v >> 24);
    p[1] = (uint8_t)(v >> 16);
    p[2] = (uint8_t)(v >> 8);
    p[3] = (uint8_t)(v);
}

/* Read a 32-bit value from little-endian bytes (for example CIP, CANopen). */
static inline uint32_t get_u32_le(const uint8_t *p) {
    return  (uint32_t)p[0]
| ((uint32_t)p[1] << 8)
| ((uint32_t)p[2] << 16)
| ((uint32_t)p[3] << 24);
}
```

Avoid casting a receive buffer to a struct pointer. That approach depends on host endianness, struct padding, alignment and, in C, on strict aliasing rules.

#### Detecting Host Endianness

```c
#include <stdint.h>
#include <string.h>
#include <stdio.h>

int main(void) {
    uint32_t v = 0x01020304u;
    uint8_t b[4];
    memcpy(b, &v, sizeof b);
    puts(b[0] == 0x04 ? "little-endian" : "big-endian");
    return 0;
}
```

In Python, `sys.byteorder` returns `'little'` or `'big'`. Well-written protocol code rarely needs to detect endianness, because it should always convert explicitly.

### Endianness in Industrial Protocols

Different protocol families made different choices, usually reflecting the processors of the era and the vendor. A gateway or application that connects several protocols must convert at each boundary.

| Protocol or standard | Byte order of multi-byte fields | Notes |
| --- | --- | --- |
| Ethernet, IP, UDP, TCP | Big-endian | Network byte order, including EtherType, ports, lengths |
| Modbus RTU, ASCII, TCP | Big-endian per 16-bit register | The word order of 32-bit and 64-bit values is not defined by the specification |
| PROFIBUS | Big-endian | Process data layout is defined by the GSD and the application |
| PROFINET | Big-endian for RT frame fields and protocol blocks | DCE/RPC envelope fields follow the data-representation flag in the RPC header, so check the specification |
| Siemens S7 PLC memory and S7comm | Big-endian | `MW0` is `MB0` (high byte) followed by `MB1` (low byte) |
| EtherNet/IP and CIP | Little-endian | Encapsulation header and CIP data. Example: `RegisterSession` command 0x0065 is sent as `65 00`. |
| CANopen (SDO, PDO) | Little-endian | Object dictionary values are little-endian |
| EtherCAT | Little-endian | The enclosing Ethernet header is still big-endian |
| DNP3 | Little-endian | CRC bytes are also sent low byte first |
| IEC 60870-5-104 | Little-endian | Information object addresses and values |
| OPC UA Binary | Little-endian | Strings are length-prefixed |
| BACnet | Big-endian |  |
| IEC 61850 MMS and GOOSE (ASN.1 BER) | Big-endian | TLV encoding with two's complement integers |
| HART | Big-endian | Floating-point values in IEEE 754 format |
| IO-Link | Big-endian | Multi-byte process data and parameters |
| MQTT | Big-endian | Length and packet identifier fields |
| SAE J1939 | Little-endian (Intel) for most signals | Signal packing is defined per parameter group |
| Sparkplug / Protocol Buffers | Little-endian base-128 varints | Variable-length integer encoding |

These assignments reflect the standards as commonly implemented. Individual products, extensions and specification versions can differ, so verify against the device manual and the protocol version in use.

#### The Same Value in Different Protocols

For a 16-bit unsigned value 0x1234 (4660):

| Protocol | Bytes on the wire |
| --- | --- |
| Modbus register | `12 34` |
| PROFINET / S7 | `12 34` |
| BACnet | `12 34` |
| CIP (EtherNet/IP) | `34 12` |
| CANopen | `34 12` |
| DNP3 | `34 12` |
| OPC UA | `34 12` |

#### Mixed Orders in One Frame

A single frame can contain fields in different byte orders. An EtherCAT frame, for example, has a big-endian Ethernet header (EtherType 0x88A4 is sent as `88 A4`) followed by EtherCAT telegrams whose fields and process data are little-endian. A dissector or a hand-written parser must switch order at that boundary.

#### PLC Memory Order

| Platform | Typical in-memory byte order |
| --- | --- |
| Siemens S7-300, S7-400, S7-1200, S7-1500 | Big-endian |
| Rockwell Logix | Little-endian |
| CODESYS-based controllers | Follows the target CPU (little-endian on x86 and ARM, big-endian on some PowerPC targets) |

A PLC program reading a raw word array from another vendor's device usually needs to swap bytes or words, and PLC environments provide swap instructions or bit-shift operations for this.

### Multi-Register Values and Word Order

Modbus defines a 16-bit register with the high byte sent first. A 32-bit integer, a 32-bit float or a 64-bit value spans several registers, and **the specification does not state which register holds the high word**. Device manufacturers made different choices, so the same four byte-order variants appear in practice.

For the float 25.5, whose IEEE 754 binary32 pattern is 0x41CC0000 (A=0x41, B=0xCC, C=0x00, D=0x00):

| Name | Bytes on the wire | Register 0 | Register 1 | Description |
| --- | --- | --- | --- | --- |
| ABCD | `41 CC 00 00` | 0x41CC | 0x0000 | Big-endian, high word first |
| CDAB | `00 00 41 CC` | 0x0000 | 0x41CC | Big-endian bytes, low word first ("word swap") |
| BADC | `CC 41 00 00` | 0xCC41 | 0x0000 | Bytes swapped within each word |
| DCBA | `00 00 CC 41` | 0x0000 | 0xCC41 | Fully little-endian |

Vendor tools use different labels for these variants (for example "big-endian", "little-endian", "big-endian byte swap", "little-endian byte swap"), and the labels are not standardized. Confirm the order with the device documentation, and then with a known test value read from the device.

**Example**

Decoding the same two registers with all four assumptions:

```python
import struct

ORDERS = {                 # indexes into wire bytes [w0, w1, w2, w3], MSB first
    "ABCD": (0, 1, 2, 3),
    "CDAB": (2, 3, 0, 1),
    "BADC": (1, 0, 3, 2),
    "DCBA": (3, 2, 1, 0),
}

def decode_float32(regs, order):
    wire = struct.pack(">HH", *regs)          # each register is sent high byte first
    msb_first = bytes(wire[i] for i in ORDERS[order])
    return struct.unpack(">f", msb_first)[0]

regs = [0x0000, 0x41CC]    # as returned by Read Holding Registers
for name in ORDERS:
    print(f"{name}: {decode_float32(regs, name):.3f}")
```

**Output**

```plaintext
ABCD: 0.000
CDAB: 25.500
BADC: 0.000
DCBA: -50593792.000
```

Only CDAB gives a meaningful value. ABCD and BADC decode to subnormal numbers that print as zero, and DCBA decodes to a huge negative number. Wrong assumptions produce values that look like "no signal", which can pass unnoticed.

#### Using Plausibility Checks Safely

A range check on the expected process value can help choose the byte order, but it is only reliable if the range excludes values near zero.

```python
candidates = [n for n in ORDERS if 0.0 <= decode_float32(regs, n) <= 100.0]
print(candidates)

candidates = [n for n in ORDERS if 1e-3 <= decode_float32(regs, n) <= 100.0]
print(candidates)
```

**Output**

```plaintext
['ABCD', 'CDAB', 'BADC']
['CDAB']
```

With a lower bound of zero, three orders look acceptable, because subnormal numbers are inside the range. Prefer a known reference value (for example a device that exposes a constant or a simulated 25.5) over heuristics.

#### Atomicity of Multi-Register Reads

Read all registers of a multi-register value in **one** request. Two separate reads can return the high word of one update and the low word of the next, which is called a **torn read**. Most Modbus devices update their register tables between requests, so a value that rolls over (a counter) can appear to jump by 65536. Some devices provide a latching mechanism, and behavior varies by product.

### Integer Representation

#### Unsigned and Two's Complement

An $n$-bit unsigned integer represents values from $0$ to $2^{n}-1$. Most systems represent signed integers in **two's complement**:

$$v = -b_{n-1}\,2^{n-1} + \sum_{i=0}^{n-2} b_i\,2^{i}$$

The range is $-2^{n-1}$ to $2^{n-1}-1$. The same bit pattern is a different value depending on the declared type.

| Type | Bits | IEC 61131-3 name | Range |
| --- | --- | --- | --- |
| Unsigned 8-bit | 8 | `USINT` | 0 to 255 |
| Signed 8-bit | 8 | `SINT` | -128 to 127 |
| Unsigned 16-bit | 16 | `UINT` | 0 to 65535 |
| Signed 16-bit | 16 | `INT` | -32768 to 32767 |
| Unsigned 32-bit | 32 | `UDINT` | 0 to 4294967295 |
| Signed 32-bit | 32 | `DINT` | -2147483648 to 2147483647 |
| Unsigned 64-bit | 64 | `ULINT` | 0 to 18446744073709551615 |
| Signed 64-bit | 64 | `LINT` | -9223372036854775808 to 9223372036854775807 |

Bit-string types `BYTE`, `WORD`, `DWORD` and `LWORD` carry no numeric meaning and are used for bit patterns.

#### Other Signed Representations

| Representation | Description | Where it appears |
| --- | --- | --- |
| Sign-magnitude | The top bit is the sign and the remaining bits hold the absolute value | Some instruments and legacy devices |
| One's complement | Negative values are the bitwise inverse | Rare legacy systems and the Internet checksum arithmetic |
| Offset binary | Zero is represented by the mid-code, for example 0x8000 in 16 bits | ADC and DAC converters |

A 16-bit register with the value 0x8005 is -5 in sign-magnitude but -32763 in two's complement. When a temperature controller reports a negative value as a huge positive number or as a jump, check whether the device uses a different signed format.

#### Examples

**Example**

The same two bytes read as unsigned and signed, in both byte orders:

```python
import struct

raw = bytes.fromhex("FF FE")
print(struct.unpack(">H", raw)[0], struct.unpack(">h", raw)[0])
print(struct.unpack("<H", raw)[0], struct.unpack("<h", raw)[0])
```

**Output**

```plaintext
65534 -2
65279 -257
```

A register that holds 0xFFE2 is 65506 as unsigned and -30 as signed. With a scale factor of 0.1, it means -3.0 degrees if the device uses signed values. Showing 6550.6 degrees is a typical sign of an unsigned interpretation.

#### Overflow, Wrap-Around and Sign Extension

- Counters wrap around silently. A 16-bit counter incremented at 1 kHz wraps after 65.5 s, and a 32-bit counter at 1 kHz wraps after $2^{32}/1000 \approx 4.29\times10^{6}$ s, about 49.7 days.
- Consumers should compute differences with modular arithmetic, for example `(new - old) & 0xFFFF` for a 16-bit counter.
- When a 12-bit ADC value is stored in a 16-bit field, a signed reading must be **sign-extended** by copying bit 11 into bits 12 to 15. Treating it as unsigned produces large positive numbers for negative readings.
- Widening a signed value to a larger type must preserve the sign. In C, converting a `uint16_t` register to `int32_t` does not sign-extend it, but converting from `int16_t` does.

### Floating-Point Representation

#### IEEE 754 Layout

IEC 61131-3 `REAL` is IEEE 754 **binary32** and `LREAL` is **binary64**. A binary32 value has 1 sign bit $s$, an 8-bit biased exponent $e$ and a 23-bit fraction $m$:

$$v = (-1)^{s} \times \left(1 + \frac{m}{2^{23}}\right) \times 2^{\,e-127} \qquad (0 < e < 255)$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 210" width="760" height="210" role="img" aria-labelledby="floatTitle">
<title id="floatTitle">IEEE 754 Binary32 Field Layout (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">IEEE 754 Binary32 Field Layout (svg_diagram)</text>
<text x="70" y="56" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">31</text>
<text x="92" y="56" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">30</text>
<text x="228" y="56" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">23</text>
<text x="252" y="56" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">22</text>
<text x="690" y="56" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">0</text>
<rect x="60" y="64" width="20" height="50" fill="#f59e0b" fill-opacity="0.55" stroke="currentColor" />
<text x="70" y="94" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">S</text>
<rect x="80" y="64" width="160" height="50" fill="#3b82f6" fill-opacity="0.45" stroke="currentColor" />
<text x="160" y="94" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Exponent (8 bits, bias 127)</text>
<rect x="240" y="64" width="460" height="50" fill="#22c55e" fill-opacity="0.4" stroke="currentColor" />
<text x="470" y="94" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Fraction (23 bits, implicit leading 1)</text>
<text x="380" y="140" text-anchor="middle" font-family="monospace" font-size="12" fill="currentColor">Example 25.5 = 0x41CC0000: S = 0, E = 10000011 (131), M = 10011000000000000000000</text>
<text x="380" y="164" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">value = (-1)^S x 1.M x 2^(E - 127), so 25.5 = 1.59375 x 2^4</text>
<text x="380" y="190" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">The 32 bits are then serialized as four octets in the byte order that the protocol defines</text>
</svg>

#### Formats

| Format | Bits | Exponent bits | Fraction bits | Approximate range | Decimal precision |
| --- | --- | --- | --- | --- | --- |
| binary16 (half) | 16 | 5 | 10 | up to 65504 | about 3 digits |
| binary32 (`REAL`) | 32 | 8 | 23 | up to $3.4\times10^{38}$, smallest normal $1.18\times10^{-38}$ | about 7 digits |
| binary64 (`LREAL`) | 64 | 11 | 52 | up to $1.8\times10^{308}$ | about 15 to 16 digits |

The relative rounding error (unit roundoff) of binary32 is $2^{-24}\approx6.0\times10^{-8}$.

#### Special Values (binary32)

| Value | Bit pattern |
| --- | --- |
| +0 | 0x00000000 |
| -0 | 0x80000000 |
| +Infinity | 0x7F800000 |
| -Infinity | 0xFF800000 |
| Quiet NaN (common pattern) | 0x7FC00000 |
| Subnormal numbers | Exponent field 0 and a non-zero fraction |

NaN is not equal to anything, including itself, so ordinary comparisons fail. Some devices report an invalid or out-of-range measurement as NaN or Infinity, and others use a sentinel such as a large negative number. Applications must check for these values before using them in a control calculation, and the convention varies by device. Legacy systems may also use non-IEEE formats such as VAX or IBM hexadecimal floating point.

#### Examples

**Example**

Extracting the fields of 25.5, and showing a precision limit of binary32:

```python
import struct

bits = struct.unpack(">I", struct.pack(">f", 25.5))[0]
sign = bits >> 31
exp = (bits >> 23) & 0xFF
frac = bits & 0x7FFFFF
print(f"0x{bits:08X} sign={sign} exp={exp} (unbiased {exp-127}) frac=0x{frac:06X}")

print(struct.unpack(">f", struct.pack(">f", 16777217))[0])
```

**Output**

```plaintext
0x41CC0000 sign=0 exp=131 (unbiased 4) frac=0x4C0000
16777216.0
```

A binary32 value can hold every integer exactly only up to $2^{24}=16777216$. A totalizer stored as a `REAL` therefore stops counting by 1 once it passes that value, and increments smaller than the spacing between representable numbers are lost. Use `DINT`, `ULINT` or `LREAL` for accumulators.

Decimal fractions are usually inexact. The value 0.1 becomes 0x3DCCCCCD in binary32, which is slightly above 0.1. Compare floating-point values with a tolerance, never with exact equality.

### Fixed-Point and Engineering-Unit Scaling

Many devices avoid floating point and transmit **scaled integers**. The engineering value is recovered with a gain and offset:

$$x_{eng} = k \cdot x_{raw} + b$$

or, for a range mapping,

$$x_{eng} = x_{lo} + \left(x_{raw}-r_{lo}\right)\frac{x_{hi}-x_{lo}}{r_{hi}-r_{lo}}$$

Common conventions:

| Convention | Example |
| --- | --- |
| Tenths or hundredths | Raw 2345 with factor 0.1 is 234.5 |
| Percent with two decimals | Raw 0 to 10000 means 0.00 to 100.00 percent |
| Normalized analog range | Siemens analog modules commonly use 0 to 27648 for the nominal measuring range (with headroom above it). Check the module manual. |
| Fixed-point Q format (Qm.n) | $m$ integer bits and $n$ fractional bits, value $=\text{raw}/2^{n}$ |

The resolution of an $n$-bit converter over a full-scale span $FS$ is:

$$\Delta = \frac{FS}{2^{n}}$$

A 12-bit converter over 10 V resolves about 2.44 mV, and a 16-bit one resolves about 0.153 mV.

**Example**

```python
def scale(raw, raw_lo, raw_hi, eng_lo, eng_hi):
    return eng_lo + (raw - raw_lo) * (eng_hi - eng_lo) / (raw_hi - raw_lo)

print(f"{scale(13824, 0, 27648, 0.0, 10.0):.2f} bar")
print(f"{scale(6912, 0, 27648, 4.0, 20.0):.2f} mA")
```

**Output**

```plaintext
5.00 bar
8.00 mA
```

The scale factor, offset, signedness and unit must be documented together with the register or tag. A correct byte order with a wrong scale is just as wrong as a wrong byte order.

### Binary-Coded Decimal

**Binary-coded decimal (BCD)** stores one decimal digit per 4-bit nibble. The packed BCD value 0x2025 means decimal 2025, whereas as a binary integer 0x2025 is 8229. Valid nibbles are 0 to 9, so a pattern such as 0x20A5 is not valid BCD.

BCD appears in real-time clock chips, thumbwheel switches, seven-segment display drivers, and in the Siemens S7 `DATE_AND_TIME` format (year, month, day, hour, minute, second and milliseconds as BCD digits). Converting is a matter of reading each nibble as a digit. In Python, `int(f"{x:x}")` converts a valid packed BCD integer to decimal, so `int(f"{0x2025:x}")` gives 2025.

### Booleans, Bit Fields and Bit Packing

#### Packing Bits into Octets

Discrete signals are packed into bits. Modbus packs coils and discrete inputs with the **first addressed point in the least significant bit of the first data byte**, and unused high bits of the last byte are zero.

**Example**

Decoding a Modbus Read Coils response for 19 coils starting at address 20, with the data bytes `CD 6B 05`:

```python
resp = bytes.fromhex("CD 6B 05")
start, qty = 20, 19
coils = {start + i: (resp[i // 8] >> (i % 8)) & 1 for i in range(qty)}
print("".join(str(coils[a]) for a in range(20, 39)))
```

**Output**

```plaintext
1011001111010110101
```

The string lists coils 20 to 38 in address order. Coils 20 to 27 come from 0xCD (binary 11001101), read from bit 0 upward.

#### Status Words and Bit Fields

A 16-bit status word combines flags such as "ready", "fault" and "warning". Typical operations are masks and shifts:

- Test a flag: `(word >> n) & 1`.
- Set a flag: `word |= (1 \<\< n)`.
- Clear a flag: `word &= ~(1 << n)`.

For example, in the CiA 402 drive profile the statusword (object 0x6041) uses bit 3 for the fault state. Bit assignments are defined for the logical 16-bit value, so the receiver must apply the byte order first and then the bit index. On a big-endian wire, bits 8 to 15 are in the **first** byte. On a little-endian wire they are in the **second** byte.

| Logical bits of a 16-bit word | Big-endian wire | Little-endian wire |
| --- | --- | --- |
| Bits 0 to 7 | Second octet | First octet |
| Bits 8 to 15 | First octet | Second octet |

#### Bit Fields in CAN Frames

CAN carries up to 8 data bytes (classic CAN), and signals are packed at an arbitrary bit position. Databases such as DBC files describe two formats:

- **Intel (little-endian)**: the start bit is the position of the least significant bit, and the signal grows toward higher bit numbers.
- **Motorola (big-endian)**: the start bit is the position of the most significant bit, and the signal continues across bytes in the order of the bit-numbering "sawtooth" pattern.

**Example**

A 16-bit signal in the data `11 22 33 44 55 66 77 88`. The Intel signal has start bit 8, and the Motorola signal has start bit 15. Both cover bytes 1 and 2:

```python
data = bytes.fromhex("11 22 33 44 55 66 77 88")
intel    = int.from_bytes(data[1:3], "little")
motorola = int.from_bytes(data[1:3], "big")
print(intel, motorola)
```

**Output**

```plaintext
13090 8755
```

The same octets decode to 0x3322 (13090) as Intel and 0x2233 (8755) as Motorola. For signals that do not align to byte boundaries, use a tested library that implements the DBC rules, because bit-level arithmetic is easy to get wrong.

### Strings and Character Encoding

#### Character Sets

| Encoding | Bytes per character | Notes |
| --- | --- | --- |
| ASCII | 1 (7 bits used) | The default in most fieldbus string fields |
| ISO-8859-1 (Latin-1) | 1 | Seen in older devices |
| UTF-8 | 1 to 4 | ASCII-compatible, used by OPC UA, MQTT and JSON |
| UTF-16 | 2 or 4 | Byte-order dependent. A byte order mark (U+FEFF) may indicate the order. Used by `WSTRING`. |

#### String Layouts

| Layout | Description | Example |
| --- | --- | --- |
| Fixed length, padded | A set number of octets, padded with zero or space | Modbus holding registers |
| Length-prefixed | A length field followed by the characters | OPC UA `String` (Int32 length, then UTF-8 bytes, with -1 meaning null), MQTT (2-byte length) |
| Null-terminated | Characters followed by a zero octet | C strings, many device name fields |
| Header with maximum and actual length | Two length fields precede the characters | Siemens S7 `STRING` (byte 0 holds the maximum length, byte 1 the current length) |

A Rockwell Logix `STRING` by default holds a `DINT` length followed by 82 characters.

#### Strings in Modbus Registers

A Modbus string packs two ASCII characters per register, normally with the first character in the high byte. The text `AB` becomes the register 0x4142, and `HELLO` becomes the registers 0x4845, 0x4C4C, 0x4F00. Some devices put the first character in the low byte, which produces text such as `BA` or `EHLLO`. A string that appears with every pair of characters swapped points to this.

### Timestamps and Time Types

| Format | Epoch and resolution | Size |
| --- | --- | --- |
| Unix time | 1970-01-01 UTC, 1 s (or ms, µs, ns) | 32 or 64 bit |
| OPC UA `DateTime` | 1601-01-01 UTC, 100 ns | 64 bit |
| IEEE 1588 PTP timestamp | 1970-01-01 (PTP epoch), 1 ns | 48-bit seconds plus 32-bit nanoseconds |
| NTP timestamp | 1900-01-01, about 233 ps | 32-bit seconds plus 32-bit fraction |
| GPS time | 1980-01-06, no leap seconds | Weeks plus seconds |
| IEC 60870-5-104 `CP56Time2a` | Calendar fields (ms, minute, hour, day, month, year) | 7 octets |
| S7 `DATE_AND_TIME` | Calendar fields in BCD | 8 octets |
| IEC 61131-3 `TIME` | Duration, resolution varies by vendor (often ms) | 32 bit or more |

Conversion between the OPC UA epoch and the Unix epoch uses a fixed offset of 11,644,473,600 seconds:

$$t_{unix} = \frac{t_{ua}}{10^{7}} - 11644473600$$

**Example**

```python
from datetime import datetime, timezone, timedelta

def opcua_to_datetime(ticks):
    return datetime(1601, 1, 1, tzinfo=timezone.utc) + timedelta(microseconds=ticks // 10)

print(opcua_to_datetime(132000000000000000))
```

**Output**

```plaintext
2019-04-17 18:40:00+00:00
```

Design rules for time values:

- Transmit **UTC**, and apply time zones and daylight saving only at the user interface.
- A signed 32-bit Unix time overflows on 2038-01-19 03:14:07 UTC, and NTP era 0 ends on 2036-02-07. Prefer 64-bit timestamps.
- Leap seconds are handled differently by UTC, GPS and TAI-based formats, so mixing them creates offsets of several seconds.
- A timestamp is only as accurate as the clock that produced it. Source timestamping for events requires synchronized clocks.

### Alignment, Padding and Structure Packing

CPUs prefer, and some require, that a multi-byte value is stored at an address that is a multiple of its size (**natural alignment**). A compiler inserts **padding** bytes between struct members to satisfy this, so the in-memory layout of a struct differs from a packed protocol layout.

**Example**

```python
import struct

print(struct.calcsize("@BHI"), struct.calcsize("=BHI"), struct.calcsize("<BHI"))
```

**Output**

```plaintext
8 7 7
```

The native format `@` inserts one padding byte after the `B` field (on typical platforms) and gives 8, while the standard-size formats `=` and `<` give the packed 7 bytes. The native result is platform dependent.

Practical rules:

- Define the protocol layout explicitly, and read or write each field with shifts or a library, as in the C example.
- `#pragma pack` or packed attributes remove padding, but they can cause unaligned access faults or slower access on some CPUs, and they do not fix endianness.
- PLC data blocks have their own rules. In standard (non-optimized) Siemens data blocks, words and larger types start on even byte addresses, so padding appears between a `BOOL` group and a following `INT`. Optimized blocks hide the addresses. Check the vendor documentation when mapping a block to an external protocol.
- In a PROFINET or EtherNet/IP I/O process image, the offsets and sizes of each data item come from the device description file (GSDML or EDS) or the configuration, and both ends must use the same map.

### Serialization Formats

| Format | Style | Numeric representation | Typical industrial use |
| --- | --- | --- | --- |
| Fixed register or process-image map | Binary, positional | Defined by the protocol | Modbus, PROFIBUS, PROFINET I/O |
| CIP typed data | Binary | Little-endian | EtherNet/IP |
| OPC UA Binary | Binary, typed | Little-endian, IEEE 754, UTF-8 strings | OPC UA client/server and PubSub (UADP) |
| ASN.1 BER | Binary TLV | Big-endian, two's complement | SNMP, IEC 61850 MMS |
| Protocol Buffers | Binary, schema-based | Base-128 varints (low group first), ZigZag for signed values | Sparkplug B |
| CBOR, MessagePack | Binary, self-describing | Big-endian integers | Constrained devices, gateways |
| JSON | Text, UTF-8 | Decimal text | MQTT payloads, REST APIs, OPC UA JSON encoding |
| XML | Text | Decimal text | Configuration, AutomationML |

Trade-offs:

- **Binary** formats are compact and fast to parse, but they need an agreed schema and a documented byte order.
- **Text** formats are self-describing and easy to debug, but they are larger and slower, and floating-point values lose the exact bit pattern.
- Many JSON libraries parse numbers as binary64, which cannot hold every 64-bit integer. Integers above $2^{53}$ lose precision, so transmit large identifiers and counters as strings or use a library with 64-bit integer support.
- Schema versioning needs a plan. Adding a field to a fixed layout breaks older readers, whereas TLV and schema-based formats allow unknown fields to be skipped.

### Gateways and Protocol Conversion

A gateway that maps one protocol to another must decode every value completely and re-encode it for the target protocol. This is where representation errors are most likely to occur.

```mermaid
sequenceDiagram
    participant D as Modbus device
    participant G as Gateway
    participant C as OPC UA client
    G-\>\>D: Read Holding Registers, 2 registers
    D-->>G: Registers 0x0000 and 0x41CC
    Note over G: Apply device word order CDAB to obtain 0x41CC0000
    Note over G: Decode IEEE 754 float 25.5 and apply scale and offset
    Note over G: Attach quality and a UTC timestamp
    G-->>C: Float 25.5 encoded as little-endian bytes 00 00 CC 41
```

**Example**

Converting a word-swapped Modbus float to the little-endian bytes of an OPC UA `Float`:

```python
import struct

regs = [0x0000, 0x41CC]
wire = struct.pack(">HH", *regs)
value = struct.unpack(">f", wire[2:4] + wire[0:2])[0]
print(value, struct.pack("<f", value).hex(" "))
```

**Output**

```plaintext
25.5 00 00 cc 41
```

A conversion checklist for each mapped signal:

1. **Type**: signed or unsigned, width, integer or float.
2. **Byte order and word order** of the source and the target.
3. **Scaling**: gain, offset, units and any change of unit.
4. **Range and validity**: sentinel values, NaN, over-range and under-range.
5. **Time**: source timestamp or gateway timestamp, time base, time zone.
6. **Quality and status**: map device error codes to the target's quality model.
7. **Strings**: encoding, length handling, padding.
8. **Atomicity**: read multi-register values in a single request.

### Debugging and Validation

Recommended procedure when a value looks wrong:

1. **Capture the raw bytes** with a protocol analyzer such as Wireshark, or a serial or CAN monitor, and compare them with what the application displays.
2. **Test with a known value**. Write a distinctive pattern such as 0x12345678 or 25.5 to a device that supports it, or use a simulator, and observe the result.
3. **Check the documentation** for the byte order, word order, signedness, scale and bit numbering of that specific firmware version.
4. **Change one assumption at a time**: byte swap, then word swap, then signedness, then scale.
5. **Add automated tests** with fixed vectors, so that a regression in a conversion routine is detected.

Useful test vectors:

| Type | Value | Big-endian bytes | Little-endian bytes |
| --- | --- | --- | --- |
| UINT16 | 0x1234 (4660) | `12 34` | `34 12` |
| INT16 | -2 | `FF FE` | `FE FF` |
| UINT32 | 0x12345678 | `12 34 56 78` | `78 56 34 12` |
| INT32 | -100000 | `FF FE 79 60` | `60 79 FE FF` |
| REAL | 1.0 | `3F 80 00 00` | `00 00 80 3F` |
| REAL | 25.5 | `41 CC 00 00` | `00 00 CC 41` |
| LREAL | 1.0 | `3F F0 00 00 00 00 00 00` | `00 00 00 00 00 00 F0 3F` |

### Common Pitfalls

- Assuming that all devices on a Modbus network use the same word order for 32-bit values.
- Decoding with the right byte order but the wrong signedness, which turns negative readings into values near 65535 or 4294967295.
- Treating a swapped float as "zero" or "no signal" because it decodes to a subnormal number.
- Reading the two registers of a 32-bit value in separate requests, producing torn values.
- Accumulating totals in a binary32 `REAL`, which stops incrementing above 16777216.
- Comparing floating-point values for equality, or ignoring NaN and Infinity from an invalid measurement.
- Copying a struct to the wire, which exposes host byte order and padding.
- Forgetting that a 16-bit status word must be byte-ordered before applying bit indexes.
- Mixing MSB-0 and LSB-0 bit numbering when reading a specification.
- Using local time or a 32-bit time field in timestamps and ignoring the epoch of the format.
- Ignoring the scale factor, offset or engineering unit of a scaled integer.
- Mapping Siemens data block offsets to a protocol without accounting for padding and alignment.
- Assuming that a byte is 8 bits and a `char` is one octet on every DSP.
- Parsing 64-bit integers through a JSON library that uses binary64 numbers.

**Key Points**

- Endianness is the order of octets in a multi-byte value. Big-endian sends the most significant byte first (network byte order), and little-endian sends the least significant byte first.
- Industrial protocols differ: Modbus, PROFINET, S7 and BACnet are big-endian, while EtherNet/IP, CANopen, EtherCAT, DNP3 and OPC UA are little-endian. A frame can mix orders.
- Modbus does not define the word order of 32-bit and 64-bit values. The four variants ABCD, CDAB, BADC and DCBA all occur, so confirm the order with the device manual and a known value.
- Signed integers use two's complement in almost all cases. The same bits mean different numbers as signed and unsigned, and sign-magnitude or offset binary appears in some devices.
- IEEE 754 binary32 has 1 sign bit, 8 exponent bits and 23 fraction bits. It holds integers exactly only up to $2^{24}$, and it needs checks for NaN and Infinity.
- Scaled integers need documented gain, offset and unit. Strings need a documented encoding, length rule and character order. Timestamps need a defined epoch, resolution and time base.
- Serialize protocol fields explicitly with shifts or tested libraries, never by copying structs, and read multi-register values atomically.
- Verify representation with raw captures and known test vectors, because errors in byte order do not trigger checksum or link-layer failures.

**Conclusion**

Endianness and data representation determine whether two correctly working devices actually agree on what a message means. Byte order, word order, bit numbering, numeric type, scale, character encoding and time base are all separate choices, and each protocol and device makes them in its own way. Reliable systems document every choice together with the register or tag, convert explicitly at every protocol boundary, test with known vectors and treat any unexplained value as a possible representation mismatch before suspecting the device or the network.

**Related Topics**

- IEEE 754 arithmetic: rounding, subnormals, NaN payloads and floating-point comparison
- Modbus register mapping conventions and device profiles
- CANopen object dictionary, PDO mapping and data types
- CAN DBC signal definitions and J1939 parameter groups
- OPC UA built-in data types and binary encoding
- EtherNet/IP and CIP data type system
- ASN.1 BER encoding and IEC 61850 data model
- Protocol Buffers, ZigZag encoding and Sparkplug B payloads
- IEC 61131-3 elementary data types and structured data types
- Siemens data block layout: standard versus optimized access
- Analog signal scaling, linearization and ADC resolution
- Time representation: UTC, TAI, GPS time, leap seconds and PTP timestamps
- CRC and checksum calculation, including bit and byte ordering of the result
- Wireshark dissectors and protocol analysis for industrial protocols
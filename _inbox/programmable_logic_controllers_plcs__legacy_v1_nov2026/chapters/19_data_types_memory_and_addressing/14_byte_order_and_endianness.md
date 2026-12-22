## Byte Order and Endianness


### Overview

**Byte order**, or **endianness**, describes the order in which the bytes of a multi-byte value are arranged in memory or transmitted over a communication link. A 16-bit `INT`, a 32-bit `DINT` or `REAL`, and a 64-bit `LREAL` each occupy several consecutive bytes. Two controllers, drives, or computers can agree on the numeric value yet disagree on which byte comes first.

In PLC systems, endianness matters whenever data crosses a boundary between devices that may use different conventions:

- PLC to PLC over Ethernet or fieldbus
- PLC to HMI, SCADA, historian, or PC application
- PLC to drive, meter, sensor, or barcode reader through Modbus, PROFIBUS, PROFINET, EtherNet/IP, or serial links
- PLC to a database, file, or memory-mapped structure

Inside a single controller, endianness is normally invisible because the compiler and runtime handle it consistently. It becomes visible when raw bytes, words, or registers are reinterpreted, copied between differently typed variables, or exchanged with a foreign system.

**Key Points**

- **Big-endian** stores the most significant byte (MSB) at the lowest address. **Little-endian** stores the least significant byte (LSB) at the lowest address.
- Byte order is separate from **word order**. A 32-bit value split into two 16-bit registers can have its words swapped even when the bytes within each word are in the expected order.
- Siemens S7 controllers use big-endian representation. Many other PLC and PC platforms use little-endian representation. Modbus defines the byte order within a 16-bit register as big-endian but leaves the register order of 32-bit values to each device.
- Bit numbering within a byte is a separate convention and should not be confused with byte order.
- Symptoms of mismatch are typically values that look plausible but wrong, such as `256` instead of `1`, or extremely large or tiny floating-point numbers.
- Behavior varies by vendor, firmware, and software version. Verify the convention in the documentation of each device.

---

### Fundamentals

#### Most and Least Significant Bytes

In a multi-byte value, each byte carries a different weight. For the 32-bit hexadecimal value $0x12345678$:

| Byte | Hex | Significance |
| --- | --- | --- |
| Byte 3 (highest weight) | `12` | Most significant byte (MSB) |
| Byte 2 | `34` |  |
| Byte 1 | `56` |  |
| Byte 0 (lowest weight) | `78` | Least significant byte (LSB) |

The value is the weighted sum:

$$V = \sum_{i=0}^{n-1} b_i \cdot 256^{i}$$

where $b_i$ is the byte with weight $i$ (byte 0 is the LSB). For $0x12345678$:

$$V = 0x12 \cdot 256^3 + 0x34 \cdot 256^2 + 0x56 \cdot 256 + 0x78 = 305{,}419{,}896$$

#### Big-Endian Versus Little-Endian

| Byte Address | Big-Endian (MSB first) | Little-Endian (LSB first) |
| --- | --- | --- |
| +0 | `12` | `78` |
| +1 | `34` | `56` |
| +2 | `56` | `34` |
| +3 | `78` | `12` |

The names come from the fact that the "big end" (most significant byte) or the "little end" (least significant byte) comes first at the lowest address.



```
(svg_diagram) Big-Endian and Little-Endian Layout of 0x12345678
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 280" width="700" height="280" font-family="monospace" font-size="13">
<title>(svg_diagram) Big-Endian and Little-Endian Layout of 0x12345678</title>
<rect x="0" y="0" width="700" height="280" fill="#ffffff" stroke="#999999" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">(svg_diagram) Layout of 0x12345678</text>

<text x="20" y="62" font-weight="bold">Address</text>

<text x="170" y="62" text-anchor="middle">+0</text>

<text x="290" y="62" text-anchor="middle">+1</text>

<text x="410" y="62" text-anchor="middle">+2</text>

<text x="530" y="62" text-anchor="middle">+3</text>

<text x="20" y="112" font-weight="bold">Big-endian</text>

<rect x="110" y="86" width="120" height="40" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="170" y="111" text-anchor="middle">12 (MSB)</text>

<rect x="230" y="86" width="120" height="40" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="290" y="111" text-anchor="middle">34</text>

<rect x="350" y="86" width="120" height="40" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="410" y="111" text-anchor="middle">56</text>

<rect x="470" y="86" width="120" height="40" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="530" y="111" text-anchor="middle">78 (LSB)</text>

<text x="20" y="172" font-weight="bold">Little-endian</text>

<rect x="110" y="146" width="120" height="40" fill="`#e8fee8`" stroke="`#333333`" />

<text x="170" y="171" text-anchor="middle">78 (LSB)</text>

<rect x="230" y="146" width="120" height="40" fill="`#e8fee8`" stroke="`#333333`" />

<text x="290" y="171" text-anchor="middle">56</text>

<rect x="350" y="146" width="120" height="40" fill="`#e8fee8`" stroke="`#333333`" />

<text x="410" y="171" text-anchor="middle">34</text>

<rect x="470" y="146" width="120" height="40" fill="`#e8fee8`" stroke="`#333333`" />

<text x="530" y="171" text-anchor="middle">12 (MSB)</text>

<text x="20" y="226">Same value, different byte arrangement.</text>

<text x="20" y="250">Lowest address is on the left.</text>

</svg>

#### Origin and Rationale

Neither convention is inherently superior. Big-endian matches the human reading order of numbers and is the traditional "network byte order" used by many protocols. Little-endian simplifies certain hardware operations, such as reading a value at different widths from the same starting address, and is used by x86 and most modern ARM configurations. [Inference] Processor architecture, rather than any PLC-specific rationale, is usually the underlying reason a given controller uses its convention.

---

### Endianness by Context

| Context | Typical Convention | Notes |
| --- | --- | --- |
| Network byte order (TCP/IP headers) | Big-endian | Used in IP, TCP, UDP headers |
| Siemens S7-300/400/1200/1500 data | Big-endian | Applies to words, double words, and `REAL` in memory and data blocks |
| Modbus register (16-bit) | Big-endian within the register | Defined by the Modbus specification; 32-bit register order is device-specific |
| CODESYS and TwinCAT on x86 or ARM | Little-endian | Governed by the target CPU architecture |
| Rockwell Logix (EtherNet/IP) | Little-endian | CIP data is generally little-endian |
| Mitsubishi MELSEC | Little-endian | Typical for device data [Unverified for all families] |
| Omron CJ/CP and NJ/NX | Varies by area and protocol | Verify per area and protocol, and check FINS or CIP documentation |
| PROFIBUS and PROFINET cyclic data | Big-endian | Defined by the profile for standard data types |
| OPC UA binary encoding | Little-endian | Defined by the OPC UA specification |
| PC memory (x86, x64) | Little-endian | Common for HMI and SCADA hosts |
| IEEE 754 floating point | Format defined independent of byte order | The byte order of the stored representation follows the platform |

This table is a general orientation. Individual devices and profiles may differ, and firmware revisions may alter behavior. Verify against the device manual.

---

### Word Order and Register Order

A 32-bit value is often transmitted as two 16-bit registers. Even if each register has its bytes in the expected order, the order of the two registers (words) can differ.

#### Four Arrangements of a 32-Bit Value

For the value $0x12345678$ (bytes labeled A=`12`, B=`34`, C=`56`, D=`78`):

| Name | Byte Sequence | Register 1 | Register 2 | Description |
| --- | --- | --- | --- | --- |
| Big-endian (ABCD) | `12 34 56 78` | `1234` | `5678` | High word first, high byte first |
| Little-endian (DCBA) | `78 56 34 12` | `7856` | `3412` | Fully reversed |
| Big-endian byte swap (BADC) | `34 12 78 56` | `3412` | `7856` | Bytes swapped within each word |
| Little-endian byte swap (CDAB) | `56 78 12 34` | `5678` | `1234` | Words swapped, bytes within words as in big-endian |

The `CDAB` arrangement (word-swapped) is common in Modbus devices. The names `ABCD`, `CDAB`, `BADC`, and `DCBA` are widely used in device manuals and gateway configuration tools. The exact labels and their mapping vary between manufacturers, so always confirm with a test value.



```
(svg_diagram) 32-Bit Value Across Two 16-Bit Registers
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="monospace" font-size="13">
<title>(svg_diagram) 32-Bit Value Across Two 16-Bit Registers</title>
<rect x="0" y="0" width="720" height="300" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold">(svg_diagram) 0x12345678 in Two Registers</text>

<text x="20" y="62" font-weight="bold">Order</text>

<text x="190" y="62" text-anchor="middle" font-weight="bold">Register 1</text>

<text x="400" y="62" text-anchor="middle" font-weight="bold">Register 2</text>

<text x="20" y="102">ABCD</text>

<rect x="100" y="80" width="180" height="32" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="190" y="101" text-anchor="middle">12 34</text>

<rect x="310" y="80" width="180" height="32" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="400" y="101" text-anchor="middle">56 78</text>

<text x="20" y="152">CDAB</text>

<rect x="100" y="130" width="180" height="32" fill="`#e8fee8`" stroke="`#333333`" />

<text x="190" y="151" text-anchor="middle">56 78</text>

<rect x="310" y="130" width="180" height="32" fill="`#e8fee8`" stroke="`#333333`" />

<text x="400" y="151" text-anchor="middle">12 34</text>

<text x="20" y="202">BADC</text>

<rect x="100" y="180" width="180" height="32" fill="`#fff3e0`" stroke="`#333333`" />

<text x="190" y="201" text-anchor="middle">34 12</text>

<rect x="310" y="180" width="180" height="32" fill="`#fff3e0`" stroke="`#333333`" />

<text x="400" y="201" text-anchor="middle">78 56</text>

<text x="20" y="252">DCBA</text>

<rect x="100" y="230" width="180" height="32" fill="`#fde8e8`" stroke="`#333333`" />

<text x="190" y="251" text-anchor="middle">78 56</text>

<rect x="310" y="230" width="180" height="32" fill="`#fde8e8`" stroke="`#333333`" />

<text x="400" y="251" text-anchor="middle">34 12</text>

<text x="510" y="102">Registers carry the high word first.</text>

<text x="510" y="152">Words are swapped.</text>

<text x="510" y="202">Bytes are swapped inside each word.</text>

<text x="510" y="252">Fully reversed.</text>

</svg>

#### Floating-Point Values

A 32-bit `REAL` follows IEEE 754 single precision: 1 sign bit, 8 exponent bits, 23 fraction bits. The bit layout is fixed, but the bytes are stored in the platform's byte order. The value is:

$$V = (-1)^{s} \cdot 2^{(e - 127)} \cdot \left(1 + \frac{f}{2^{23}}\right)$$

For example, `REAL` value $100.0$ has bit pattern $0x42C80000$.

| Arrangement | Byte Sequence | Registers |
| --- | --- | --- |
| ABCD | `42 C8 00 00` | `42C8`, `0000` |
| CDAB | `00 00 42 C8` | `0000`, `42C8` |
| BADC | `C8 42 00 00` | `C842`, `0000` |
| DCBA | `00 00 C8 42` | `0000`, `C842` |

Reading `CDAB` data as `ABCD` yields the pattern $0x000042C8$, which is a tiny denormalized number near $2.4 \times 10^{-41}$, instead of 100.0. A characteristic symptom of an endianness mismatch with floats is values that are either extremely small, extremely large, or `NaN`.

---

### Symptoms of an Endianness Mismatch

| Intended Value | Data Type | Wrongly Interpreted As | Notes |
| --- | --- | --- | --- |
| 1 | `INT` | 256 (`0x0100`) | Bytes swapped in a 16-bit value |
| 100 | `INT` | 25,600 (`0x6400`) | Bytes swapped |
| 1 | `DINT` | 16,777,216 (`0x01000000`) | Fully reversed 32-bit |
| 1 | `DINT` | 65,536 (`0x00010000`) | Words swapped |
| 100.0 | `REAL` | about $2.4 \times 10^{-41}$ | Words swapped (`CDAB` read as `ABCD`) |
| 100.0 | `REAL` | about $-2.5 \times 10^{-8}$ | Bytes swapped within words (illustrative) [Inference] |
| 1234 | `INT` | -11,772 (`0xD204`) | Bytes swapped; signed reinterpretation |

Common diagnostic pattern: the value is correct in structure but off by a factor of 256, 65,536, or 16,777,216, or the decimal form shows a number that is the hexadecimal digits reversed in pairs.

---

### Bit Numbering Versus Byte Order

Bit order within a byte is separate. The standard convention in PLC programming numbers bits from 0 (LSB) to 7 (MSB) within a byte, and from 0 to 15 within a word. Notation such as `%MX10.3` or `DB1.DBX2.3` identifies bit 3 of a byte, and it has no dependency on endianness because the access is by byte and bit.

Where endianness interacts with bits is in **word-level bit access**. A word `%MW10` holding bits 0 to 15 maps onto two bytes. On a big-endian platform, the high byte (bits 8 to 15) is at the lower byte address. On a little-endian platform, the low byte (bits 0 to 7) is at the lower byte address. Code that accesses the same memory by byte address and by word bit number can therefore behave differently on different platforms.

| Item | Big-endian word at byte offset 10 | Little-endian word at byte offset 10 |
| --- | --- | --- |
| Byte at offset 10 holds | Bits 8 to 15 (high byte) | Bits 0 to 7 (low byte) |
| Byte at offset 11 holds | Bits 0 to 7 (low byte) | Bits 8 to 15 (high byte) |

Some tools label bits within a word as `.0` through `.15`, while others (particularly in Siemens address notation for a `WORD` viewed bytewise) present the high byte first. Confirm the numbering used by the tool and by any partner device.

---

### Practical Example: Reading a 32-Bit Float From Modbus Registers

**Example**

A power meter delivers an active-power value as a 32-bit IEEE 754 `REAL` in two consecutive Modbus holding registers. The meter manual states that the word order is low word first (`CDAB`). The PLC stores each Modbus register in a `WORD` array.

Register contents read from the meter for a value of $100.0$ ($0x42C80000$):

| Register | Hex Value |
| --- | --- |
| Holding register 1 | `0000` |
| Holding register 2 | `42C8` |

Reading the registers directly as `ABCD` (first register as the high word) produces $0x000042C8$ and a meaningless number. Correct handling reorders the words.

Structured Text (IEC 61131-3, generic):

```iecst
VAR
    awRegs   : ARRAY[0..1] OF WORD;   // raw Modbus registers
    dwValue  : DWORD;
    rPower   : REAL;
END_VAR

// Combine registers with word swap: register 2 is the high word
dwValue := SHL(WORD_TO_DWORD(awRegs[1]), 16) OR WORD_TO_DWORD(awRegs[0]);

// Reinterpret the 32 bits as an IEEE 754 REAL
rPower := DWORD_TO_REAL(dwValue);
```

Notes on the conversion: in IEC 61131-3, `DWORD_TO_REAL` is a numeric conversion on some platforms and a bit reinterpretation on others. To reinterpret bits portably, use a platform-specific mechanism such as a union (`UNION` in some tools), `MEMCPY` between differently typed variables, an overlay with `AT`, or a vendor-supplied bit-reinterpretation function (for example, `DWORD_AS_REAL` or an equivalent). Verify which behavior the target tool provides before relying on the code above.

Alternative using `MEMCPY` (common in CODESYS and TwinCAT environments):

```iecst
VAR
    dwValue : DWORD;
    rPower  : REAL;
END_VAR

dwValue := SHL(WORD_TO_DWORD(awRegs[1]), 16) OR WORD_TO_DWORD(awRegs[0]);
MEMCPY(ADR(rPower), ADR(dwValue), SIZEOF(rPower));   // copies the raw bits
```

**Output**

| Step | Value |
| --- | --- |
| Raw registers (`awRegs[0]`, `awRegs[1]`) | `0000`, `42C8` |
| `dwValue` after word swap | `16#42C80000` |
| `rPower` | `100.0` |

The result is correct only if the target platform stores `REAL` in the same byte order that `MEMCPY` produces from `dwValue`. On a platform whose internal byte order differs from the assumed one, an additional byte swap may be needed. Behavior may vary by vendor and tool.

---

### Handling Endianness in PLC Code

#### Swap Functions and Instructions

Many platforms provide built-in functions or instructions.

| Platform | Function or Instruction | Notes |
| --- | --- | --- |
| Siemens TIA Portal | `SWAP` | Reverses byte order of `WORD` or `DWORD` (some versions also `LWORD`) |
| Siemens classic | `SWAP` (`SWAP_W`/`SWAP_DW` forms in some versions) | Verify the exact form |
| CODESYS / TwinCAT | Library functions in utility libraries (for example byte and word swap functions), or manual shift and mask | Library names vary |
| Rockwell Logix | `SWPB` (Swap Byte) | Operates on data types within a source array; supports `SINT`, `INT`, `DINT` swap modes |
| Mitsubishi | Swap instructions such as `SWAP` for bytes within a word | Verify instruction set per CPU |
| Omron | Instructions such as `XCHG`, byte-exchange operations | Verify per family |

#### Manual Swap in Structured Text

Swapping the two bytes of a 16-bit value:

```iecst
FUNCTION F_SwapBytes16 : WORD
VAR_INPUT
    wIn : WORD;
END_VAR

F_SwapBytes16 := SHL(wIn, 8) OR SHR(wIn, 8);
END_FUNCTION
```

Reversing all four bytes of a 32-bit value:

```iecst
FUNCTION F_SwapBytes32 : DWORD
VAR_INPUT
    dwIn : DWORD;
END_VAR

F_SwapBytes32 :=
      SHL(dwIn AND 16#000000FF, 24)
   OR SHL(dwIn AND 16#0000FF00,  8)
   OR SHR(dwIn AND 16#00FF0000,  8)
   OR SHR(dwIn AND 16#FF000000, 24);
END_FUNCTION
```

Swapping only the two 16-bit words of a 32-bit value (`ABCD` to `CDAB`):

```iecst
FUNCTION F_SwapWords32 : DWORD
VAR_INPUT
    dwIn : DWORD;
END_VAR

F_SwapWords32 := SHL(dwIn AND 16#0000FFFF, 16) OR SHR(dwIn AND 16#FFFF0000, 16);
END_FUNCTION
```

`SHL` and `SHR` are standard IEC 61131-3 bit-shift functions. Masks prevent bits from the other half from contaminating the result, because some platforms perform shifts on the full operand width.

#### Test Vector Method

Reliable commissioning uses a known test value.

1. Write a known value to the source (for example `0x12345678` or `100.0`).
2. Read the raw registers or bytes at the destination.
3. Compare them with the table of four arrangements.
4. Choose the swap that restores the expected value.
5. Record the result in the interface documentation.

Using $0x12345678$ makes each byte unique, so every arrangement is recognizable at a glance. For floating-point data, a value such as $1.0$ ($0x3F800000$) or $100.0$ ($0x42C80000$) works well.

```mermaid
flowchart TD
    A[Receive raw data from external device] --> B[Compare with a known test value]
    B --> C{Value correct as ABCD?}
    C -- Yes --> D[No swap needed]
    C -- No --> E{Correct after word swap?}
    E -- Yes --> F[Apply word swap: CDAB to ABCD]
    E -- No --> G{Correct after byte swap within words?}
    G -- Yes --> H[Apply byte swap within each word: BADC to ABCD]
    G -- No --> I{Correct after full reversal?}
    I -- Yes --> J[Apply full 4-byte reversal: DCBA to ABCD]
    I -- No --> K[Check data type, scaling, and register offset]
    D --> L[Document the arrangement in the interface specification]
    F --> L
    H --> L
    J --> L
```

---

### Endianness in Structures and Raw Buffers

When a structure is sent as a block of bytes, every multi-byte member inherits the sender's byte order. The receiver must apply the matching interpretation.

```iecst
TYPE ST_Telegram :
STRUCT
    uiCommand : UINT;     // 2 bytes
    uiStatus  : UINT;     // 2 bytes
    diPosition : DINT;    // 4 bytes
    rSpeed    : REAL;     // 4 bytes
END_STRUCT
END_TYPE
```

Consider $diPosition = 1000$ ($0x000003E8$) sent from a big-endian platform to a little-endian one.

| Byte Offset | Sent (big-endian) | Read as little-endian |
| --- | --- | --- |
| 4 | `00` |  |
| 5 | `00` |  |
| 6 | `03` |  |
| 7 | `E8` |  |
| Interpreted value | 1000 | $0xE8030000$ = -402,456,576 (signed) |

Design measures:

- Define the **wire format** explicitly, independent of either side's internal layout.
- Convert each multi-byte field at the boundary rather than swapping an entire buffer, since a whole-buffer swap also reorders single-byte fields, strings, and bytes that belong to multi-byte units of different sizes.
- Verify padding and alignment of the structure, because padding bytes may differ between platforms.
- Prefer explicitly sized, fixed-layout structures, and document the byte offset of every field.

#### Strings and Single-Byte Data

Endianness does not affect single bytes, so the characters of an ASCII `STRING` are in the same order on both platforms. However, packing two characters into a 16-bit register causes the characters to appear swapped when the receiver reads registers with the opposite byte order.

| Characters | Packed Register (big-endian) | Read With Swapped Bytes |
| --- | --- | --- |
| `A`, `B` | `4142` | `4241` (appears as `BA`) |

Text data in Modbus registers often needs a byte swap within each register to read correctly. Whether the first character occupies the high byte or the low byte depends on the device. Verify using the device manual and a test string.

#### Unions and Overlays

Reinterpreting a variable as another type through `AT` overlays, unions, or pointers exposes the platform's byte order.

```iecst
VAR
    dwValue : DWORD;
    abBytes AT dwValue : ARRAY[0..3] OF BYTE;   // overlay (support varies)
END_VAR

dwValue := 16#12345678;
// Little-endian target: abBytes[0] = 16#78, abBytes[3] = 16#12
// Big-endian target:    abBytes[0] = 16#12, abBytes[3] = 16#78
```

Code that indexes into the overlay therefore behaves differently on different platforms. When portability matters, avoid byte-level overlays of multi-byte values and use explicit shifts and masks, which are independent of platform endianness.

---

### Protocol-Specific Considerations

#### Modbus

- The Modbus specification defines each 16-bit register as transmitted with the high byte first.
- It does not define how 32-bit or 64-bit values map onto multiple registers, so every device manufacturer chooses its own word order. Both `ABCD` and `CDAB` are common.
- Many master configuration tools provide a per-point "byte order" or "word order" setting.
- Register numbering (0-based protocol address versus 1-based documentation reference such as `40001`) is an independent source of off-by-one errors.

#### Siemens S7 Communication

- S7 data is big-endian.
- Exchange with little-endian systems (PC applications, other PLC brands) requires conversion in either the PLC or the partner.
- Libraries and drivers for PC applications that speak the S7 protocol commonly provide helper functions for the conversion.

#### EtherNet/IP and CIP

- CIP data types are generally little-endian.
- Explicit messages to or from a big-endian partner require conversion.

#### PROFIBUS and PROFINET

- Cyclic process data of standard types follows big-endian convention in common profiles.
- Device-specific data layouts are described in the GSD/GSDML and manual. Verify them for each device.

#### OPC UA

- Binary encoding of data is little-endian by specification.
- An OPC UA server normally exposes values as typed nodes, so the client sees correctly interpreted numbers without handling bytes. Endianness issues arise only when raw byte arrays or `ByteString` nodes carry packed data.

#### Serial Protocols and ASCII Encodings

- When data travels as ASCII hexadecimal text, the digit order in the text normally follows reading order (most significant digit first), and the text itself has no byte-order ambiguity. The ambiguity returns when the receiving code converts the text to binary.

---

### Design Guidance

**Interface Specification**

- Record the byte order and word order of every multi-byte field in the interface document.
- State the data type, size, signedness, scaling factor, and unit alongside the byte order.
- Include at least one worked example with raw bytes and the expected decoded value.

**Implementation**

- Isolate conversion in a small library of well-tested functions at the boundary of the program. Logic inside the controller then works with native values only.
- Convert at the interface, not throughout the program.
- Name conversion functions explicitly (`F_SwapBytes16`, `F_SwapWords32`, `F_ModbusRegsToReal_CDAB`).
- Use configuration (a parameter for the arrangement) rather than hard-coding when one block must serve several devices.

**Verification**

- Test every external data point with known values at the start and end of its range, including negative numbers and fractional values.
- Retest after firmware updates of either device, because a changed convention is rare but possible.
- Capture network traffic with a protocol analyzer when a value is wrong, so the actual bytes on the wire are known.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming all devices share one byte order | Values are off by factors of 256 or 65,536, or appear as nonsense | Check each device manual; test with a known value |
| Confusing byte order with word order | A fix for one fails to correct the other | Test the four arrangements systematically |
| Swapping an entire buffer instead of individual fields | Strings and single-byte fields become scrambled | Convert field by field |
| Using byte-level overlays of multi-byte values in portable code | Behavior differs across platforms | Use shifts and masks, or conversion functions |
| Treating `DWORD_TO_REAL` as a bit reinterpretation | Numeric conversion produces a wrong value | Use the platform's bit-reinterpretation method |
| Ignoring signedness | A swapped or mis-sized value looks like a large negative number | Specify signed or unsigned type explicitly |
| Mixing 0-based and 1-based register addresses | Wrong register read, which looks like wrong data | Confirm the addressing base of the master and the manual |
| Assuming padding is identical across platforms | Fields shifted in a raw structure exchange | Use explicit fixed-layout structures; verify offsets |
| Swapping bytes within a 16-bit text register incorrectly | Characters appear in pairs reversed (`BA` for `AB`) | Determine the device's character order with a test string |
| Hard-coding the swap order | A device replacement with different order breaks the interface | Make the arrangement a configurable parameter |
| Not documenting the arrangement | Rediscovery effort at every commissioning or replacement | Keep the interface specification under version control |
| Assuming the PLC's internal byte order is visible or constant | Code relying on it breaks when moved to a different target | Write portable logic; confine platform dependence to the interface layer |

---

### Testing and Diagnostics

- **Known test values:** use $0x12345678$ for integers and $100.0$ or $1.0$ for floats to identify the arrangement quickly.
- **Raw monitoring:** display the raw registers in hexadecimal in a watch table before interpretation.
- **Protocol analyzers:** capture frames with a tool such as Wireshark, which understands many industrial protocols, to compare on-the-wire bytes with expected values.
- **Round-trip test:** write a value to the partner, read it back, and confirm that it matches. A round trip through two incorrect conversions may appear correct while the partner sees a wrong value, so also verify on the partner's own display.
- **Boundary and sign tests:** test zero, maximum, minimum, and negative values to expose width and signedness errors.
- **Regression on changes:** repeat the test vectors after any firmware update, device replacement, or driver change.

**Conclusion**

Byte order determines how multi-byte values are laid out in memory and on the wire, and word order adds a second layer of variation when values span several 16-bit registers. Within one controller the convention is transparent, but when data crosses between big-endian and little-endian systems, or between devices with different register-ordering conventions, a mismatch produces plausible-looking but wrong values. The reliable approach is to document the byte and word order of every interface, test with known values, isolate conversions in a small set of boundary functions, avoid platform-dependent byte-level overlays in portable logic, and verify each convention against the actual device documentation, since details vary by vendor, firmware, and protocol.

**Related Topics**

- Data types, sizes, and signedness (`INT`, `DINT`, `REAL`, `LREAL`, `WORD`, `DWORD`)
- IEEE 754 floating-point representation
- Bit-level operations: shift, rotate, mask, and swap functions
- Modbus register mapping and addressing conventions
- Structure alignment, padding, and fixed-layout interface design
- Data blocks and memory areas
- Tag-based and address-based memory models
- Type conversion and bit reinterpretation (unions, overlays, `MEMCPY`)
- Fieldbus data exchange (PROFINET, EtherNet/IP, Modbus TCP)
- OPC UA data encoding and information modeling
- Network packet analysis for industrial protocols
- Interface specification and documentation practices
## Byte and Word Swapping

### Overview

**Byte swapping** reverses the order of the bytes inside a single 16-bit word (or inside each word of a larger value). **Word swapping** reverses the order of the 16-bit words that make up a 32-bit or 64-bit value. Both exist because devices from different vendors, and protocols from different eras, store and transmit multi-byte numbers in different orders. When two devices disagree, the receiving PLC decodes a plausible-looking but wrong value.

**Endianness** is the property that describes byte ordering within a multi-byte value:

- **Big-endian** places the most significant byte (MSB) at the lowest address or first on the wire.
- **Little-endian** places the least significant byte (LSB) at the lowest address or first on the wire.

Most industrial protocols that move data in 16-bit registers (Modbus) define the order of bytes **within one register** as big-endian, but they say nothing about the order of **registers** within a 32-bit or 64-bit value. That second gap is the source of most word-swapping problems.

**Key Points**

- Byte order concerns the bytes inside a 16-bit word. Word order concerns the 16-bit words inside a 32-bit or 64-bit value.
- Four layouts exist for a 32-bit value: ABCD, BADC, CDAB, and DCBA. Which one a device uses is a property of the device and must be checked in its manual or by test.
- A swap problem looks like valid data, with values off by large factors or by tiny amounts, so it is easy to miss without known test values.
- Swap on the **receive** path to convert to the PLC's native format, and on the **transmit** path to convert back. Apply the conversion in one place, not scattered through the logic.
- Never trust documentation alone. Test with a known value such as the `REAL` `1.0` or a `DINT` such as `16#01020304`.

### Terminology

For a 32-bit value, label the bytes from most significant to least significant as **A B C D**, so that A is the MSB and D is the LSB.

| Name | Byte order in memory or on the wire | Also called | Description |
| --- | --- | --- | --- |
| **ABCD** | A B C D | Big-endian | MSB first, no swap |
| **DCBA** | D C B A | Little-endian | Full byte reversal |
| **BADC** | B A D C | Byte-swapped, mid-big-endian | Bytes swapped within each word, words in big-endian order |
| **CDAB** | C D A B | Word-swapped, mid-little-endian | Words swapped, bytes within each word in big-endian order |

[Inference] Vendors use inconsistent names for these layouts, such as "big-endian with word swap" or "low word first." Rely on the explicit byte sequence rather than the label.

### Example: The Value 16#12345678

A 32-bit `DWORD` holds `16#12345678`, where A = `12`, B = `34`, C = `56`, D = `78`. Sent as two 16-bit registers (Register 0 first), the layouts appear as follows.

| Layout | Register 0 | Register 1 | Bytes in order |
| --- | --- | --- | --- |
| ABCD | `16#1234` | `16#5678` | 12 34 56 78 |
| BADC | `16#3412` | `16#7856` | 34 12 78 56 |
| CDAB | `16#5678` | `16#1234` | 56 78 12 34 |
| DCBA | `16#7856` | `16#3412` | 78 56 34 12 |

Reading the two registers as `16#1234` and `16#5678` while the sender used CDAB produces the registers in the wrong order, and the receiver builds `16#56781234` instead of `16#12345678`.

### Swap Operations

```mermaid
flowchart LR
    S["Source ABCD<br/>16#12345678"] -->|Byte swap| BS["BADC<br/>16#34127856"]
    S -->|Word swap| WS["CDAB<br/>16#56781234"]
    S -->|Byte swap and word swap| FS["DCBA<br/>16#78563412"]
    BS -->|Word swap| FS
    WS -->|Byte swap| FS
```

The relationships are:

- A **byte swap** converts ABCD to BADC.
- A **word swap** converts ABCD to CDAB.
- A **byte swap followed by a word swap** converts ABCD to DCBA (full reversal).
- Each swap is its own inverse. Applying the same swap twice restores the original value.

### Illustration: Byte Positions

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" font-family="sans-serif" font-size="12">
<title>32-bit Byte Layouts (svg_diagram)</title>
<text x="40" y="22" font-size="15" font-weight="bold" fill="currentColor">32-bit Byte Layouts (svg_diagram)</text>

<text x="40" y="52" fill="currentColor">Register</text>

<text x="220" y="52" text-anchor="middle" fill="currentColor">Register 0</text>

<text x="500" y="52" text-anchor="middle" fill="currentColor">Register 1</text>

<text x="40" y="92" fill="currentColor">ABCD</text>

<g fill="none" stroke="currentColor" stroke-width="1.5">

<rect x="140" y="70" width="80" height="32" />

<rect x="220" y="70" width="80" height="32" />

<rect x="360" y="70" width="80" height="32" />

<rect x="440" y="70" width="80" height="32" />

</g>

<g fill="currentColor" text-anchor="middle">

<text x="180" y="91">A (12)</text>

<text x="260" y="91">B (34)</text>

<text x="400" y="91">C (56)</text>

<text x="480" y="91">D (78)</text>

</g>

<text x="40" y="152" fill="currentColor">BADC</text>

<g fill="none" stroke="currentColor" stroke-width="1.5">

<rect x="140" y="130" width="80" height="32" />

<rect x="220" y="130" width="80" height="32" />

<rect x="360" y="130" width="80" height="32" />

<rect x="440" y="130" width="80" height="32" />

</g>

<g fill="currentColor" text-anchor="middle">

<text x="180" y="151">B (34)</text>

<text x="260" y="151">A (12)</text>

<text x="400" y="151">D (78)</text>

<text x="480" y="151">C (56)</text>

</g>

<text x="40" y="212" fill="currentColor">CDAB</text>

<g fill="none" stroke="currentColor" stroke-width="1.5">

<rect x="140" y="190" width="80" height="32" />

<rect x="220" y="190" width="80" height="32" />

<rect x="360" y="190" width="80" height="32" />

<rect x="440" y="190" width="80" height="32" />

</g>

<g fill="currentColor" text-anchor="middle">

<text x="180" y="211">C (56)</text>

<text x="260" y="211">D (78)</text>

<text x="400" y="211">A (12)</text>

<text x="480" y="211">B (34)</text>

</g>

<text x="40" y="272" fill="currentColor">DCBA</text>

<g fill="none" stroke="currentColor" stroke-width="1.5">

<rect x="140" y="250" width="80" height="32" />

<rect x="220" y="250" width="80" height="32" />

<rect x="360" y="250" width="80" height="32" />

<rect x="440" y="250" width="80" height="32" />

</g>

<g fill="currentColor" text-anchor="middle">

<text x="180" y="271">D (78)</text>

<text x="260" y="271">C (56)</text>

<text x="400" y="271">B (34)</text>

<text x="480" y="271">A (12)</text>

</g>

<text x="40" y="312" fill="currentColor" font-size="11">Value 16#12345678. Register 0 is transmitted or addressed first.</text>

</svg>

### Why Swapping Is Needed

| Source of mismatch | Explanation |
| --- | --- |
| **CPU architecture** | Many PLC and drive CPUs are little-endian internally, while some network stacks and devices are big-endian. |
| **Protocol definition** | Modbus defines big-endian bytes inside a register but leaves multi-register ordering undefined. Vendors choose differently. |
| **Vendor memory model** | A device may store a 32-bit value low word first in its register map. |
| **Gateways and converters** | A protocol converter may reorder bytes or words according to its configuration. |
| **Text and strings** | Strings packed two characters per register may have the characters swapped within each register. |
| **Mixed-vendor systems** | A SCADA, a PLC, and a field device may each assume a different layout. |

### Data Types and Swap Requirements

| Data type | Size | Swap concern |
| --- | --- | --- |
| `BOOL` | 1 bit | Bit position within the register, not byte order |
| `INT`, `UINT`, `WORD` | 16 bits | Byte swap only |
| `DINT`, `UDINT`, `DWORD`, `REAL` | 32 bits | Byte swap and/or word swap |
| `LINT`, `ULINT`, `LWORD`, `LREAL` | 64 bits | Byte swap and/or reversal of four 16-bit words |
| `STRING` | Variable | Character order within each word |
| `TIME`, `DATE_AND_TIME` | 32 or 64 bits | Same as the underlying integer type |

For a 64-bit value with bytes labeled A through H (A is the MSB), the register sequence has four words. A **word-order reversal** changes the register sequence from `AB CD EF GH` to `GH EF CD AB`. A byte swap exchanges the two bytes inside every word.

### IEEE 754 Single Precision Reference

A `REAL` uses 32 bits, composed of a sign bit, an 8-bit exponent, and a 23-bit mantissa.

$$V = (-1)^{s} \times 2^{e - 127} \times \left(1 + \frac{m}{2^{23}}\right)$$

Some reference values to use in tests:

| `REAL` value | Hex (ABCD) | Register 0 / Register 1 (ABCD) | Register 0 / Register 1 (CDAB) |
| --- | --- | --- | --- |
| 1.0 | `16#3F800000` | `16#3F80` / `16#0000` | `16#0000` / `16#3F80` |
| 2.0 | `16#40000000` | `16#4000` / `16#0000` | `16#0000` / `16#4000` |
| -1.0 | `16#BF800000` | `16#BF80` / `16#0000` | `16#0000` / `16#BF80` |
| 100.0 | `16#42C80000` | `16#42C8` / `16#0000` | `16#0000` / `16#42C8` |
| 123.456 | `16#42F6E979` | `16#42F6` / `16#E979` | `16#E979` / `16#42F6` |

**Effect of a wrong layout.** If the receiver expects ABCD but the sender transmits CDAB with the value `100.0`, the receiver reads Register 0 = `16#0000` and Register 1 = `16#42C8` and builds `16#000042C8`. As a `REAL` this is the denormalized number about $2.4 \times 10^{-41}$, effectively zero. If the sender transmits `1.0` as CDAB, the receiver builds `16#00003F80`, which is approximately $2.3 \times 10^{-41}$. A value that is always near zero is a typical symptom of word swap in `REAL` data.

**Diagnosing from the symptom**

| Observed result | Probable cause |
| --- | --- |
| Value is near zero, or huge, regardless of the real value | Word swap |
| Integer value looks like a "byte-scrambled" version of the expected one, such as `16#3412` for `16#1234` | Byte swap |
| Integer is correct for small values but wrong above 65535 | Word swap of a 32-bit value |
| `REAL` shows `NaN` or `Inf` | Wrong layout, since the exponent field is all ones |
| Value is correct for positive numbers but sign or magnitude is wrong | Mixed swap or wrong data type |
| Text characters appear in pairs, swapped | Byte swap in strings |

### Implementation: Structured Text with Bit Operations

Most IEC 61131-3 runtimes provide `SHL`, `SHR`, `AND`, and `OR` on `WORD`, `DWORD`, and `LWORD`. The functions below use only those operators, so they are portable across runtimes. Many platforms also offer built-in swap instructions, covered later.

```pascal
// Swap the two bytes of a 16-bit word: 16#1234 -> 16#3412
FUNCTION FC_SwapBytes16 : WORD
VAR_INPUT
    wIn : WORD;
END_VAR

FC_SwapBytes16 := SHL(wIn, 8) OR SHR(wIn, 8);
// SHL on WORD discards the bits shifted out, SHR fills with zeros.
// The OR combines the low byte moved up with the high byte moved down.
```

```pascal
// Swap the two 16-bit words of a 32-bit value: 16#12345678 -> 16#56781234
FUNCTION FC_SwapWords32 : DWORD
VAR_INPUT
    dwIn : DWORD;
END_VAR

FC_SwapWords32 := SHL(dwIn, 16) OR SHR(dwIn, 16);
```

```pascal
// Swap the bytes inside each 16-bit word of a 32-bit value: 16#12345678 -> 16#34127856
FUNCTION FC_SwapBytesInWords32 : DWORD
VAR_INPUT
    dwIn : DWORD;
END_VAR

FC_SwapBytesInWords32 := SHL(dwIn AND 16#00FF00FF, 8)
                      OR SHR(dwIn AND 16#FF00FF00, 8);
```

```pascal
// Full byte reversal of a 32-bit value: 16#12345678 -> 16#78563412
FUNCTION FC_ReverseBytes32 : DWORD
VAR_INPUT
    dwIn : DWORD;
END_VAR

FC_ReverseBytes32 := SHL(dwIn AND 16#000000FF, 24)
                  OR SHL(dwIn AND 16#0000FF00, 8)
                  OR SHR(dwIn AND 16#00FF0000, 8)
                  OR SHR(dwIn AND 16#FF000000, 24);
```

Behavioral notes:

- The operators must act on unsigned types (`WORD`, `DWORD`). Shifting signed `INT` or `DINT` values can sign-extend and corrupt the result on some runtimes, so convert with type-safe moves first.
- `SHL` and `SHR` argument handling varies slightly by runtime (for example the type of the shift count), so check the vendor documentation.
- The functions are pure and have no state, so they are safe to call in any task.

### Implementation: Registers to REAL

The following function combines two received 16-bit registers into a `REAL` for a chosen layout. A raw bit reinterpretation (not a numeric conversion) is required. In many runtimes this uses a union, a `UNION` type, a pointer cast, or a dedicated "bit-cast" function. A union is shown here, and the method varies by platform.

```pascal
TYPE E_WordLayout :
(
    LAYOUT_ABCD := 0,     // Big-endian, no swap
    LAYOUT_BADC := 1,     // Byte swap in each word
    LAYOUT_CDAB := 2,     // Word swap
    LAYOUT_DCBA := 3      // Full reversal
);
END_TYPE

TYPE U_Real32 :
UNION
    dw : DWORD;
    r  : REAL;
END_UNION
END_TYPE

FUNCTION FC_RegsToReal : REAL
VAR_INPUT
    wReg0   : WORD;                    // First register received
    wReg1   : WORD;                    // Second register received
    eLayout : E_WordLayout;
END_VAR
VAR
    uConv : U_Real32;
    dwRaw : DWORD;
END_VAR

// Assemble as if Reg0 is the high word (ABCD interpretation)
dwRaw := SHL(WORD_TO_DWORD(wReg0), 16) OR WORD_TO_DWORD(wReg1);

CASE eLayout OF
    LAYOUT_ABCD: ;                                        // No change
    LAYOUT_BADC: dwRaw := FC_SwapBytesInWords32(dwRaw);
    LAYOUT_CDAB: dwRaw := FC_SwapWords32(dwRaw);
    LAYOUT_DCBA: dwRaw := FC_ReverseBytes32(dwRaw);
END_CASE

uConv.dw := dwRaw;
FC_RegsToReal := uConv.r;
```

The reverse function for the transmit path applies the same swap to the `DWORD` and then splits it into two registers. Because each swap is its own inverse, the same selected layout is used in both directions.

```pascal
FUNCTION_BLOCK FB_RealToRegs
VAR_INPUT
    rIn     : REAL;
    eLayout : E_WordLayout;
END_VAR
VAR_OUTPUT
    wReg0 : WORD;
    wReg1 : WORD;
END_VAR
VAR
    uConv : U_Real32;
    dwRaw : DWORD;
END_VAR

uConv.r := rIn;
dwRaw   := uConv.dw;

CASE eLayout OF
    LAYOUT_ABCD: ;
    LAYOUT_BADC: dwRaw := FC_SwapBytesInWords32(dwRaw);
    LAYOUT_CDAB: dwRaw := FC_SwapWords32(dwRaw);
    LAYOUT_DCBA: dwRaw := FC_ReverseBytes32(dwRaw);
END_CASE

wReg0 := DWORD_TO_WORD(SHR(dwRaw, 16));
wReg1 := DWORD_TO_WORD(dwRaw AND 16#0000FFFF);
```

### Implementation: 64-bit Values

```pascal
// Reverse the order of four 16-bit words: AB CD EF GH -> GH EF CD AB
FUNCTION FC_ReverseWords64 : LWORD
VAR_INPUT
    lwIn : LWORD;
END_VAR

FC_ReverseWords64 := SHL(lwIn AND 16#000000000000FFFF, 48)
                  OR SHL(lwIn AND 16#00000000FFFF0000, 16)
                  OR SHR(lwIn AND 16#0000FFFF00000000, 16)
                  OR SHR(lwIn AND 16#FFFF000000000000, 48);

// Swap the bytes inside every 16-bit word of a 64-bit value
// FUNCTION FC_SwapBytesInWords64 : LWORD
FC_SwapBytesInWords64 := SHL(lwIn AND 16#00FF00FF00FF00FF, 8)
                      OR SHR(lwIn AND 16#FF00FF00FF00FF00, 8);
```

A `LREAL` read from four registers follows the same idea: assemble the registers into an `LWORD`, apply the required swap, then reinterpret the bits as `LREAL`. Not every runtime supports `LWORD` shifts or `LREAL` unions, so confirm support before relying on this.

### Implementation: Byte Array Method

When data arrives as a byte array, for example from a message instruction or a socket buffer, address the bytes explicitly instead of shifting.

```pascal
VAR
    abRx : ARRAY[0..3] OF BYTE;      // Received bytes in arrival order
    dwValue : DWORD;
END_VAR

// Layout ABCD: abRx = [A, B, C, D]
dwValue := SHL(BYTE_TO_DWORD(abRx[0]), 24)
        OR SHL(BYTE_TO_DWORD(abRx[1]), 16)
        OR SHL(BYTE_TO_DWORD(abRx[2]),  8)
        OR      BYTE_TO_DWORD(abRx[3]);

// Layout DCBA (little-endian): abRx = [D, C, B, A]
dwValue := SHL(BYTE_TO_DWORD(abRx[3]), 24)
        OR SHL(BYTE_TO_DWORD(abRx[2]), 16)
        OR SHL(BYTE_TO_DWORD(abRx[1]),  8)
        OR      BYTE_TO_DWORD(abRx[0]);
```

Placing each byte by index makes the layout explicit, which is easier to audit than a chain of swap functions. It is a good choice for protocol parsers.

### Implementation: A Reusable Layout Converter

Isolating all layout handling in one module reduces errors. The application logic then sees only native values.

```pascal
FUNCTION_BLOCK FB_RegisterDecoder
VAR_INPUT
    aRegs       : ARRAY[0..1] OF WORD;
    eLayout     : E_WordLayout := LAYOUT_ABCD;
    eType       : (DT_DWORD, DT_DINT, DT_REAL);
END_VAR
VAR_OUTPUT
    dwValue : DWORD;
    diValue : DINT;
    rValue  : REAL;
    bValid  : BOOL;
END_VAR
VAR
    dwRaw : DWORD;
    uConv : U_Real32;
END_VAR

dwRaw := SHL(WORD_TO_DWORD(aRegs[0]), 16) OR WORD_TO_DWORD(aRegs[1]);

CASE eLayout OF
    LAYOUT_BADC: dwRaw := FC_SwapBytesInWords32(dwRaw);
    LAYOUT_CDAB: dwRaw := FC_SwapWords32(dwRaw);
    LAYOUT_DCBA: dwRaw := FC_ReverseBytes32(dwRaw);
END_CASE

dwValue := dwRaw;
diValue := DWORD_TO_DINT(dwRaw);
uConv.dw := dwRaw;
rValue  := uConv.r;

// Reject non-finite or absurd REAL values: exponent bits all ones means NaN or Inf
bValid := (eType <> DT_REAL) OR ((dwRaw AND 16#7F800000) <> 16#7F800000);
```

The `bValid` check is a useful guard. An exponent field of all ones (`16#7F800000` mask) means `NaN` or infinity, which is a common result of a wrong layout.

### Auto-Detection of the Layout

If a device's layout is unknown, a commissioning routine can read a known reference value and test which layout produces it.

```pascal
// Commissioning helper: find the layout that turns the received registers into the expected value
fbCandidate[0] := FC_RegsToReal(wReg0, wReg1, LAYOUT_ABCD);
fbCandidate[1] := FC_RegsToReal(wReg0, wReg1, LAYOUT_BADC);
fbCandidate[2] := FC_RegsToReal(wReg0, wReg1, LAYOUT_CDAB);
fbCandidate[3] := FC_RegsToReal(wReg0, wReg1, LAYOUT_DCBA);

FOR i := 0 TO 3 DO
    IF ABS(fbCandidate[i] - rExpected) < 0.001 THEN
        eDetectedLayout := INT_TO_E_WordLayout(i);
        bLayoutFound := TRUE;
    END_IF
END_FOR
```

Use this only as a commissioning aid with a known value that is not symmetric under any swap. A value such as `16#12345678` (or a `REAL` that is not a repeated pattern) identifies the layout uniquely. A value such as `0.0` or `16#00000000` is useless as a test, because every layout gives the same result. [Inference] Auto-detection in production logic is risky because a reference value can match by chance. Prefer a fixed, documented layout in the final configuration.

### Platform and Protocol Notes

The following reflects commonly documented behavior. Confirm against the specific product and firmware version, because defaults and names differ.

| Platform / protocol | Typical byte order behavior | Practical guidance |
| --- | --- | --- |
| **Modbus TCP and RTU** | Big-endian bytes within each 16-bit register. Multi-register order is undefined by the specification. | Check each device's register map for "word order." Many devices use ABCD, many use CDAB. |
| **Siemens S7 (S7-300/400/1200/1500)** | Native big-endian layout (ABCD) for multi-byte values in data blocks | Swapping is usually needed when exchanging data with little-endian partners or when using Modbus devices that use CDAB. |
| **Rockwell Logix** | Little-endian internal storage | Handles swapping in message instructions and in Modbus add-on profiles. Check the vendor's documentation for the module in use. |
| **CODESYS-based controllers** | Typically little-endian on x86 and ARM targets | The byte order of the target CPU decides the in-memory layout. Verify on the actual target. |
| **Mitsubishi, Omron, and others** | Vary by family and by instruction | Many offer swap instructions for words and bytes, and some provide data-type-specific "swap" conversion functions. |
| **EtherNet/IP (CIP)** | Little-endian for CIP data types | Use the order given in the device's EDS or documentation. |
| **PROFINET and PROFIBUS** | Big-endian (network byte order) | Native on Siemens controllers. Other vendors convert at the stack level. |
| **OPC UA** | Little-endian binary encoding specified by the standard | The client and server stacks handle conversion. Application code rarely swaps. |
| **MQTT / JSON payloads** | Text-based or application-defined | No byte swapping for text formats. Binary payloads follow whatever the application defines. |

[Unverified] The exact internal storage and any helper instructions differ by PLC family, so consult the product manual before assuming a layout.

Many PLC platforms provide built-in swap instructions or conversion functions (for example, byte swap, word swap, or swap-and-move instructions). Use them where available because they are tested and optimized, but verify their exact semantics, particularly how a "swap" instruction treats 32-bit versus 64-bit operands.

### Mapping Registers in a Modbus Device

```plaintext
Device register map (example):
    Address  Type   Description              Word order
    40001    REAL   Flow rate (m3/h)         CDAB
    40003    REAL   Temperature (degC)       CDAB
    40005    UDINT  Total volume (litres)    CDAB
    40007    UINT   Status word              n/a (16-bit)

Read request:  Function 03, start 40001, quantity 7
Response:      7 registers received as an array wRegs[0..6]

Decoding:
    rFlow  := FC_RegsToReal(wRegs[0], wRegs[1], LAYOUT_CDAB);
    rTemp  := FC_RegsToReal(wRegs[2], wRegs[3], LAYOUT_CDAB);
    udiVol := FC_SwapWords32(SHL(WORD_TO_DWORD(wRegs[4]),16) OR WORD_TO_DWORD(wRegs[5]));
    wStatus := wRegs[6];
```

Keep the layout in one configuration constant per device, so changing the device profile needs only one edit.

### Strings and Characters

Strings in register-based protocols are usually packed two characters per register. A device may place the first character in the high byte (ABCD-style) or in the low byte (byte-swapped).

| Sent string `"HELLO"` | Register 0 | Register 1 | Register 2 |
| --- | --- | --- | --- |
| High byte first | `16#4845` ("HE") | `16#4C4C` ("LL") | `16#4F00` ("O" and null) |
| Low byte first | `16#4548` | `16#4C4C` | `16#004F` |

If a received string appears as `EHLLO`, the characters are swapped inside each register, and a byte swap of every register restores it. Odd-length strings add a padding byte, whose position depends on the device. Check the string length convention (null-terminated, fixed length, or length-prefixed) in the device documentation.

### Bit-Level Data Within Registers

Status and alarm words pack up to 16 flags into one register. Byte swapping a status word moves flags from bits 0 to 7 into bits 8 to 15 and vice versa.

- If a status word is correct but a few flags seem to be reported on the wrong bit, check for a byte swap.
- Bit numbering varies by vendor, with bit 0 being the LSB in most PLC conventions. Some device manuals number bits from the MSB. Verify by toggling a known condition and observing which bit changes.

### Testing and Commissioning Checklist

- Obtain the device's register map and note the word and byte order for each data type, if documented.
- Test every data type with values that are not symmetric under swapping, such as `16#12345678` for 32-bit integers and `123.456` for `REAL`.
- Test boundary values: zero, negative numbers, the maximum and minimum of the type, and values above 65535 for 32-bit integers.
- Compare PLC values with the device's own display or configuration software for at least two operating points.
- Write a value from the PLC to the device, read it back through the device's display, and confirm both directions use the correct layout.
- Confirm that `REAL` values never show `NaN` or `Inf` during normal operation, and add a validity check in the decoder.
- Verify string and status-word handling separately, because they follow different rules than numbers.
- After any gateway, firmware, or device replacement, repeat the test because defaults can change.
- Record the confirmed layout for each device in the project documentation.

### Common Pitfalls

1. **Assuming a vendor's name for a layout.** Terms such as "big-endian" or "little-endian" are used inconsistently for word order. Define layouts by explicit byte sequence.
2. **Swapping the wrong level.** A byte swap is applied when a word swap is needed, or both are applied when only one is needed. Compare with a known test value.
3. **Numeric conversion instead of bit reinterpretation.** Converting a `DWORD` to `REAL` with a type-conversion function changes the numeric value (for example `16#3F800000` becomes 1065353216.0), while a bit-cast produces `1.0`. Use a union, a pointer, or a dedicated bit-cast function.
4. **Swapping signed types with sign extension.** Shifting `INT` or `DINT` can propagate the sign bit. Use unsigned types for swap operations.
5. **Applying the swap twice.** A swap in the driver and another in the application cancel each other. Do the conversion in exactly one place.
6. **Using zero or symmetric values to test.** A value like `0.0` or `16#AAAAAAAA` looks the same under several layouts.
7. **Forgetting the transmit path.** Receive decoding is correct but written setpoints are not swapped, so the device receives wrong values.
8. **Mixed layouts within one device.** Some devices use one order for `REAL` and another for `DINT` or for 64-bit values. Test each type.
9. **Ignoring the endianness of the PLC itself.** On a little-endian CPU the memory image of a `DWORD` is already reversed relative to the wire order. Think in terms of values and explicit conversion, not memory dumps.
10. **Changing a gateway setting without re-testing.** A converter's swap option silently changes every value passing through it.
11. **Assuming string and numeric data share one byte order.** Strings often need different handling.
12. **No validity check.** Without a `NaN` or range check, a wrong layout can drive an output with a nonsense value.

### Best Practices Summary

| Area | Recommendation |
| --- | --- |
| Layout definition | Describe every layout as an explicit byte sequence (ABCD, BADC, CDAB, DCBA) per device and per data type |
| Location | Centralize swapping in one converter function or function block, and keep application logic in native types |
| Type safety | Use unsigned types (`WORD`, `DWORD`, `LWORD`) for shifts and masks, and bit-cast for `REAL` |
| Configuration | Store the layout as a named constant or parameter per device profile |
| Validation | Check `REAL` for `NaN` or `Inf` and values for plausible ranges |
| Testing | Use asymmetric known values and verify both read and write directions |
| Documentation | Record the confirmed layout of every device, gateway, and register block |
| Built-in instructions | Use vendor swap instructions where available, and verify their semantics |
| Re-testing | Repeat tests after any firmware, gateway, or device replacement |
| Safety | Do not use unvalidated swapped data in safety-related decisions |

**Conclusion**

Byte and word swapping is a data-interpretation problem that sits between the wire format and the PLC's native data types. The four layouts (ABCD, BADC, CDAB, DCBA) cover the combinations that appear in practice, and the correct one is a property of each device that must be confirmed by test, not assumed. A clean design isolates the conversion in a single, tested module, uses unsigned bit operations and bit reinterpretation, validates results, and records the confirmed layout for each device. Internal storage order, built-in instruction behavior, and protocol defaults vary by platform, vendor, and firmware version, so verify them against the product documentation and confirm the result on the actual system.

**Related Topics**

- Endianness in industrial protocols
- Modbus register mapping and multi-register values
- IEEE 754 floating-point representation
- Data consistency and handshaking
- Type conversion and bit-casting in IEC 61131-3
- Shift, rotate, and bitwise instructions
- String handling and character encoding in PLCs
- EtherNet/IP CIP data types and EDS files
- PROFINET and PROFIBUS data formats
- OPC UA binary encoding
- Gateway and protocol converter configuration
- Device profile libraries and reusable decoder function blocks
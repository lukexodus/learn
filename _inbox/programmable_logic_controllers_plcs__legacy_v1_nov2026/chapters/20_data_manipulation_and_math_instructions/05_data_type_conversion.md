## Data Type Conversion


Data type conversion changes the representation of a value from one PLC data type to another so that instructions, tags, and communication partners that expect different types can exchange data correctly. Conversions are needed when scaling analog values, combining mixed-type math, exchanging data with HMIs, drives, and other controllers, displaying numbers as text, and decoding packed or BCD-coded inputs.

> Instruction names, rounding rules, overflow behavior, and implicit conversion rules differ by vendor, controller family, and firmware version. Confirm details against the manufacturer's instruction reference for your exact platform.

---

### Learning Progression

We need to build this topic in order, because each layer depends on the previous one:

1. **Bits, bytes, words, and number systems**, because a data type is a rule for interpreting a fixed number of bits.
2. **The common PLC data types**, because a conversion is always "from type A to type B."
3. **Value conversion versus bit reinterpretation**, because the same 32 bits can mean different numbers.
4. **Integer-to-integer conversion** (widening and narrowing).
5. **Integer-to-REAL and REAL-to-integer conversion**, including rounding.
6. **BCD conversion**, used with thumbwheels and displays.
7. **Boolean, bit, and word packing**.
8. **String and numeric conversion**.
9. **Time and date conversion**.
10. **Implicit versus explicit conversion, pitfalls, and testing.**

---

### Prerequisites

#### Prerequisite 1: Bits, Bytes, and Words

A **bit** holds 0 or 1. A **byte** is 8 bits. A **word** is typically 16 bits, and a **double word** is 32 bits. The number of bits sets how many distinct values a type can hold: $2^n$ values for $n$ bits.

#### Prerequisite 2: Binary, Hexadecimal, and Two's Complement

- **Hexadecimal** writes 4 bits per digit. In IEC 61131-3 notation, `16#00FF` is hexadecimal 00FF.
- **Two's complement** is the standard way signed integers are stored. The most significant bit (MSB) is the sign bit. For an $n$-bit signed integer, the range is:

$$-2^{n-1} \le x \le 2^{n-1} - 1$$

For $n = 16$, this gives $-32768$ to $32767$.

**Worked example.** The 16-bit pattern `16#FFFF` is:

- Unsigned interpretation: $65535$
- Signed (two's complement) interpretation: $65535 - 65536 = -1$

The bits are identical, and only the interpretation differs. This is the central idea behind data type conversion.

#### Prerequisite 3: IEEE 754 Floating Point (REAL)

A 32-bit **REAL** is stored as three fields: 1 sign bit, 8 exponent bits, and 23 mantissa (fraction) bits. For normal numbers:

$$x = (-1)^s \times (1 + m) \times 2^{e - 127}$$

where $s$ is the sign bit, $m$ is the fraction (0 to just under 1), and $e$ is the stored exponent. A REAL has about 7 significant decimal digits of precision. A 64-bit **LREAL** has 52 mantissa bits and about 15 to 16 significant digits.

#### Prerequisite 4: The Common PLC Data Types

| Type | Size | Range or meaning |
| --- | --- | --- |
| BOOL | 1 bit | 0 or 1 |
| BYTE | 8 bits | Bit string (no sign) |
| WORD | 16 bits | Bit string (no sign) |
| DWORD | 32 bits | Bit string (no sign) |
| SINT | 8 bits | $-128$ to $127$ |
| USINT | 8 bits | $0$ to $255$ |
| INT | 16 bits | $-32768$ to $32767$ |
| UINT | 16 bits | $0$ to $65535$ |
| DINT | 32 bits | $-2147483648$ to $2147483647$ |
| UDINT | 32 bits | $0$ to $4294967295$ |
| LINT / ULINT | 64 bits | Signed / unsigned 64-bit |
| REAL | 32 bits | IEEE 754 single precision |
| LREAL | 64 bits | IEEE 754 double precision |
| STRING | Variable | Character sequence |
| TIME | 32 bits (IEC; Siemens) | Duration |
| DATE, TIME_OF_DAY, DATE_AND_TIME | Varies | Calendar types |

> Availability differs by platform. Rockwell Logix offers BOOL, SINT, INT, DINT, LINT, REAL, and STRING as native atomic types, and it has no native unsigned integer types for general logic. Classic SLC 500 and PLC-5 controllers use 16-bit integer files, floating-point files, and string files.

**Checkpoint 1.** Before continuing, confirm you can answer:

- What decimal value does the 16-bit pattern `16#8000` have as a signed INT? *(−32768)*
- How many distinct values can a UINT hold? *(65536)*
- Why can the same 16 bits represent two different numbers? *(Signed and unsigned types interpret the sign bit differently.)*

---

### Core Concepts

#### Two Kinds of Conversion

| Kind | What happens | Example |
| --- | --- | --- |
| **Value conversion** | The numeric value is preserved (where possible) and the bits are rewritten for the new type | `INT 1` to `REAL 1.0` |
| **Bit reinterpretation** | The bits are left unchanged and read under a different type | Reading the bits of `REAL 1.0` as a `DWORD`, giving `16#3F800000` |

Most conversion instructions and functions perform **value conversion**. Raw block copies and type-punning instructions perform **bit reinterpretation**.

#### Widening and Narrowing

- **Widening** converts to a type with more bits or a larger range (for example INT to DINT). It is normally lossless.
- **Narrowing** converts to a type with fewer bits or a smaller range (for example DINT to INT, or REAL to INT). It can lose data through overflow, truncation, or rounding.

(svg_diagram) — the raw SVG below renders natively in Markdown environments such as Obsidian.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="13">
<title>Conversion Paths Between PLC Data Types (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-weight="bold" fill="currentColor">Conversion Paths Between PLC Data Types (svg_diagram)</text>
<rect x="40" y="60" width="90" height="40" rx="4" fill="#dbeafe" stroke="#1e3a8a" />
<text x="85" y="85" text-anchor="middle" fill="#111111">SINT</text>
<rect x="190" y="60" width="90" height="40" rx="4" fill="#dbeafe" stroke="#1e3a8a" />
<text x="235" y="85" text-anchor="middle" fill="#111111">INT</text>
<rect x="340" y="60" width="90" height="40" rx="4" fill="#dbeafe" stroke="#1e3a8a" />
<text x="385" y="85" text-anchor="middle" fill="#111111">DINT</text>
<rect x="490" y="60" width="90" height="40" rx="4" fill="#dbeafe" stroke="#1e3a8a" />
<text x="535" y="85" text-anchor="middle" fill="#111111">LINT</text>
<line x1="130" y1="80" x2="188" y2="80" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="280" y1="80" x2="338" y2="80" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="430" y1="80" x2="488" y2="80" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="310" y="125" text-anchor="middle" fill="currentColor">Widening: normally lossless</text>
<rect x="190" y="170" width="90" height="40" rx="4" fill="#fef3c7" stroke="#92400e" />
<text x="235" y="195" text-anchor="middle" fill="#111111">REAL</text>
<rect x="340" y="170" width="90" height="40" rx="4" fill="#fef3c7" stroke="#92400e" />
<text x="385" y="195" text-anchor="middle" fill="#111111">LREAL</text>
<line x1="280" y1="190" x2="338" y2="190" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="235" y1="100" x2="235" y2="168" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="385" y1="100" x2="385" y2="168" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="245" y="140" fill="currentColor">to REAL</text>
<text x="395" y="140" fill="currentColor">to LREAL</text>
<rect x="540" y="170" width="110" height="40" rx="4" fill="#fee2e2" stroke="#7f1d1d" />
<text x="595" y="195" text-anchor="middle" fill="#111111">BCD word</text>
<rect x="40" y="170" width="110" height="40" rx="4" fill="#dcfce7" stroke="#14532d" />
<text x="95" y="195" text-anchor="middle" fill="#111111">STRING</text>
<line x1="190" y1="200" x2="152" y2="200" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<line x1="540" y1="200" x2="432" y2="200" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr2)" />
<text x="380" y="260" text-anchor="middle" fill="currentColor">Narrowing (REAL to INT, DINT to INT): rounding, truncation, or overflow possible</text>
<text x="380" y="285" text-anchor="middle" fill="currentColor">Bit reinterpretation (DWORD to REAL and similar) keeps bits, changes meaning</text>
</svg>

---

### Integer-to-Integer Conversion

#### Widening Signed Integers (Sign Extension)

When a signed value is widened, the sign bit is copied into the new upper bits so the value is preserved.

**Worked example.** INT value $-2$ is `16#FFFE`. Widened to DINT it becomes `16#FFFFFFFE`, which is still $-2$.

#### Widening Unsigned Integers (Zero Extension)

For unsigned types, the new upper bits are filled with 0. UINT `16#FFFE` ($65534$) becomes UDINT `16#0000FFFE` ($65534$).

> **Pitfall.** Treating a UINT-valued word as a signed INT before widening gives the wrong result: `16#FFFE` read as INT is $-2$ and sign-extends to `16#FFFFFFFE`, which is $4294967294$ as a UDINT. Convert the type first (for example UINT to UDINT), not the bits.

#### Narrowing Integers

If the value fits in the destination range, it is preserved. If not, the outcome depends on the platform:

| Behavior | Description |
| --- | --- |
| Truncation (modular wrap) | Only the low-order bits are kept |
| Saturation (clamping) | The result is set to the destination minimum or maximum |
| Flag or fault | An overflow flag is set or an error is reported |

**Worked example of truncation.** DINT $70000$ narrowed to a 16-bit INT by keeping the low 16 bits:

$$70000 \bmod 65536 = 4464$$

In hexadecimal, $70000 = \text{16\#00011170}$, and the retained low word is $\text{16\#1170} = 4464$.

**Worked example with sign change.** DINT $40000$ narrowed to INT by truncation:

$$\text{16\#9C40} \text{ as signed 16-bit} = 40000 - 65536 = -25536$$

A positive value turns negative because bit 15 became the sign bit.

> [Inference] On many Logix and IEC platforms, a plain move or conversion of an out-of-range DINT into an INT keeps only the low-order bits, while some platforms clamp or flag instead. This is based on commonly observed behavior and must be verified for your controller.

#### Safe Narrowing Pattern

Range-check before narrowing:

```iecst
IF (Big_Value >= -32768) AND (Big_Value <= 32767) THEN
    Small_Value := DINT_TO_INT(Big_Value);
    Convert_OK := TRUE;
ELSE
    Convert_OK := FALSE;
END_IF;
```

Or clamp to the destination range:

```iecst
Small_Value := DINT_TO_INT(LIMIT(MN := -32768, IN := Big_Value, MX := 32767));
```

#### Signed and Unsigned Reinterpretation

| 16-bit pattern | As INT | As UINT |
| --- | --- | --- |
| `16#0000` | 0 | 0 |
| `16#7FFF` | 32767 | 32767 |
| `16#8000` | −32768 | 32768 |
| `16#FFFF` | −1 | 65535 |

A common real-world case is a 16-bit analog input card that returns 0 to 65535 as raw counts but is mapped to a signed INT tag. Counts above 32767 then read as negative. Convert to DINT or REAL using the **unsigned** interpretation first:

```iecst
Raw_UINT := WORD_TO_UINT(Raw_Word);
Raw_DINT := UINT_TO_DINT(Raw_UINT);
```

---

### Integer-to-REAL Conversion

Converting an integer to REAL preserves the value when it can be represented exactly. A 32-bit REAL has a 24-bit significand (23 stored bits plus an implicit leading 1), so integers with magnitude up to $2^{24} = 16777216$ convert exactly.

$$\text{Exact integer range in REAL: } |n| \le 2^{24} = 16\,777\,216$$

**Worked example.** DINT $16777217$ cannot be represented exactly in a 32-bit REAL. It converts to the nearest representable value, $16777216.0$. Large DINT counters (for example totalizers) lose resolution if stored in a REAL.

| Source | Destination | Exact for all values? |
| --- | --- | --- |
| INT (16-bit) | REAL | Yes |
| DINT (32-bit) | REAL | No, above $2^{24}$ |
| DINT (32-bit) | LREAL | Yes ($\text{LREAL}$ has a 53-bit significand) |
| LINT (64-bit) | LREAL | No, above $2^{53}$ |

---

### REAL-to-Integer Conversion

Converting a REAL to an integer discards the fractional part. How that happens is determined by the **rounding mode**.

#### Rounding Methods

| Method | Rule | $2.5$ | $3.5$ | $-2.5$ | $2.4$ |
| --- | --- | --- | --- | --- | --- |
| Truncate (toward zero) | Drop the fraction | 2 | 3 | −2 | 2 |
| Floor (toward $-\infty$) | Largest integer $\le x$ | 2 | 3 | −3 | 2 |
| Ceiling (toward $+\infty$) | Smallest integer $\ge x$ | 3 | 4 | −2 | 3 |
| Round half away from zero | Ties move away from 0 | 3 | 4 | −3 | 2 |
| Round half to even (banker's) | Ties go to the even neighbor | 2 | 4 | −2 | 2 |

#### Platform Behavior (Typical)

| Platform | Instruction or function | Behavior (verify for your version) |
| --- | --- | --- |
| Rockwell Logix | `MOV` or `CPT` from REAL to integer | Rounds to nearest; ties go to even in documented behavior |
| Rockwell Logix | `TRN` (Truncate) | Drops the fractional part |
| Rockwell SLC / PLC-5 | `MOV` or `CPT` to integer | Rounds to nearest |
| Siemens TIA Portal | `CONVERT` | Rounds to nearest; ties go to even |
| Siemens TIA Portal | `ROUND`, `TRUNC`, `CEIL`, `FLOOR` | Explicit, named behavior |
| IEC 61131-3 | `REAL_TO_INT` | Implementation-defined; commonly round to nearest |
| IEC 61131-3 | `TRUNC` | Truncation toward zero |

> [Unverified] The rounding of exact ties (for example $2.5$) differs between platforms and between firmware versions. Treat ties as implementation-defined and select an explicit function (`TRUNC`, `FLOOR`, `CEIL`, or `ROUND`) when the result matters.

#### Overflow When Converting REAL to Integer

If the REAL magnitude exceeds the integer range, the result is implementation-defined. Check the range first:

```iecst
IF (Temp_Real >= -32768.0) AND (Temp_Real <= 32767.0) THEN
    Temp_Int := REAL_TO_INT(Temp_Real);
ELSE
    Temp_Int := 0;
    Convert_Fault := TRUE;
END_IF;
```

#### Special REAL Values: NaN and Infinity

REAL arithmetic can produce **NaN** (not a number, for example $0.0/0.0$) and **infinity** (for example $1.0/0.0$). Converting these to integers typically gives an undefined or platform-specific result. Check for them before conversion. Many platforms provide status bits or checks for invalid floating-point results (for example Logix math status flags, or the Siemens `ENO` output and the `OK`/`NOT_OK` checks).

#### Preserving Fractional Resolution with Fixed-Point Scaling

If you need fractional resolution but must store an integer (for example an HMI that displays tenths), scale first:

$$\text{Temp\_x10} = \text{round}(\text{Temp\_Real} \times 10)$$

**Worked example.** `Temp_Real = 23.47`

$$23.47 \times 10 = 234.7 \rightarrow 235$$

The HMI divides by 10 to show 23.5. Fixed-point scaling is a common approach for communication, and the scale factor must be documented for both sides.

---

### Analog Scaling as Conversion

Raw analog input counts must be converted to engineering units. This is a linear conversion from a raw range to an engineering range:

$$y = y_{min} + \frac{(x - x_{min})}{(x_{max} - x_{min})} \times (y_{max} - y_{min})$$

**Worked example.** A 4 to 20 mA input delivers raw counts 6242 to 31208 (example card range; check your card's data sheet). Convert to 0 to 100 psi.

For $x = 18725$:

$$y = 0 + \frac{18725 - 6242}{31208 - 6242} \times 100 = \frac{12483}{24966} \times 100 = 50.0 \text{ psi}$$

**Implementation guidance**

1. Convert the raw input to REAL first.
2. Perform the scaling arithmetic in REAL (or LREAL).
3. Guard against division by zero when $x_{max} = x_{min}$.
4. Clamp the result to the engineering range if the input can go out of range.

```iecst
Raw_Real := DINT_TO_REAL(UINT_TO_DINT(WORD_TO_UINT(Raw_Word)));
Span_In  := Raw_Max - Raw_Min;
IF Span_In <> 0.0 THEN
    Eng_Value := Eng_Min + ((Raw_Real - Raw_Min) / Span_In) * (Eng_Max - Eng_Min);
ELSE
    Eng_Value := Eng_Min;
END_IF;
```

> **Pitfall.** Performing the scaling in integer arithmetic truncates the division early. $(12483 / 24966) \times 100$ in integers gives $0 \times 100 = 0$. Always multiply before dividing in integer math, or convert to REAL first.

---

### BCD Conversion

#### Prerequisite: What BCD Is

**Binary-coded decimal (BCD)** stores each decimal digit in its own 4-bit group (a nibble). The decimal value $1234$ is stored as `16#1234`. The pure binary value $1234$ would be `16#04D2`. BCD is used with thumbwheel switches, 7-segment displays, some counters, and older devices.

| Decimal | Binary (16-bit) | BCD (16-bit) |
| --- | --- | --- |
| 0 | `16#0000` | `16#0000` |
| 9 | `16#0009` | `16#0009` |
| 10 | `16#000A` | `16#0010` |
| 25 | `16#0019` | `16#0025` |
| 1234 | `16#04D2` | `16#1234` |
| 9999 | `16#270F` | `16#9999` |

A 16-bit BCD word holds 4 digits ($0$ to $9999$). A 32-bit BCD double word holds 8 digits. Nibbles with values `A` to `F` (decimal 10 to 15) are invalid in BCD.

#### Conversion Formulas

BCD to binary for a 4-digit BCD word with digits $d_3 d_2 d_1 d_0$:

$$\text{Binary} = 1000\,d_3 + 100\,d_2 + 10\,d_1 + d_0$$

Binary to BCD, where $\lfloor \cdot \rfloor$ is integer division and mod is the remainder:

$$d_0 = n \bmod 10,\quad d_1 = \lfloor n/10 \rfloor \bmod 10,\quad d_2 = \lfloor n/100 \rfloor \bmod 10,\quad d_3 = \lfloor n/1000 \rfloor$$

**Worked example (binary to BCD).** $n = 1234$: $d_0 = 4$, $d_1 = 3$, $d_2 = 2$, $d_3 = 1$, giving `16#1234`.

**Worked example (BCD to binary).** `16#0275` has digits 0, 2, 7, 5:

$$0 \times 1000 + 2 \times 100 + 7 \times 10 + 5 = 275$$

#### Platform Instructions

| Platform | BCD to binary | Binary to BCD |
| --- | --- | --- |
| Rockwell Logix | `FRD` (From BCD) | `TOD` (To BCD) |
| Rockwell SLC / PLC-5 | `FRD` | `TOD` |
| Siemens TIA Portal | `CONVERT` from BCD16 or BCD32, or `BCD16_TO_INT` / `BCD32_TO_DINT` | `INT_TO_BCD16` / `DINT_TO_BCD32` |
| Mitsubishi | `BIN` | `BCD` |
| Omron | `BIN` | `BCD` |
| IEC 61131-3 | `BCD_TO_INT` (or `BCD_TO_UINT`) | `INT_TO_BCD` (or `UINT_TO_BCD`) |

#### Structured Text Implementation (Portable Form)

```iecst
// BCD word to integer (4 digits)
Bin_Value := ((Bcd_Word AND 16#F000) / 4096) * 1000
           + ((Bcd_Word AND 16#0F00) / 256)  * 100
           + ((Bcd_Word AND 16#00F0) / 16)   * 10
           +  (Bcd_Word AND 16#000F);

// Integer to BCD word (valid for 0 to 9999)
Bcd_Word := SHL(IN := (Bin_Value / 1000) MOD 10, N := 12)
         OR SHL(IN := (Bin_Value / 100)  MOD 10, N := 8)
         OR SHL(IN := (Bin_Value / 10)   MOD 10, N := 4)
         OR        (Bin_Value MOD 10);
```

> Type conventions (for example whether `/` on integers is integer division, and how mixed-type expressions are promoted) vary slightly by language implementation. Declare variables with consistent types (for example all `DINT`) and verify results.

#### Invalid BCD Detection

Reading a BCD input where a nibble exceeds 9 (a wiring fault or a switch error) can trigger a math fault or a wrong result. Validate each nibble:

```iecst
Nibble_Bad := ((Bcd_Word AND 16#000F) > 9)
           OR (((Bcd_Word AND 16#00F0) / 16) > 9)
           OR (((Bcd_Word AND 16#0F00) / 256) > 9)
           OR (((Bcd_Word AND 16#F000) / 4096) > 9);
```

On Logix controllers, `FRD` with an invalid BCD input can set a math status flag (for example the overflow flag in the status word); on older SLC processors the same condition can produce a minor or major fault, depending on configuration.

---

### Bit, Byte, and Word Packing and Unpacking

#### Boolean Array to Word

Packing several BOOL values into a WORD is used for compact communication to HMIs and drives.

$$\text{Word} = \sum_{i=0}^{15} b_i \cdot 2^i$$

**Worked example.** Bits 0, 3, and 7 set:

$$2^0 + 2^3 + 2^7 = 1 + 8 + 128 = 137 = \text{16\#0089}$$

```iecst
// Pack: set bit i of Word when Flag[i] is TRUE
Status_Word := 0;
FOR i := 0 TO 15 DO
    IF Flag[i] THEN
        Status_Word := Status_Word OR SHL(IN := 1, N := i);
    END_IF;
END_FOR;

// Unpack: read bit i of Word
FOR i := 0 TO 15 DO
    Flag[i] := (Status_Word AND SHL(IN := 1, N := i)) <> 0;
END_FOR;
```

#### Platform-Specific Shortcuts

| Platform | Mechanism |
| --- | --- |
| Rockwell Logix | Direct bit addressing of integer tags: `Status_Word.3` |
| Siemens S7-1200/1500 | Slice access: `Status_Word.%X3` (bit), `Status_Word.%B0` (byte), `Status_Word.%W1` (word) |
| Siemens TIA Portal | `WORD_TO_BOOL` conversion functions, or `SCATTER` and `GATHER` instructions (availability varies by CPU and version) |
| CODESYS | Direct bit access: `Status_Word.3`; also `UNION` types |

#### Combining Words and Bytes

Two 16-bit words form one 32-bit value:

$$D = (W_{high} \ll 16) \;\lor\; W_{low}$$

**Worked example.** $W_{high} = \text{16\#0001}$, $W_{low} = \text{16\#86A0}$:

$$D = \text{16\#000186A0} = 100000$$

This is common for 32-bit values transmitted as two consecutive 16-bit registers. Byte or word order (endianness) differs between devices, so confirm which register holds the high-order half.

#### Byte and Word Order (Endianness)

| Convention | Description |
| --- | --- |
| Big-endian | Most significant byte at the lowest address |
| Little-endian | Least significant byte at the lowest address |

- Siemens S7 controllers store data big-endian.
- Rockwell Logix controllers store data little-endian.
- Modbus transmits each 16-bit register big-endian, but the order of the two registers within a 32-bit value is not defined by the standard, so different devices use different **word orders** (often described as "ABCD", "CDAB", "BADC", or "DCBA" byte layouts).

**Worked example.** The 32-bit value `16#12345678` is sent in two Modbus registers:

| Layout name | Register 1 | Register 2 |
| --- | --- | --- |
| ABCD (high word first) | `16#1234` | `16#5678` |
| CDAB (low word first) | `16#5678` | `16#1234` |
| BADC (byte-swapped within words) | `16#3412` | `16#7856` |
| DCBA (fully reversed) | `16#7856` | `16#3412` |

Reconstructing a value with the wrong layout gives a wrong number rather than an error, so test with a known value during commissioning.

---

### Bit Reinterpretation (Type Punning)

Sometimes the bits must be reused under a different type, for example to extract a REAL from two 16-bit communication registers.

**Worked example.** The REAL value $1.0$ has bit pattern `16#3F800000`. Two registers `16#3F80` (high) and `16#0000` (low) assembled into a DWORD give `16#3F800000`. Reading those bits as a REAL gives $1.0$.

Decoding a REAL manually from its bit fields:

$$\text{16\#3F800000}: s = 0,\; e = \text{16\#7F} = 127,\; m = 0 \Rightarrow x = (1 + 0) \times 2^{127 - 127} = 1.0$$

#### Methods by Platform

| Platform | Method |
| --- | --- |
| Rockwell Logix | `COP` (raw copy) from a DINT to a REAL; or a UDT or `ALIAS` with overlaid types |
| Siemens TIA Portal | `MOVE` between same-size bit-string and REAL (for example `DWORD` to `REAL` with matching width), or `DWORD_TO_REAL` where available; the PEEK/POKE or `SCATTER` family on some CPUs |
| CODESYS / TwinCAT | `UNION` type, or `MEMCPY`, or the `DWORD_TO_REAL` bit-reinterpreting function (library and version dependent) |
| IEC 61131-3 | Functions named `*_TO_*` between bit strings and numerics are implementation-defined; check whether they convert value or reinterpret bits |

> [Unverified] In IEC 61131-3, conversion functions between a bit-string type and a numeric type are not required to behave identically on every runtime. Some convert the bits, others convert the numeric value. Test with a known pattern such as `16#3F800000` before relying on a conversion function.

**Example of a `UNION` (CODESYS style).**

```iecst
TYPE U_RealBits :
UNION
    r : REAL;
    d : DWORD;
END_UNION
END_TYPE
```

Writing `d` and reading `r` reinterprets the bits.

---

### String and Numeric Conversion

#### Why It Is Needed

HMIs, message displays, barcode readers, serial devices, and log files exchange values as text. The program must convert between numeric types and strings.

#### Numeric to String

| Platform | Instruction or function | Notes |
| --- | --- | --- |
| Rockwell Logix | `DTOS` (DINT to String), `STOD` (String to DINT), `RTOS` (REAL to String), `STOR` (String to REAL) | Available on Studio 5000 controllers that support these instructions |
| Rockwell SLC / PLC-5 | `ASCII` instruction group (`ACI`, `AIC`) | Operates on ASCII integer or character strings |
| Siemens TIA Portal | `S_CONV`, `STRG_VAL`, `VAL_STRG`, `INT_TO_STRING` or `DINT_TO_STRING` | `STRG_VAL` and `VAL_STRG` provide format control |
| IEC 61131-3 | `INT_TO_STRING`, `REAL_TO_STRING`, `STRING_TO_INT`, `STRING_TO_REAL` | Format of the string result is implementation-defined |
| CODESYS | `TO_STRING`, `INT_TO_STRING`, `STRING_TO_INT` | The decimal separator and precision may vary |

#### Example: Building a Message

```iecst
Msg := CONCAT('Tank level: ', REAL_TO_STRING(Level_Real));
Msg := CONCAT(Msg, ' %');
```

#### Parsing Text to Numbers

String-to-number conversion needs validation, because a string such as `"12A4"` or an empty string is not a valid number.

```iecst
// Check the characters before converting
Valid := TRUE;
FOR i := 1 TO LEN(Input_Str) DO
    Ch := ASCII_AT(Input_Str, i);          // placeholder function name
    IF (Ch < 48) OR (Ch > 57) THEN
        Valid := FALSE;
    END_IF;
END_FOR;
IF Valid AND (LEN(Input_Str) > 0) THEN
    Value := STRING_TO_DINT(Input_Str);
END_IF;
```

> `ASCII_AT` is a placeholder for whatever character-access method your platform provides (for example `MID`, string indexing, or `CHAR_CODE`). Use the platform's actual function.

#### Manual ASCII Digit Conversion

A digit character maps to its numeric value by subtracting the ASCII code of `'0'`:

$$\text{value} = \text{ASCII code} - 48$$

| Character | ASCII (decimal) | Hex | Numeric value |
| --- | --- | --- | --- |
| `'0'` | 48 | `16#30` | 0 |
| `'5'` | 53 | `16#35` | 5 |
| `'9'` | 57 | `16#39` | 9 |

To convert a number to a digit character, add 48. The two-digit number $47$ becomes the characters `'4'` ($4 + 48 = 52$) and `'7'` ($7 + 48 = 55$).

#### String Layout Notes

- Rockwell Logix `STRING` types are structures with a `LEN` (length) member and a `DATA` byte array (default 82 characters).
- Siemens `STRING` has a maximum length byte and a current length byte in its header (default maximum 254 characters). `WSTRING` holds 16-bit characters.
- Assigning a longer string to a shorter destination type truncates the text on most platforms.

---

### Time and Date Conversion

| Conversion | Typical use | Notes |
| --- | --- | --- |
| `TIME` to `DINT` (milliseconds) | Using durations in arithmetic or timers | Siemens `TIME` is a signed 32-bit millisecond count; CODESYS `TIME` is unsigned milliseconds by default |
| `DINT` to `TIME` | Building a preset from an HMI integer | Use `DINT_TO_TIME` (Siemens, with TIME as ms) or `TO_TIME` (CODESYS) |
| `DATE_AND_TIME` to `STRING` | Log timestamps | Format is implementation-defined |
| `DATE_AND_TIME` to components | Reporting by year, month, day | Siemens `T_CONV`, `CONVERT`, and `DTL` structure members (`DTL.YEAR`, `DTL.MONTH`) |
| Logix `WallClockTime` | Date and time from the controller clock | `GSV` returns a structure with year, month, day, hour, minute, second components |

**Worked example (Siemens style).** A timer preset arrives from the HMI as a `DINT` number of seconds. The IEC `TIME` type is in milliseconds, so:

$$T_{ms} = N_s \times 1000$$

```iecst
Preset_Time := DINT_TO_TIME(HMI_Seconds * 1000);
```

On Rockwell Logix, timer presets and accumulators are DINT values counted in the timer's time base (typically 1 ms), so an HMI value in seconds is multiplied by 1000 in the same way.

---

### Implicit and Explicit Conversion

#### Definitions

- **Implicit conversion** (also called coercion): the compiler or instruction converts a type automatically when types are mixed in an expression or an operand.
- **Explicit conversion**: the programmer calls a function or instruction (for example `INT_TO_REAL`, `CONVERT`, `TOD`) that names the conversion.

#### Platform Behavior (Typical)

| Platform | Implicit conversion behavior |
| --- | --- |
| Rockwell Logix | `MOV`, `CPT`, and math instructions accept mixed numeric types and convert automatically; widening is automatic, narrowing is value-based and applies the destination type's behavior |
| Siemens TIA Portal | Strictly typed in many contexts. Mixed-type operands in ladder or FBD often need an explicit `CONVERT`. SCL permits implicit widening in many expressions but flags incompatible narrowing as errors |
| CODESYS | Supports implicit widening conversions; narrowing and bit-string-to-numeric conversions need explicit functions or produce warnings or errors depending on settings |
| IEC 61131-3 (standard) | Defines implicit conversion only for certain widening cases (for example `SINT` to `INT`). Other conversions need explicit `*_TO_*` functions |

#### Why Explicit Is Preferred

1. It documents intent for the next programmer.
2. It exposes narrowing points where overflow is possible.
3. It avoids platform-dependent promotion results.
4. It makes cross-vendor code more portable.

#### Mixed-Type Expression Pitfalls

**Integer division before conversion.**

```iecst
Result := INT_TO_REAL(A / B);       // integer division first, then converted
Result := INT_TO_REAL(A) / INT_TO_REAL(B);   // real division
```

With $A = 7$ and $B = 2$:

| Expression | Value |
| --- | --- |
| `INT_TO_REAL(A / B)` | $3.0$ |
| `INT_TO_REAL(A) / INT_TO_REAL(B)` | $3.5$ |

**Intermediate overflow.** Multiplying two INT values in INT arithmetic can overflow before the result is stored in a wider destination. For example $200 \times 200 = 40000$ exceeds the INT maximum $32767$. Convert operands to DINT before multiplying:

```iecst
Product := INT_TO_DINT(A) * INT_TO_DINT(B);
```

> [Inference] Some controllers compute intermediate results in a wider format than the operand type (for example Logix `CPT` evaluates its expression in floating-point or in a wider integer path depending on operand types). This is behavior inferred from commonly documented platform practice, so verify how your platform promotes operands.

---

### Selecting the Right Conversion

```mermaid
flowchart TD
    A["Need to change a data type"] --> B{"Same bits, new meaning?"}
    B -->|"Yes"| C["Bit reinterpretation: COP, UNION, MEMCPY, slice access"]
    B -->|"No, keep numeric value"| D{"What is the source?"}
    D -->|"Integer"| E{"Destination size?"}
    E -->|"Same or larger"| F["Widening: MOV, CONVERT, INT_TO_DINT"]
    E -->|"Smaller"| G["Range check, then narrowing conversion"]
    D -->|"REAL"| H{"Destination?"}
    H -->|"Integer"| I["Choose rounding: TRUNC, ROUND, FLOOR, CEIL, then range check"]
    H -->|"STRING"| J["REAL_TO_STRING, RTOS, or VAL_STRG"]
    D -->|"BCD"| K["FRD, BCD_TO_INT, BIN"]
    D -->|"STRING"| L["Validate characters, then STRING_TO_INT or STOD"]
    D -->|"BOOL array or bits"| M["Pack or unpack with shifts and masks"]
```

---

### Worked Examples

#### Example 1: Safe Raw Analog Conversion to Engineering Units

**Goal:** A 16-bit analog card delivers a raw `WORD` of counts from 0 to 27648 for 0 to 100 percent (a common nominal range on some cards; confirm from the data sheet). Convert it to REAL percent, clamp the value, and report an out-of-range fault.

```iecst
Raw_Counts := UINT_TO_REAL(WORD_TO_UINT(Raw_Word));
Pct := (Raw_Counts / 27648.0) * 100.0;

IF Pct < 0.0 THEN
    Pct := 0.0;
    Range_Fault := TRUE;
ELSIF Pct > 100.0 THEN
    Pct := 100.0;
    Range_Fault := TRUE;
ELSE
    Range_Fault := FALSE;
END_IF;
```

**Output** (`Raw_Word = 13824`)

$$\frac{13824}{27648} \times 100 = 50.0$$

| Tag | Value |
| --- | --- |
| `Pct` | 50.0 |
| `Range_Fault` | FALSE |

#### Example 2: Thumbwheel (BCD) to Integer Setpoint

**Goal:** Read a 3-digit BCD thumbwheel on a 16-bit input word, validate it, and store the binary setpoint.

```iecst
Bad := ((Bcd_In AND 16#000F) > 9)
    OR (((Bcd_In AND 16#00F0) / 16) > 9)
    OR (((Bcd_In AND 16#0F00) / 256) > 9);

IF NOT Bad THEN
    Setpoint := ((Bcd_In AND 16#0F00) / 256) * 100
              + ((Bcd_In AND 16#00F0) / 16)  * 10
              +  (Bcd_In AND 16#000F);
END_IF;
```

**Output** (`Bcd_In = 16#0475`)

$$4 \times 100 + 7 \times 10 + 5 = 475$$

| Tag | Value |
| --- | --- |
| `Bad` | FALSE |
| `Setpoint` | 475 |

#### Example 3: Reading a 32-bit REAL from Two Modbus Registers

**Goal:** A device sends a REAL as two 16-bit holding registers in "CDAB" order (low word first). Reconstruct the REAL.

Registers received: `Reg[0] = 16#0000`, `Reg[1] = 16#3F80`.

Step 1: Assemble the DWORD with the high word taken from `Reg[1]`.

$$D = (\text{16\#3F80} \ll 16) \lor \text{16\#0000} = \text{16\#3F800000}$$

Step 2: Reinterpret the DWORD bits as a REAL (using a UNION, `COP`, or the platform's reinterpreting function). The result is $1.0$.

```iecst
Combined.d := SHL(IN := WORD_TO_DWORD(Reg[1]), N := 16) OR WORD_TO_DWORD(Reg[0]);
Value_Real := Combined.r;       // Combined is the UNION of REAL and DWORD
```

If the device actually used "ABCD" order, using this CDAB code gives a wrong number (not an error), so verify with a known test value during commissioning.

#### Example 4: Sending a REAL to an HMI as a Scaled Integer

**Goal:** Send a temperature (REAL, one decimal place) to a device that expects an INT in tenths of a degree.

```iecst
Scaled := Temp_Real * 10.0;
IF (Scaled >= -32768.0) AND (Scaled <= 32767.0) THEN
    Temp_x10 := REAL_TO_INT(Scaled);
    Send_OK  := TRUE;
ELSE
    Send_OK := FALSE;
END_IF;
```

**Output** (`Temp_Real = 98.64`)

| Step | Value |
| --- | --- |
| $98.64 \times 10$ | $986.4$ |
| `REAL_TO_INT` (round to nearest) | 986 |
| Value shown on HMI (divide by 10) | 98.6 |

---

### Common Mistakes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Values above 32767 read as negative | Unsigned analog value stored in a signed INT | Reinterpret as UINT, then widen to DINT or REAL |
| A positive number becomes negative after a move | Narrowing wrap (for example DINT to INT) | Range-check or use a wider destination |
| REAL value is off by 1 after conversion | Rounding versus truncation difference | Use an explicit `TRUNC`, `ROUND`, `FLOOR`, or `CEIL` |
| Large counter loses its last digits in a REAL | REAL exact only up to $2^{24}$ | Use DINT or LREAL for accumulators |
| Scaled analog value is always 0 | Integer division performed before the multiply | Convert to REAL first, or multiply before dividing |
| Correct-looking but wrong 32-bit value from a device | Word or byte order mismatch | Test the four layouts with a known value |
| `COP` from REAL to DINT gives a huge integer | Raw bit copy used instead of value conversion | Use `MOV` or `CONVERT` for value conversion |
| Math fault on a BCD input | Invalid nibble (above 9) | Validate nibbles before conversion |
| String conversion returns 0 or an error | Non-numeric characters, spaces, or locale decimal separator | Validate and clean the string before conversion |
| Compiler error on a mixed-type operation | Missing explicit conversion on a strictly typed platform | Insert an explicit conversion function |
| Result is NaN or infinity | Divide by zero or invalid REAL operation | Guard divisors; check for NaN or infinity before further use |
| Timer preset is 1000 times too small | Seconds used where milliseconds are expected | Multiply by 1000 |

---

### Verification and Testing Practices

1. **Test boundary values**: minimum, maximum, zero, and one step beyond each range limit.
2. **Test known bit patterns** (`16#3F800000` for REAL $1.0$, `16#12345678` for byte-order tests) to confirm whether a function converts values or reinterprets bits.
3. **Test rounding ties** ($2.5$, $-2.5$, $3.5$) to find out how your platform rounds.
4. **Monitor the status flags or `ENO`** after conversion instructions where the platform supplies them.
5. **Round-trip test**: convert A to B and back to A, and confirm that the original value returns when it should be lossless.
6. **Document the units, scale, and data type** of every tag at a communication boundary.

---

### Vendor Quick Reference

| Function | Rockwell Logix | Siemens TIA Portal | IEC 61131-3 / CODESYS |
| --- | --- | --- | --- |
| Integer to REAL | `MOV` / `CPT` | `CONVERT` / `INT_TO_REAL` | `INT_TO_REAL` / `TO_REAL` |
| REAL to integer (nearest) | `MOV` / `CPT` | `CONVERT` / `ROUND` | `REAL_TO_INT` / `ROUND` |
| REAL truncated | `TRN` | `TRUNC` | `TRUNC` |
| Floor / ceiling | Via `CPT` expression functions (version dependent) | `FLOOR` / `CEIL` | `FLOOR` / `CEIL` (library dependent) |
| BCD to binary | `FRD` | `BCD16_TO_INT` / `CONVERT` | `BCD_TO_INT` |
| Binary to BCD | `TOD` | `INT_TO_BCD16` / `CONVERT` | `INT_TO_BCD` |
| Number to string | `DTOS` / `RTOS` | `STRG_VAL` / `VAL_STRG` / `*_TO_STRING` | `*_TO_STRING` |
| String to number | `STOD` / `STOR` | `STRG_VAL` / `STRING_TO_*` | `STRING_TO_*` |
| Bit reinterpretation | `COP` | Slice access / PEEK / `MOVE` | `UNION` / `MEMCPY` |

---

### Review Checkpoints

**Checkpoint 2: Concept check.** Try to answer before reading the answers.

1. What is the signed 16-bit value of `16#C350`?
2. Convert DINT $100000$ to INT by keeping the low 16 bits. What results?
3. Why can a DINT totalizer not be stored safely in a REAL once it exceeds about 16.7 million?
4. Write the BCD word for decimal $907$.
5. What is the value of `INT_TO_REAL(9 / 2)` compared with `INT_TO_REAL(9) / INT_TO_REAL(2)`?
6. A device sends `16#4120` followed by `16#0000` as two registers for a 32-bit REAL in high-word-first order. What REAL value results? (Use $\text{16\#41200000}$.)

**Answers**

1. $\text{16\#C350} = 50000$ unsigned, so as signed: $50000 - 65536 = -15536$.
2. $100000 = \text{16\#000186A0}$; the low word is $\text{16\#86A0} = 34464$ unsigned, which is $34464 - 65536 = -31072$ as a signed INT (under truncation behavior).
3. A REAL has a 24-bit significand, so integers above $2^{24} = 16777216$ cannot all be represented exactly, and increments of 1 can be lost.
4. Digits 9, 0, 7 give `16#0907`.
5. `INT_TO_REAL(9 / 2)` gives $4.0$ (integer division gives 4), whereas `INT_TO_REAL(9) / INT_TO_REAL(2)` gives $4.5$.
6. $\text{16\#41200000}$: sign $0$, exponent $\text{16\#82} = 130$, mantissa $\text{16\#200000}$, which is $0.25$ as a fraction ($2^{21} / 2^{23} = 0.25$). So $x = 1.25 \times 2^{130 - 127} = 1.25 \times 8 = 10.0$.

---

**Conclusion**

Data type conversion either preserves a numeric value in a new representation or reinterprets the same bits under a new type, and mixing these two up is the source of many PLC data errors. Reliable conversions depend on a few habits: know the range and signedness of both types, range-check before narrowing, choose rounding behavior explicitly, convert to REAL before dividing, validate BCD and string inputs, and confirm byte and word order with a known test value when exchanging data between vendors.

**Next Steps**

- Scaling and normalization instructions for analog signals
- Math instructions: integer versus floating-point arithmetic and overflow
- Compare, limit, and range-validation instructions
- Endianness, byte swapping, and register mapping in Modbus and EtherNet/IP communication
- String manipulation instructions (concatenate, find, extract, insert)
- Time, date, and real-time clock handling
- User-defined data types (UDTs) and unions for structured data exchange
- Bit shift and rotate instructions for packing and unpacking data
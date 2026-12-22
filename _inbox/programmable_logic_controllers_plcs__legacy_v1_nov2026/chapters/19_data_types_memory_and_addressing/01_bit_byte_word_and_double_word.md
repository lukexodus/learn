## Bit, Byte, Word, and Double Word

### Overview

PLC memory is organized as a hierarchy of fixed-width units. The smallest unit is the **bit**, and larger units are formed by grouping bits: the **byte** (8 bits), the **word** (commonly 16 bits), and the **double word** (commonly 32 bits). Every digital signal, numeric value, status flag, and communication frame in a PLC is ultimately stored in one of these units.

Understanding these units is essential for addressing I/O points, building and decoding status words, packing flags, scaling analog values, exchanging data between controllers from different vendors, and avoiding overflow and alignment errors.

**Key Points**

- A **bit** holds one binary value (0 or 1) and represents a discrete state such as ON/OFF, true/false, or open/closed.
- A **byte** is 8 bits. A **word** is typically 16 bits (2 bytes). A **double word** is typically 32 bits (4 bytes). A **long word** is typically 64 bits (8 bytes).
- Word size is **not universal across all computing contexts**, but in PLC programming (IEC 61131-3 and the major vendors) WORD = 16 bits and DWORD = 32 bits is the dominant convention. Always confirm with the target platform's documentation.
- Naming, address syntax, and byte order (endianness) differ by vendor and model.

---

### The Memory Hierarchy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" font-family="Arial, sans-serif" font-size="13">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">Bit, Byte, Word, DWord Hierarchy (svg_diagram)</text>
<text x="20" y="62" font-weight="bold">Bit (1)</text>
<rect x="120" y="45" width="40" height="26" fill="#e8f1fb" stroke="#2b5d9b" />
<text x="140" y="63" text-anchor="middle">b</text>
<text x="20" y="112" font-weight="bold">Byte (8)</text>
<g stroke="#2f7d32" fill="#eaf6ea">
<rect x="120" y="95" width="40" height="26" /><rect x="160" y="95" width="40" height="26" />
<rect x="200" y="95" width="40" height="26" /><rect x="240" y="95" width="40" height="26" />
<rect x="280" y="95" width="40" height="26" /><rect x="320" y="95" width="40" height="26" />
<rect x="360" y="95" width="40" height="26" /><rect x="400" y="95" width="40" height="26" />
</g>
<text x="140" y="113" text-anchor="middle">7</text><text x="180" y="113" text-anchor="middle">6</text>
<text x="220" y="113" text-anchor="middle">5</text><text x="260" y="113" text-anchor="middle">4</text>
<text x="300" y="113" text-anchor="middle">3</text><text x="340" y="113" text-anchor="middle">2</text>
<text x="380" y="113" text-anchor="middle">1</text><text x="420" y="113" text-anchor="middle">0</text>
<text x="20" y="182" font-weight="bold">Word (16)</text>
<rect x="120" y="165" width="320" height="26" fill="#fff4e0" stroke="#b36b00" />
<text x="280" y="183" text-anchor="middle">High Byte (bits 15..8)</text>
<rect x="440" y="165" width="320" height="26" fill="#ffe9c2" stroke="#b36b00" />
<text x="600" y="183" text-anchor="middle">Low Byte (bits 7..0)</text>
<text x="20" y="262" font-weight="bold">DWord (32)</text>
<rect x="120" y="245" width="160" height="26" fill="#f6e8f6" stroke="#8a2f8a" />
<text x="200" y="263" text-anchor="middle">Byte 3 (31..24)</text>
<rect x="280" y="245" width="160" height="26" fill="#ecd3ec" stroke="#8a2f8a" />
<text x="360" y="263" text-anchor="middle">Byte 2 (23..16)</text>
<rect x="440" y="245" width="160" height="26" fill="#f6e8f6" stroke="#8a2f8a" />
<text x="520" y="263" text-anchor="middle">Byte 1 (15..8)</text>
<rect x="600" y="245" width="160" height="26" fill="#ecd3ec" stroke="#8a2f8a" />
<text x="680" y="263" text-anchor="middle">Byte 0 (7..0)</text>
<text x="390" y="310" text-anchor="middle" font-size="12">Bit 0 is the least significant bit (LSB); the highest numbered bit is the most significant bit (MSB).</text>
</svg>

---

### Bit

A **bit** (binary digit) is the fundamental unit of digital information. It holds one of two values: 0 or 1. In PLC logic, bits represent Boolean (`BOOL`) signals.

**Common uses**

- Discrete inputs (pushbuttons, limit switches, proximity sensors)
- Discrete outputs (contactors, solenoids, indicator lamps)
- Internal flags, latches, and sequence step markers
- Individual bits within status and control words (for example, "running," "fault," "ready")

**Representation in IEC 61131-3**

- Data type: `BOOL`
- Literals: `FALSE`/`TRUE`, `BOOL#0`/`BOOL#1`, or `0`/`1`
- Although a `BOOL` logically needs only one bit, many runtimes store a standalone `BOOL` variable in a full byte for addressing efficiency. [Inference] Packed storage of `BOOL` arrays varies by platform and compiler.

**Bit numbering.** Bits are numbered from 0 (least significant) upward. The value contributed by bit $n$ in an unsigned integer is:

$$2^{n}$$



---

### Byte

A **byte** is a group of 8 bits. It is the smallest individually addressable unit of memory on most PLC platforms.

**Value ranges**

| Interpretation | Range |
| --- | --- |
| Unsigned (`BYTE`, `USINT`) | 0 to 255 |
| Signed (`SINT`) | -128 to 127 |
| Hexadecimal | `16#00` to `16#FF` |

The number of distinct values for an $N$-bit unit is:

$$V = 2^{N}$$

so a byte holds $2^{8} = 256$ values.

**Common uses**

- A group of 8 related digital I/O points (one input or output card byte)
- Packed flag registers (8 flags in one variable)
- Single ASCII characters (`CHAR`) in text and communication buffers
- Small counters and enumerations

**IEC 61131-3 types**

- `BYTE`: a bit string of 8 bits (no sign interpretation, used for bit manipulation)
- `USINT`: unsigned short integer, 0 to 255
- `SINT`: signed short integer, -128 to 127

---

### Word

A **word** is a group of 16 bits (2 bytes) in PLC programming. It is the traditional native size for many PLC integers and I/O registers.

**Value ranges**

| Interpretation | Range |
| --- | --- |
| Unsigned (`WORD`, `UINT`) | 0 to 65,535 |
| Signed (`INT`) | -32,768 to 32,767 |
| Hexadecimal | `16#0000` to `16#FFFF` |

**Common uses**

- Analog input and output raw values (for example, 0 to 27648 on some Siemens analog channels; ranges vary by vendor and module)
- Status and control words for drives and devices
- Counter and timer values on legacy platforms
- Register values in Modbus (a holding register is 16 bits)
- General-purpose integer variables

**IEC 61131-3 types**

- `WORD`: a bit string of 16 bits
- `UINT`: unsigned 16-bit integer
- `INT`: signed 16-bit integer

**Distinction between bit-string and numeric types.** `WORD` is intended for bit-level operations (masking, shifting), while `INT` and `UINT` are intended for arithmetic. They occupy the same memory but are treated differently by the compiler (type checking, overflow semantics).

---

### Double Word

A **double word** (DWORD) is a group of 32 bits (4 bytes, or 2 words).

**Value ranges**

| Interpretation | Range |
| --- | --- |
| Unsigned (`DWORD`, `UDINT`) | 0 to 4,294,967,295 |
| Signed (`DINT`) | -2,147,483,648 to 2,147,483,647 |
| Hexadecimal | `16#00000000` to `16#FFFFFFFF` |
| Floating point (`REAL`, IEEE 754 single precision) | Approximately $\pm 1.18\times10^{-38}$ to $\pm 3.4\times10^{38}$ (normalized) |

**Common uses**

- Large integer counts (for example, encoder position, totalizers, elapsed milliseconds)
- Single-precision floating-point values (`REAL` is stored in 32 bits)
- 32-bit timestamps and time durations (`TIME` is often 32-bit on many platforms, but this varies)
- Bit masks covering up to 32 flags
- Two-register values in Modbus (a 32-bit value spans two consecutive 16-bit registers)

**IEC 61131-3 types**

- `DWORD`: a bit string of 32 bits
- `UDINT`: unsigned 32-bit integer
- `DINT`: signed 32-bit integer
- `REAL`: 32-bit IEEE 754 floating point

**Long word.** Many modern platforms add a 64-bit unit (`LWORD`, `ULINT`, `LINT`, `LREAL`). Support depends on the controller family and firmware.

---

### Summary Table of Units

| Unit | Bits | Bytes | Unsigned range | Signed range | Typical IEC type |
| --- | --- | --- | --- | --- | --- |
| Bit | 1 | n/a | 0 to 1 | n/a | `BOOL` |
| Byte | 8 | 1 | 0 to 255 | -128 to 127 | `BYTE`, `USINT`, `SINT` |
| Word | 16 | 2 | 0 to 65,535 | -32,768 to 32,767 | `WORD`, `UINT`, `INT` |
| Double word | 32 | 4 | 0 to 4,294,967,295 | -2,147,483,648 to 2,147,483,647 | `DWORD`, `UDINT`, `DINT`, `REAL` |
| Long word | 64 | 8 | 0 to $2^{64}-1$ | $-2^{63}$ to $2^{63}-1$ | `LWORD`, `ULINT`, `LINT`, `LREAL` |

The unsigned maximum for an $N$-bit unit is:

$$V_{max,unsigned} = 2^{N} - 1$$

and the signed (two's complement) range is:

$$-2^{N-1} \le V \le 2^{N-1} - 1$$



---

### Number Systems and Representation

PLC programmers routinely move among binary, hexadecimal, and decimal representations of the same bit pattern.

**Example**

The 16-bit word `2#0001_0010_1010_1111`:

| Representation | Value |
| --- | --- |
| Binary | `2#0001_0010_1010_1111` |
| Hexadecimal | `16#12AF` |
| Unsigned decimal | 4783 |

Verification of the decimal value, summing the weights of the set bits (bits 12, 9, 7, 5, 3, 2, 1, 0):

$$2^{12} + 2^{9} + 2^{7} + 2^{5} + 2^{3} + 2^{2} + 2^{1} + 2^{0} = 4096 + 512 + 128 + 32 + 8 + 4 + 2 + 1 = 4783$$

**Hexadecimal grouping.** One hexadecimal digit represents exactly 4 bits (a **nibble**), so a byte is two hex digits, a word is four, and a double word is eight. This is why hex is the preferred notation for bit patterns.

**Literal syntax in IEC 61131-3**

| Base | Prefix | Example |
| --- | --- | --- |
| Binary | `2#` | `2#1010_0101` |
| Octal | `8#` | `8#245` |
| Decimal | none | `165` |
| Hexadecimal | `16#` | `16#A5` |

**Two's complement.** Signed integers are stored in two's complement on virtually all PLC platforms. The most significant bit is the sign bit. For a 16-bit `INT`, `16#FFFF` represents -1 and `16#8000` represents -32,768.

**Example**

The same word, `16#FFFF`, read three ways:

| Interpretation | Value |
| --- | --- |
| `WORD` (bit string) | `16#FFFF` |
| `UINT` | 65,535 |
| `INT` | -1 |

---

### Relationships Between Units

Smaller units are sub-parts of larger ones. The same memory can be viewed at several granularities.

| Relationship | Statement |
| --- | --- |
| Bytes in a word | 2 |
| Bytes in a double word | 4 |
| Words in a double word | 2 |
| Bits in a word | 16 |
| Bits in a double word | 32 |

**Example: decomposing a double word**

Take `DWORD` value `16#1234_ABCD`.

| Part | Value |
| --- | --- |
| High word (bits 31..16) | `16#1234` |
| Low word (bits 15..0) | `16#ABCD` |
| Byte 3 (bits 31..24) | `16#12` |
| Byte 2 (bits 23..16) | `16#34` |
| Byte 1 (bits 15..8) | `16#AB` |
| Byte 0 (bits 7..0) | `16#CD` |

**Extraction formulas.** Given a 32-bit value $D$:

$$W_{high} = \left\lfloor \frac{D}{2^{16}} \right\rfloor, \qquad W_{low} = D \bmod 2^{16}$$



$$B_k = \left\lfloor \frac{D}{2^{8k}} \right\rfloor \bmod 2^{8}, \quad k = 0,1,2,3$$



---

### Addressing Conventions (Vendor Examples)

Address syntax differs widely. The following illustrates how the same concepts appear on common platforms. Details vary by model and firmware.

#### IEC 61131-3 direct representation

Format: `%` + location prefix + size prefix + address

| Location prefix | Meaning |
| --- | --- |
| `I` | Input |
| `Q` | Output |
| `M` | Memory (marker) |

| Size prefix | Size |
| --- | --- |
| `X` (or none) | 1 bit |
| `B` | 1 byte (8 bits) |
| `W` | 1 word (16 bits) |
| `D` | 1 double word (32 bits) |
| `L` | 1 long word (64 bits) |

**Example**

| Address | Meaning |
| --- | --- |
| `%IX0.3` | Input, byte 0, bit 3 |
| `%QB4` | Output byte 4 |
| `%MW10` | Memory word 10 (addresses depend on runtime, may start at byte offset 10 or word index 10) |
| `%MD20` | Memory double word 20 |

[Inference] In many runtimes, `%MW10` refers to word index 10 (occupying bytes 20 and 21), whereas on Siemens it refers to byte offset 10. Always verify how the target platform interprets the numeric part.

#### Siemens S7 (absolute addressing)

| Address | Meaning |
| --- | --- |
| `I0.0` | Input byte 0, bit 0 |
| `QB1` | Output byte 1 |
| `MW10` | Memory word starting at byte 10 (occupies MB10 and MB11) |
| `MD20` | Memory double word starting at byte 20 (occupies MB20 to MB23) |
| `DB1.DBX0.2` | Data block 1, byte 0, bit 2 |
| `DB1.DBW4` | Data block 1, word at byte offset 4 |
| `DB1.DBD8` | Data block 1, double word at byte offset 8 |

On S7, overlapping addresses share memory. `MW10` covers `MB10` (high byte) and `MB11` (low byte). `MD10` covers `MW10` and `MW12`. Writing to one alters the others.

#### Rockwell Logix (tag-based)

Logix controllers use symbolic tags with data types rather than raw addresses.

| Type | Size |
| --- | --- |
| `BOOL` | 1 bit (stored in a 32-bit container when standalone) |
| `SINT` | 8 bits |
| `INT` | 16 bits |
| `DINT` | 32 bits (native word size of the controller) |
| `LINT` | 64 bits |
| `REAL` | 32 bits |

Individual bits of integer tags are addressed as `MyDint.5` (bit 5 of `MyDint`). [Inference] The native 32-bit `DINT` is generally the most efficient integer type on Logix; smaller types may carry conversion overhead.

#### Rockwell legacy (PLC-5, SLC 500, MicroLogix)

| Address | Meaning |
| --- | --- |
| `I:1/4` | Input file, slot 1, bit 4 |
| `O:2/0` | Output file, slot 2, bit 0 |
| `B3:0/5` | Binary file 3, word 0, bit 5 |
| `N7:10` | Integer file 7, word 10 (16-bit signed) |
| `L14:2` | Long integer file 14, element 2 (32-bit) |

#### Mitsubishi MELSEC

| Device | Meaning |
| --- | --- |
| `X`, `Y`, `M` | Bit devices (input, output, internal relay) |
| `D` | Data register (16-bit word) |
| `K4M0` | Four groups of 4 bits starting at M0, treated as a 16-bit value |
| `D0` + `D1` | Two consecutive registers used as a 32-bit value (instructions prefixed with `D`, such as `DMOV`, operate on 32 bits) |

---

### Endianness and Word Order

**Byte order** (endianness) describes how multi-byte values are arranged in memory or on a network.

| Order | Meaning | Value `16#1234_5678` stored as bytes |
| --- | --- | --- |
| Big-endian | Most significant byte at the lowest address | `12 34 56 78` |
| Little-endian | Least significant byte at the lowest address | `78 56 34 12` |

- Siemens S7 controllers use big-endian ordering for multi-byte values in memory.
- Many CODESYS targets and Rockwell Logix controllers use little-endian ordering. [Inference] CODESYS runtime endianness follows the target CPU architecture.
- Modbus transmits each 16-bit register in big-endian order, but the order of the two registers within a 32-bit value is **not specified by the protocol**. Devices differ: some place the high word first, others the low word first.

**Example: Modbus 32-bit value across two registers**

A device reports the `DWORD` `16#1234_5678` in registers 100 and 101.

| Convention | Register 100 | Register 101 |
| --- | --- | --- |
| High word first ("big-endian word order") | `16#1234` | `16#5678` |
| Low word first ("little-endian word order") | `16#5678` | `16#1234` |

If a value looks wrong after reading it from a device, a swapped word order is a common cause. A 32-bit `REAL` shows the same problem and can produce wildly incorrect floating-point numbers.

```iecst
(* Combine two 16-bit registers into a DWORD, high word first *)
Value32 := SHL(WORD_TO_DWORD(RegHigh), 16) OR WORD_TO_DWORD(RegLow);

(* Swap order if the device sends low word first *)
Value32 := SHL(WORD_TO_DWORD(RegLow), 16) OR WORD_TO_DWORD(RegHigh);
```

---

### Bit Manipulation

PLCs frequently pack many flags into a word or double word. The core operations are **masking**, **setting**, **clearing**, **toggling**, and **testing** bits using Boolean bitwise operators (`AND`, `OR`, `XOR`, `NOT`) and shifts (`SHL`, `SHR`, `ROL`, `ROR`).

| Operation | Expression (bit $n$ of `Value`) |
| --- | --- |
| Test bit | `(Value AND SHL(1, n)) <> 0` |
| Set bit | `Value := Value OR SHL(1, n)` |
| Clear bit | `Value := Value AND NOT SHL(1, n)` |
| Toggle bit | `Value := Value XOR SHL(1, n)` |
| Extract field | `(SHR(Value, start)) AND mask` |

The mask for a field of width $w$ bits is:

$$M = 2^{w} - 1$$

**Example: status word**

A drive status word (`WORD`) uses these bits (illustrative, not a specific device):

| Bit | Meaning |
| --- | --- |
| 0 | Ready |
| 1 | Running |
| 2 | Fault |
| 3 | At speed |
| 4 to 7 | Mode (4-bit field) |

```iecst
(* Test the Fault bit *)
IsFault := (StatusWord AND 16#0004) <> 0;

(* Extract the 4-bit Mode field from bits 4..7 *)
Mode := SHR(StatusWord, 4) AND 16#000F;

(* Set the Running command bit (bit 1) in a control word *)
ControlWord := ControlWord OR 16#0002;

(* Clear the Running command bit *)
ControlWord := ControlWord AND NOT 16#0002;
```

**Output**

For `StatusWord = 16#0053` (`2#0101_0011`):

| Test | Result |
| --- | --- |
| Bit 0 (Ready) | TRUE |
| Bit 1 (Running) | TRUE |
| Bit 2 (Fault) | FALSE |
| Bit 3 (At speed) | FALSE |
| Mode (bits 7..4) | 5 |

**Packing and unpacking an array of flags**

```iecst
(* Pack 8 BOOLs into a BYTE *)
Packed := 0;
FOR i := 0 TO 7 DO
    IF Flags[i] THEN
        Packed := Packed OR SHL(BYTE#1, i);
    END_IF
END_FOR

(* Unpack a BYTE into 8 BOOLs *)
FOR i := 0 TO 7 DO
    Flags[i] := (Packed AND SHL(BYTE#1, i)) <> 0;
END_FOR
```

Some IEC runtimes provide direct bit access to a variable using partial-access syntax such as `MyWord.5`. This is an IEC 61131-3 feature that not all platforms implement identically.

---

### Overflow, Underflow, and Type Conversion

Each unit has a fixed range. Operations that exceed it can **wrap around**, **saturate**, or **fault**, depending on the platform and instruction.

**Example: 16-bit wraparound**

`INT` value 32,767 plus 1:

| Behavior | Result |
| --- | --- |
| Wraparound (two's complement) | -32,768 |
| Saturation | 32,767 |
| Math overflow fault/flag | Platform sets an overflow status bit or generates an error |

[Inference] Whether a controller wraps, saturates, or faults is instruction- and platform-specific. Check the arithmetic status flags documentation for the target.

**Intermediate result size.** Multiplication of two 16-bit values can need up to 32 bits:

$$\text{bits}_{result,max} = \text{bits}_{a} + \text{bits}_{b}$$

**Example: scaling an analog value**

Scale a raw analog value $R$ (0 to 27,648) to engineering units 0 to 1,000:

$$E = \frac{R \times 1000}{27648}$$

If the product `R * 1000` is computed in 16-bit `INT`, it overflows for any $R > 32$. It must be computed in a `DINT` (or `REAL`):

```iecst
(* Wrong: INT overflow in the intermediate product *)
Eng_Bad := (Raw * 1000) / 27648;

(* Correct: promote to DINT before multiplying *)
Eng := DINT_TO_INT( (INT_TO_DINT(Raw) * 1000) / 27648 );
```

**Output**

| Raw | Correct result `Eng` |
| --- | --- |
| 0 | 0 |
| 13,824 | 500 |
| 27,648 | 1000 |

**Type conversion rules**

| Conversion | Risk |
| --- | --- |
| Narrow to wide (for example, `INT` to `DINT`) | Safe for signed values when sign extension is applied |
| Wide to narrow (for example, `DINT` to `INT`) | Truncation or overflow if the value is outside the target range |
| Signed to unsigned | Negative values become large positive values |
| Integer to `REAL` | Integers above $2^{24}$ (16,777,216) lose exact representation in a 32-bit `REAL` because it has a 24-bit significand |
| Bit string to numeric (for example, `WORD` to `INT`) | Same bits, different interpretation |

---

### Alignment and Memory Layout

On some platforms, multi-byte values must begin at specific addresses.

- **Siemens S7-300/400 classic memory:** word and double-word accesses in data blocks are expected at even byte offsets for optimal and sometimes required alignment. Standard (non-optimized) data blocks pad automatically in structures.
- **Siemens S7-1200/1500 optimized blocks:** the compiler arranges variables internally, and absolute addressing is not available for optimized blocks.
- **CODESYS and similar runtimes on ARM or x86:** structures may be padded by the compiler. Packed structures (a pragma or attribute) remove padding but may reduce access speed or cause faults on strict-alignment CPUs. [Inference] Behavior depends on the target CPU.

**Example: structure padding**

```iecst
TYPE ST_Sample :
STRUCT
    Flag  : BOOL;     // 1 byte (if stored as byte)
    Count : DINT;     // 4 bytes, may be aligned to a 4-byte boundary
    Level : INT;      // 2 bytes
END_STRUCT
END_TYPE
```

Without packing, a compiler may insert 3 padding bytes after `Flag` so `Count` starts on a 4-byte boundary, and possibly 2 more bytes at the end to round the structure size to a multiple of 4. The total size can be 12 bytes rather than 7. When mapping a structure onto a communication buffer or another controller's layout, the padding must match on both sides.

---

### Data Exchange Between Systems

When data crosses boundaries, such as PLC to HMI, PLC to PLC, or PLC to drive, the sender and receiver must agree on:

1. **Unit size** (16-bit or 32-bit)
2. **Signedness** (signed or unsigned)
3. **Byte order** (big or little endian)
4. **Word order** (for 32-bit values spanning two 16-bit registers)
5. **Scaling** (for example, a value transmitted as integer tenths)
6. **Structure layout and padding**

**Example: temperature as scaled integer**

A device reports 23.7 degrees C as the `INT` value 237 (scale factor 10). The receiving program converts it:

```iecst
Temperature_C := INT_TO_REAL(RawTemp) / 10.0;
```

| Raw `INT` | Temperature |
| --- | --- |
| 237 | 23.7 |
| -50 | -5.0 |
| 1000 | 100.0 |

Using scaled integers avoids floating-point transfer problems, but the scale factor must be documented on both sides.

---

### Worked Example: Packing Data into Words

**Problem.** A machine sends its state to a SCADA system in a single 16-bit word. Bits 0 to 3 carry the machine mode (0 to 15), bit 4 is "Auto," bit 5 is "Alarm active," bit 6 is "Door closed," and bits 8 to 15 carry a recipe number (0 to 255). Construct the word and decode it.

**Solution.**

```iecst
(* Encode *)
StateWord := UINT_TO_WORD( 0 );
StateWord := StateWord OR (Mode AND 16#000F);                       // bits 0..3
IF AutoMode    THEN StateWord := StateWord OR 16#0010; END_IF       // bit 4
IF AlarmActive THEN StateWord := StateWord OR 16#0020; END_IF       // bit 5
IF DoorClosed  THEN StateWord := StateWord OR 16#0040; END_IF       // bit 6
StateWord := StateWord OR SHL(Recipe AND 16#00FF, 8);                // bits 8..15

(* Decode *)
Mode_Out    := StateWord AND 16#000F;
Auto_Out    := (StateWord AND 16#0010) <> 0;
Alarm_Out   := (StateWord AND 16#0020) <> 0;
Door_Out    := (StateWord AND 16#0040) <> 0;
Recipe_Out  := SHR(StateWord, 8) AND 16#00FF;
```

**Output**

For Mode = 3, Auto = TRUE, Alarm = FALSE, Door closed = TRUE, Recipe = 42 (`16#2A`):

| Field | Bits | Value | Contribution |
| --- | --- | --- | --- |
| Mode | 3..0 | 3 | `16#0003` |
| Auto | 4 | 1 | `16#0010` |
| Alarm | 5 | 0 | `16#0000` |
| Door closed | 6 | 1 | `16#0040` |
| Recipe | 15..8 | 42 | `16#2A00` |
| **Word** |  |  | `16#2A53` |

The binary form is `2#0010_1010_0101_0011`.

---

### Conceptual Flow: Choosing the Right Unit

```mermaid
flowchart TD
    A[What are you storing?] --> B{Single ON/OFF state?}
    B -- Yes --> C[Use BOOL: 1 bit]
    B -- No --> D{Group of up to 8 flags or 0..255 value?}
    D -- Yes --> E[Use BYTE / USINT]
    D -- No --> F{Value within 16-bit range?}
    F -- Yes --> G[Use WORD / INT / UINT]
    F -- No --> H{Fractional value or large range?}
    H -- Fractional --> I[Use REAL 32-bit or LREAL 64-bit]
    H -- Large integer --> J{Fits 32 bits?}
    J -- Yes --> K[Use DWORD / DINT / UDINT]
    J -- No --> L[Use LWORD / LINT / ULINT]
```

---

### Common Pitfalls

- Assuming a word is always 16 bits across vendors without checking (the controller's native word may differ, and some legacy systems use other widths).
- Confusing `WORD` (bit string) with `INT` and `UINT` (numeric), which yields misinterpreted signs and failed type checks.
- Ignoring **overlapping addresses**, for example writing `MW10` and then wondering why `MB10` and `MB11` changed.
- Treating the numeric part of an address as a byte offset on one platform and as an element index on another.
- Performing intermediate arithmetic in a type too small to hold the product, causing overflow.
- Forgetting two's complement behavior, so `16#FFFF` is read as 65,535 instead of -1.
- Reading 32-bit values from Modbus devices without checking word order.
- Overlooking endianness when transferring raw bytes between controllers of different architectures.
- Mapping structures onto communication buffers without accounting for compiler padding.
- Storing large integers in `REAL` and losing precision above $2^{24}$.
- Using narrow types such as `SINT` or `INT` for counters that can exceed their range during long operation.

---

### Best Practices Checklist

- Choose the smallest type that safely covers the full range of the value, but prefer the controller's native word size for heavily used variables where performance matters.
- Use `BOOL` for single states and `WORD`/`DWORD` bit strings for flag registers, and use `INT`/`DINT` for arithmetic.
- Use symbolic names and structures instead of raw absolute addresses wherever the platform allows.
- Document address maps, bit assignments, scaling factors, byte order, and word order for every external interface.
- Promote operands to a wider type before multiplication or scaling.
- Add range checks before narrowing conversions.
- Centralize endianness and word-swap handling in one conversion function block.
- Test bit-manipulation code with boundary values: all zeros, all ones, only the MSB set, only the LSB set.
- Verify the platform's addressing syntax, alignment rules, and overflow behavior in the manufacturer's documentation.

---

**Conclusion**

Bits, bytes, words, and double words form the foundation of PLC memory and data representation. A bit stores a single Boolean state, a byte groups 8 bits, a word groups 16 bits, and a double word groups 32 bits, with long words extending to 64 bits on many modern platforms. Correct use of these units requires attention to signedness, two's complement representation, numeric ranges, addressing syntax, memory overlap, alignment, endianness, and word order. Mastering these concepts enables reliable I/O handling, compact status encoding, safe arithmetic, and dependable data exchange between controllers, drives, HMIs, and SCADA systems. Details such as address interpretation and overflow behavior vary by vendor and firmware, so each project should be verified against the target platform's documentation.

**Related Topics**

- IEC 61131-3 elementary data types (`BOOL`, `INT`, `DINT`, `REAL`, `TIME`, `STRING`)
- Direct representation and symbolic addressing
- Two's complement arithmetic and signed number representation
- IEEE 754 floating-point format and precision limits
- Bit shift and rotate instructions
- Bitwise logic (`AND`, `OR`, `XOR`, `NOT`) and masking techniques
- Arrays, structures (`STRUCT`), and user-defined data types
- Memory areas: inputs, outputs, markers, data blocks, and tag databases
- Endianness and register mapping in Modbus and industrial Ethernet protocols
- Analog value scaling and normalization
- BCD and ASCII encoding in PLC data
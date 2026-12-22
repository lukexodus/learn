## Bit Packing and Unpacking

### Overview

**Bit packing** combines several small pieces of information, such as individual BOOL flags or narrow numeric fields, into one larger data word (SINT, INT, DINT, WORD, or DWORD). **Bit unpacking** is the reverse: it extracts the flags or fields from the packed word so ladder, function block, or structured text logic can use them as independent values.

Both operations rest on four primitives:

- **Mask**: a constant with 1s in the bit positions of interest.
- **Shift**: moving bits toward the least-significant bit (LSB) or the most-significant bit (MSB).
- **Bitwise AND / OR / NOT**: clear, merge, and invert bit patterns.
- **Bit addressing**: direct access to bit $n$ of a word, such as `Tag.5`, where the platform supports it.

A **bit field** is a contiguous group of bits inside a word that represents one value. For example, bits 4–7 can hold a 4-bit step number.

**Key Points**

- Bit 0 is the LSB and has weight $2^0$. A 16-bit word has bits 0–15.
- Packing is typically a mask-shift-OR operation. Unpacking is typically a shift-AND operation.
- Packing reduces tag count, communication payload size, and the number of HMI/SCADA registers. It does not reduce logic complexity unless the bit map is well documented.
- Platforms differ in BOOL storage layout, byte order, and available instructions. Verify each against the controller manual.
- The packed layout is a contract between the PLC and every consumer (HMI, SCADA, drive, robot, historian). Document it and version it.

### Typical Applications

| Application | What is packed | Why |
| --- | --- | --- |
| HMI/SCADA status word | 16 or 32 machine status BOOLs | One register read instead of many tags |
| Alarm word | Alarm active flags | Compact alarm transfer and fast any-alarm test (`word <> 0`) |
| Command word from HMI or host | Start, stop, reset, mode request bits | One write, one consumed word |
| Modbus/fieldbus mapping | Coils, status bits, small enumerations | Register-based protocols move 16-bit words |
| Drive control/status words | Enable, fault reset, ready, fault bits | Drive profiles define bit-mapped control words |
| Recipe or product code | Several small codes in one DINT | Fewer registers per recipe line |
| Part tracking | Part state, lot code, reject reason in one value | One FIFO slot carries several attributes |
| Non-volatile storage | Option flags | Smaller retentive footprint |

### Bit Numbering and Weights

| Bit | 15 | 14 | 13 | 12 | 11 | 10 | 9 | 8 | 7 | 6 | 5 | 4 | 3 | 2 | 1 | 0 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Weight | 32768 | 16384 | 8192 | 4096 | 2048 | 1024 | 512 | 256 | 128 | 64 | 32 | 16 | 8 | 4 | 2 | 1 |

> **Sign bit caution:** In a signed 16-bit INT, bit 15 is the sign bit. Packing a value into bits 8–15 can produce a negative number when bit 15 is set, and arithmetic packing (multiplication) can overflow. Prefer unsigned types (WORD, UINT) or a 32-bit type (DINT, DWORD) when fields reach the top bit.

### Mathematical Foundation

Packing $n$ Boolean flags $b_i \in \{0, 1\}$ into one word:

$$W = \sum_{i=0}^{n-1} b_i \cdot 2^{i}$$

Testing flag $i$ (unpacking):

$$b_i = \left\lfloor \frac{W}{2^{i}} \right\rfloor \bmod 2 = (W \gg i) \wedge 1$$

For a field of width $w$ bits starting at bit $s$, the mask is:

$$M = (2^{w} - 1) \cdot 2^{s}$$

Inserting value $V$ into field $(s, w)$ of word $W$:

$$W' = (W \wedge \overline{M}) \vee \left( (V \ll s) \wedge M \right)$$

Extracting the field:

$$V = (W \wedge M) \gg s$$

When no shift instruction is available, shifting is multiplication or integer division by a power of 2:

$$V \ll s = V \cdot 2^{s} \qquad V \gg s = \left\lfloor \frac{V}{2^{s}} \right\rfloor$$

Bits needed for a value range $0 \ldots V_{max}$:

$$w = \lceil \log_2 (V_{max} + 1) \rceil$$

Number of words needed for $N$ flags in words of $B$ bits:

$$N_{words} = \left\lceil \frac{N}{B} \right\rceil$$

**Example:** A recipe number from 0 to 99 needs $w = \lceil \log_2 100 \rceil = 7$ bits. A step number from 0 to 15 needs $w = 4$ bits.

### Core Operations

| Operation | Formula | Ladder or ST idiom |
| --- | --- | --- |
| Set bit $i$ | $W \vee 2^{i}$ | `OTL(Word.i)`, or `Word := Word OR mask` |
| Clear bit $i$ | $W \wedge \overline{2^{i}}$ | `OTU(Word.i)`, or `Word := Word AND NOT mask` |
| Test bit $i$ | $(W \gg i) \wedge 1$ | `XIC(Word.i)`, or `(Word AND mask) <> 0` |
| Toggle bit $i$ | $W \oplus 2^{i}$ | `Word := Word XOR mask` |
| Insert field | $(W \wedge \overline{M}) \vee ((V \ll s) \wedge M)$ | Bit field distribute (`BTD`), masked move (`MVM`), or ST expression |
| Extract field | $(W \wedge M) \gg s$ | Bit field distribute (`BTD`), or ST shift and AND |

### Bit Map Illustration

The diagram shows one 16-bit word that carries three fields: Mode (4 bits), Step (4 bits), and Recipe (8 bits). With Mode = 5, Step = 9, and Recipe = 37, the packed value is 16#2595 (9621 decimal).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 230" width="720" height="230" role="img">
<title>Packed Word Bit Map (svg_diagram)</title>
<rect x="0" y="0" width="720" height="230" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-family="Arial" font-size="16" font-weight="bold" fill="#111111">Packed Word Bit Map (svg_diagram)</text>
<rect x="40" y="44" width="320" height="30" fill="#cde7ff" stroke="#333333" />
<text x="200" y="64" text-anchor="middle" font-family="Arial" font-size="13" fill="#111111">Recipe (bits 15-8) = 37</text>
<rect x="360" y="44" width="160" height="30" fill="#d9f2d0" stroke="#333333" />
<text x="440" y="64" text-anchor="middle" font-family="Arial" font-size="13" fill="#111111">Step (bits 7-4) = 9</text>
<rect x="520" y="44" width="160" height="30" fill="#ffe3b3" stroke="#333333" />
<text x="600" y="64" text-anchor="middle" font-family="Arial" font-size="13" fill="#111111">Mode (bits 3-0) = 5</text>
<rect x="40" y="80" width="40" height="40" fill="#cde7ff" stroke="#333333" />
<rect x="80" y="80" width="40" height="40" fill="#cde7ff" stroke="#333333" />
<rect x="120" y="80" width="40" height="40" fill="#cde7ff" stroke="#333333" />
<rect x="160" y="80" width="40" height="40" fill="#cde7ff" stroke="#333333" />
<rect x="200" y="80" width="40" height="40" fill="#cde7ff" stroke="#333333" />
<rect x="240" y="80" width="40" height="40" fill="#cde7ff" stroke="#333333" />
<rect x="280" y="80" width="40" height="40" fill="#cde7ff" stroke="#333333" />
<rect x="320" y="80" width="40" height="40" fill="#cde7ff" stroke="#333333" />
<rect x="360" y="80" width="40" height="40" fill="#d9f2d0" stroke="#333333" />
<rect x="400" y="80" width="40" height="40" fill="#d9f2d0" stroke="#333333" />
<rect x="440" y="80" width="40" height="40" fill="#d9f2d0" stroke="#333333" />
<rect x="480" y="80" width="40" height="40" fill="#d9f2d0" stroke="#333333" />
<rect x="520" y="80" width="40" height="40" fill="#ffe3b3" stroke="#333333" />
<rect x="560" y="80" width="40" height="40" fill="#ffe3b3" stroke="#333333" />
<rect x="600" y="80" width="40" height="40" fill="#ffe3b3" stroke="#333333" />
<rect x="640" y="80" width="40" height="40" fill="#ffe3b3" stroke="#333333" />
<text x="60" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">0</text>
<text x="100" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">0</text>
<text x="140" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">1</text>
<text x="180" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">0</text>
<text x="220" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">0</text>
<text x="260" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">1</text>
<text x="300" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">0</text>
<text x="340" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">1</text>
<text x="380" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">1</text>
<text x="420" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">0</text>
<text x="460" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">0</text>
<text x="500" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">1</text>
<text x="540" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">0</text>
<text x="580" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">1</text>
<text x="620" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">0</text>
<text x="660" y="107" text-anchor="middle" font-family="Arial" font-size="18" fill="#111111">1</text>
<text x="60" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">15</text>
<text x="100" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">14</text>
<text x="140" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">13</text>
<text x="180" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">12</text>
<text x="220" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">11</text>
<text x="260" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">10</text>
<text x="300" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">9</text>
<text x="340" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">8</text>
<text x="380" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">7</text>
<text x="420" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">6</text>
<text x="460" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">5</text>
<text x="500" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">4</text>
<text x="540" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">3</text>
<text x="580" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">2</text>
<text x="620" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">1</text>
<text x="660" y="138" text-anchor="middle" font-family="Arial" font-size="12" fill="#111111">0</text>
<text x="40" y="168" font-family="Arial" font-size="13" fill="#111111">Mask Recipe = 16#FF00 Mask Step = 16#00F0 Mask Mode = 16#000F</text>
<text x="40" y="192" font-family="Arial" font-size="13" fill="#111111">Pack: W = (Recipe x 256) + (Step x 16) + Mode = 9472 + 144 + 5 = 9621 = 16#2595</text>
<text x="40" y="214" font-family="Arial" font-size="13" fill="#111111">Unpack: Mode = W AND 15, Step = (W / 16) AND 15, Recipe = W / 256</text>
</svg>

### Data Flow

```mermaid
flowchart LR
    A["Individual BOOL flags and small values"] --> B["Pack: mask, shift, OR"]
    B --> C["Packed word"]
    C --> D["Transport: HMI tag, Modbus register, fieldbus I/O, produced tag"]
    D --> E["Unpack: shift, AND mask"]
    E --> F["Individual flags and values for consumer logic"]
    F -. "feedback or command path" .-> A
```

### Platform Capabilities

| Platform | Bit access in a word | Pack/unpack tools | Notes |
| --- | --- | --- | --- |
| Allen-Bradley Logix 5000 | `Tag.n` on SINT, INT, DINT | `BTD`, `MVM`, `COP` (BOOL array to DINT), `AND/OR/XOR/NOT` | A standalone BOOL tag consumes more memory than one bit. BOOL arrays are packed in 32-bit blocks. |
| Allen-Bradley SLC 500 / MicroLogix | Bit addresses such as `N7:0/5` | `BTD`, `MVM`, `AND/OR/XOR/NOT` | Native bit-addressed words |
| Siemens S7-1200/1500 | Slice access such as `Tag.%X5`, `.%B0`, `.%W0` | Direct SCL bit assignments, `SCATTER`/`GATHER` instructions | Instruction availability depends on CPU family and firmware. Verify in TIA Portal. |
| Mitsubishi MELSEC | Bit devices (`M`, `X`, `Y`) read as words with digit specification (`K4M0`) | `MOV`, `DMOV`, `BMOV` | `K4M0` treats 16 bit devices starting at `M0` as one word |
| Omron CS/CJ/CP | Bits are natively addressed inside channels (such as `100.05`) | Word `MOV`, `MOVB`, `MOVD`, bitwise logic | Word-level moves read or write all 16 bits of a channel |
| IEC 61131-3 (CODESYS and similar) | Partial access with `Var.n` (platform-dependent) | `SHL`, `SHR`, `ROL`, `ROR`, `AND`, `OR`, `XOR`, `NOT` | `ARRAY OF BOOL` may occupy one byte per element, so it is not a bit-packed overlay |

Instruction names, operand order, and supported data types vary by product family and software version. Confirm each against the manual for your controller.

### Example 1: Packing and Unpacking Fields with BTD (Logix 5000)

`BTD` (Bit Field Distribute) copies a run of bits from a source to a destination without changing the other destination bits. Its operands are: Source, Source bit, Destination, Destination bit, and Length.

**Tags**

| Tag | Type | Purpose |
| --- | --- | --- |
| `Mode` | `DINT` | Operating mode, 0–15 |
| `Step` | `DINT` | Sequence step, 0–15 |
| `Recipe` | `DINT` | Recipe number, 0–255 |
| `PackedWord` | `DINT` | Word sent to HMI |
| `ModeOut`, `StepOut`, `RecipeOut` | `DINT` | Unpacked results |

**Example (pack)**

```plaintext
// Rung: pack three fields into one word
BTD(Mode,   0, PackedWord, 0, 4);   // bits 3-0
BTD(Step,   0, PackedWord, 4, 4);   // bits 7-4
BTD(Recipe, 0, PackedWord, 8, 8);   // bits 15-8
```

**Example (unpack)**

```plaintext
// Rung: clear destinations first, because BTD leaves untouched bits unchanged
CLR(ModeOut);
CLR(StepOut);
CLR(RecipeOut);
BTD(PackedWord, 0, ModeOut,   0, 4);
BTD(PackedWord, 4, StepOut,   0, 4);
BTD(PackedWord, 8, RecipeOut, 0, 8);
```

**Output**

With `Mode = 5`, `Step = 9`, and `Recipe = 37`:

| Quantity | Value |
| --- | --- |
| `PackedWord` (decimal) | 9621 |
| `PackedWord` (hex) | 16#2595 |
| `ModeOut` | 5 |
| `StepOut` | 9 |
| `RecipeOut` | 37 |

> If a destination is not cleared before unpacking, high bits left over from a previous value can combine with the new field and produce an incorrect result.

### Example 2: Packing Without Shift Instructions (Arithmetic Method)

When a platform has no shift instruction, multiplication and integer division by powers of 2 achieve the same result.

```plaintext
// Pack
CPT(PackedWord, (Recipe * 256) + (Step * 16) + Mode);

// Unpack
CPT(ModeOut,   PackedWord MOD 16);
CPT(StepOut,   (PackedWord / 16) MOD 16);
CPT(RecipeOut, PackedWord / 256);
```

Use a 32-bit integer type for the packed word and verify that division truncates toward zero on your platform. In a signed 16-bit INT, `Recipe * 256` overflows when `Recipe` is 128 or greater.

### Example 3: Packing 16 BOOLs from a BOOL Array (Logix 5000)

A Logix 5000 BOOL array allocates storage in 32-bit blocks, so a bulk copy can move the entire bit pattern in one instruction.

```plaintext
// Alarms : BOOL[32]   AlarmWord : DINT
COP(Alarms[0], AlarmWord, 1);       // pack 32 BOOLs into one DINT
COP(CmdWord, CmdBits[0], 1);        // unpack one DINT into 32 BOOLs
```

The `COP` length is expressed in elements of the destination type. This layout behavior is platform-specific. Do not rely on a BOOL array overlaying a word on other controllers without checking the manual.

**Output**

If `Alarms[0]`, `Alarms[3]`, and `Alarms[5]` are TRUE:

$$AlarmWord = 2^{0} + 2^{3} + 2^{5} = 1 + 8 + 32 = 41 = 16\#0029$$

### Example 4: Direct Bit Addressing (Pack by Assignment)

Where the platform supports bit access, individual flags can be mapped into a word with ordinary contacts and coils. This is the clearest method for a small, stable bit map.

```plaintext
// Logix 5000 ladder text
XIC(Motor_Running)   OTE(StatusWord.0)
XIC(Motor_Fault)     OTE(StatusWord.1)
XIC(Door_Closed)     OTE(StatusWord.2)
XIC(Auto_Mode)       OTE(StatusWord.3)

// Unpack on the receiving side
XIC(StatusWord.1)    OTE(HMI_Fault_Lamp)
```

For commands from an HMI to the PLC, avoid unpacking latched bits directly into long-lived outputs. Convert command bits to one-shot actions so a stale bit cannot restart a machine.

### Example 5: Structured Text Function Blocks (IEC 61131-3)

**Pack and unpack 16 flags**

```iecst
FUNCTION_BLOCK FB_BitPack16
VAR_INPUT
    Bits   : ARRAY[0..15] OF BOOL;
END_VAR
VAR_OUTPUT
    Packed : WORD;
END_VAR
VAR
    i      : INT;
END_VAR
VAR CONSTANT
    One    : WORD := 16#0001;
END_VAR

Packed := 16#0000;
FOR i := 0 TO 15 DO
    IF Bits[i] THEN
        Packed := Packed OR SHL(IN := One, N := i);
    END_IF
END_FOR
END_FUNCTION_BLOCK
```

```iecst
FUNCTION_BLOCK FB_BitUnpack16
VAR_INPUT
    Packed : WORD;
END_VAR
VAR_OUTPUT
    Bits   : ARRAY[0..15] OF BOOL;
END_VAR
VAR
    i      : INT;
END_VAR
VAR CONSTANT
    One    : WORD := 16#0001;
END_VAR

FOR i := 0 TO 15 DO
    Bits[i] := (SHR(IN := Packed, N := i) AND One) <> 0;
END_FOR
END_FUNCTION_BLOCK
```

**Insert and extract an arbitrary bit field**

```iecst
FUNCTION F_FieldInsert : DWORD
VAR_INPUT
    Word     : DWORD;
    Value    : DWORD;
    StartBit : USINT;   // 0..31
    Width    : USINT;   // 1..31
END_VAR
VAR
    MaskBase : DWORD;
    Mask     : DWORD;
END_VAR
VAR CONSTANT
    One      : DWORD := 16#00000001;
END_VAR

// MaskBase = (2^Width) - 1
MaskBase := UDINT_TO_DWORD(DWORD_TO_UDINT(SHL(IN := One, N := Width)) - 1);
Mask     := SHL(IN := MaskBase, N := StartBit);

F_FieldInsert := (Word AND NOT Mask) OR (SHL(IN := Value, N := StartBit) AND Mask);
END_FUNCTION
```

```iecst
FUNCTION F_FieldExtract : DWORD
VAR_INPUT
    Word     : DWORD;
    StartBit : USINT;
    Width    : USINT;
END_VAR
VAR
    MaskBase : DWORD;
END_VAR
VAR CONSTANT
    One      : DWORD := 16#00000001;
END_VAR

MaskBase := UDINT_TO_DWORD(DWORD_TO_UDINT(SHL(IN := One, N := Width)) - 1);
F_FieldExtract := SHR(IN := Word, N := StartBit) AND MaskBase;
END_FUNCTION
```

**Usage**

```iecst
Packed := F_FieldInsert(Word := Packed, Value := Mode,   StartBit := 0, Width := 4);
Packed := F_FieldInsert(Word := Packed, Value := Step,   StartBit := 4, Width := 4);
Packed := F_FieldInsert(Word := Packed, Value := Recipe, StartBit := 8, Width := 8);

ModeOut := F_FieldExtract(Word := Packed, StartBit := 0, Width := 4);
```

`Width` must stay below the word size, because shifting a bit by its full word width is not portable. Type conversion function names and whether arithmetic is allowed directly on bit-string types vary by IEC implementation.

### Example 6: Siemens S7 Slice Access

```plaintext
// SCL text: slice access on a WORD or DWORD
"PackedWord".%X0 := "Alarm_00";
"PackedWord".%X1 := "Alarm_01";
"Alarm_00"       := "PackedWord".%X0;

// Byte slices
"HighByte" := "PackedWord".%B0;
"LowByte"  := "PackedWord".%B1;
```

Many S7-1200/1500 CPUs also provide `GATHER` and `SCATTER` instructions that move between an array of BOOL and a bit-string. Check the interface and the bit order (which element maps to the LSB) in the documentation for your CPU and TIA Portal version [Inference: exact availability and element order depend on version].

### Example 7: Mitsubishi Digit Specification

```plaintext
MOV  K4M0   D0        // pack M0-M15 into D0 (M0 = bit 0)
MOV  D10    K4M100    // unpack D10 into M100-M115
DMOV K8M0   D20       // pack 32 bits M0-M31 into D20/D21
```

`K1` covers 4 bits, so `K4` covers 16 bits and `K8` covers 32 bits (for 32-bit instructions). Starting device-number rules for `X` and `Y` bit devices depend on the series. Verify them in the programming manual.

### Byte and Word Order

| Topic | Detail |
| --- | --- |
| Bit order within a byte | Bit 0 is the LSB. Bit 7 is the MSB. |
| Modbus coil packing | In a read-coils response, the first coil is placed in the LSB of the first data byte, and eight coils are packed per byte. |
| Modbus registers | Each register is 16 bits and is transmitted high byte first. |
| 32-bit values across two registers | Word order (high word first or low word first) is device-specific and often configurable. |
| Siemens S7 memory | Memory is big-endian. `MB0` is the high byte of `MW0`, so `M0.0` is bit 8 of `MW0` and `M1.0` is bit 0 of `MW0`. |
| Many other PLCs | Typically little-endian internally, so the low byte of a word is at the lower address. |

Treat byte order as a property of the communication interface, not of the packing logic. Confirm the actual order with a test value such as 16#1234 and read it back at the consumer.

### Design Considerations and Best Practices

1. **Define the bit map in a table and keep it with the code.** Include bit number, name, polarity, owner (PLC or HMI), and meaning. Reserve unused bits explicitly.
2. **Use unsigned or 32-bit types for fields that reach the top bit.** This avoids sign and overflow problems.
3. **Pack late and unpack early in the scan.** Run the pack logic after all source logic has finished, and run unpack logic before the logic that uses the results, so consumers always see a consistent snapshot.
4. **Keep one writer per bit.** If an HMI writes a whole word, it overwrites every bit in that word, including bits the PLC owns. Separate PLC-owned status words from HMI-owned command words.
5. **Validate field ranges before packing.** A value larger than the field width spills into neighboring fields. Limit it first, for example to the range 0 to $2^{w} - 1$.
6. **Clear the destination before unpacking with a field-copy instruction.** This prevents leftover bits.
7. **Use pulses for HMI commands.** A command bit written by the HMI should be consumed and cleared (or converted into a one-shot) by the PLC.
8. **Prefer word-level transfers when multiple bits must be coherent.** A single 16-bit or 32-bit word transfer normally delivers all of its bits together, whereas separate BOOL tags can be read at different times. Confirm the atomicity guarantees of your protocol and controller.
9. **Avoid arbitrary bit overlays of arrays across platforms.** The memory layout of BOOL differs, so use explicit pack and unpack logic when portability matters.
10. **Do not mix safety and standard data in the same packed word.** Safety-related signals require certified safety logic and protocols, not general data manipulation.
11. **Use a UDT or structure when the bit-level economy is not needed.** Packing helps when the number of tags or the communication payload is a real constraint. Otherwise, named BOOLs are easier to read and maintain.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Unpacked field has extra high bits | Destination not cleared before `BTD`, or no AND mask used | Clear first, or mask with $2^{w} - 1$ |
| Negative values appear in the packed word | Signed INT with bit 15 set | Use UINT, WORD, DINT, or DWORD |
| Flags are shifted by 8 positions | Byte-order mismatch (for example S7 big-endian versus little-endian consumer) | Swap bytes at the interface and verify with a test pattern |
| HMI shows the wrong bit | Zero-based versus one-based bit numbering in the HMI | Align numbering and document it |
| Fields corrupt each other | Value exceeds field width | Clamp or validate before packing |
| Command bit retriggers the machine | HMI latched the bit | Use a one-shot and a PLC-side reset |
| `ARRAY OF BOOL` does not overlay the word | BOOL storage is one byte per element on that platform | Use explicit pack/unpack logic |
| Two-register 32-bit value is garbled | Word-order mismatch | Swap word order in the driver or logic |
| Scan time rises with large pack loops | Per-bit loops over many elements | Use `COP`, word-level moves, or pack only when the source changes [Inference: depends on controller speed] |

### Commissioning Checklist

1. Confirm the bit map document matches the code and the HMI configuration.
2. Write known test patterns (16#0001, 16#8000, 16#00FF, 16#AAAA, 16#5555) and verify each bit at the consumer.
3. Test minimum and maximum values for every field.
4. Verify byte and word order on the actual communication path.
5. Verify that unpack logic clears stale bits when a field changes from a larger to a smaller value.
6. Test HMI command bits for one-shot behavior and for power-cycle and mode-change behavior.
7. Confirm that the packed word retention settings (retentive or not) match the process requirement.

### Practice Exercise

**Problem:** A filling line must send one 16-bit status word to a SCADA system with these contents: Running (bit 0), Faulted (bit 1), E-Stop Active (bit 2), Auto Mode (bit 3), Product Type 0–7 (bits 4–6), Fault Code 0–31 (bits 8–12). Bits 7 and 13–15 are reserved.

**Solution outline:**

1. Compute field widths: Product Type needs $w = \lceil \log_2 8 \rceil = 3$ bits at $s = 4$, so $M = 7 \cdot 16 = 16\#0070$. Fault Code needs $w = \lceil \log_2 32 \rceil = 5$ bits at $s = 8$, so $M = 31 \cdot 256 = 16\#1F00$.
2. Pack the flags: `Status := Running + 2*Faulted + 4*EStop + 8*Auto` (treat each BOOL as 0 or 1), or assign `Status.0` to `Status.3` directly.
3. Insert Product Type with `BTD(ProductType, 0, Status, 4, 3)`, and Fault Code with `BTD(FaultCode, 0, Status, 8, 5)`.
4. Worked case: Running = 1, Auto = 1, Product Type = 5, Fault Code = 12:

$$W = 1 + 8 + (5 \cdot 16) + (12 \cdot 256) = 1 + 8 + 80 + 3072 = 3161 = 16\#0C59$$

5. Unpack at the consumer: Product Type $= (W \gg 4) \wedge 7 = 5$, and Fault Code $= (W \gg 8) \wedge 31 = 12$.
6. Verify that bits 7 and 13–15 stay at 0.

**Conclusion**

Bit packing and unpacking let a PLC move many Booleans and small numeric values as a few words, which reduces tag counts and communication load. The technique rests on masks, shifts, and bitwise AND/OR, and each platform exposes it differently: direct bit addressing, bit-field instructions such as `BTD`, digit specification on Mitsubishi controllers, slice access on Siemens controllers, and function blocks in IEC 61131-3 environments. Reliable systems document the bit map, choose unsigned or 32-bit types, validate field widths, clear destinations before unpacking, verify byte order at the interface, and keep one writer per bit.

**Related Topics**

- Bitwise logic instructions (AND, OR, XOR, NOT)
- Shift and rotate instructions
- Masked move instructions
- Bit field distribute instructions
- Data types, signed and unsigned integers, and overflow
- Endianness and word-order handling in industrial protocols
- Modbus coil and register mapping
- User-defined data types and structures
- Drive control and status word profiles
- Alarm word handling and any-alarm detection
- One-shot (ONS) and rising-edge detection for command bits
- Retentive memory and startup initialization
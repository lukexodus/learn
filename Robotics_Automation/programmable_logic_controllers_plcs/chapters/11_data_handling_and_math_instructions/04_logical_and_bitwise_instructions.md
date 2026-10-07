## Logical and Bitwise Instructions


### Overview

**Logical and bitwise instructions** operate on the individual bits of data words rather than on their numeric magnitude. They let a PLC program mask, set, clear, toggle, test, combine, and shift bits inside registers, status words, packed I/O, and communication buffers.

Two related but distinct ideas are covered here:

- **Bitwise operations** act on every bit position of one or two multi-bit operands (BYTE, WORD, DWORD, LWORD, or integer types) and produce a multi-bit result. Each bit position is computed independently of the others.
- **Boolean (logical) operations** act on single-bit BOOL values and produce a single BOOL. In IEC 61131-3, the same operators (`AND`, `OR`, `XOR`, `NOT`) are used for both, and the operand data type decides the behavior: BOOL operands give a Boolean result, while BYTE/WORD/DWORD/LWORD operands give a bitwise result.

**Key Points**

- Bitwise instructions compute each bit position independently; there is no carry or borrow between bits.
- They are commonly used for masking, flag manipulation, bit-field extraction, checksums, and data packing.
- Operands should be the same width. Mixed widths are handled differently by each platform. Behavior may vary by vendor and firmware version.
- These instructions are distinct from **comparison instructions**, which evaluate relationships between values and return a single Boolean.
- Bit numbering is conventionally zero-based from the **least significant bit (LSB)**: a 16-bit word has bits 0 to 15.

---

### Truth Tables

For single-bit inputs $A$ and $B$:

| A | B | AND | OR | XOR | NAND | NOR | XNOR |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | 0 | 0 | 0 | 0 | 1 | 1 | 1 |
| 0 | 1 | 0 | 1 | 1 | 1 | 0 | 0 |
| 1 | 0 | 0 | 1 | 1 | 1 | 0 | 0 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 | 1 |

| A | NOT A |
| --- | --- |
| 0 | 1 |
| 1 | 0 |

Boolean algebra expressions:

$$Q_{AND} = A \cdot B \qquad Q_{OR} = A + B \qquad Q_{XOR} = A \oplus B \qquad Q_{NOT} = \overline{A}$$

Bitwise application to $n$-bit words $A$ and $B$, for each bit position $i$:

$$Q_i = A_i \;\text{op}\; B_i, \qquad i = 0, 1, \dots, n-1$$



---

### Core Instruction Set

| Operation | Allen-Bradley | Siemens (STEP 7) | IEC 61131-3 | Mitsubishi | Omron |
| --- | --- | --- | --- | --- | --- |
| AND | `AND` | `AND` (WAND_W/WAND_DW in classic) | `AND` | `WAND` / `DAND` | `ANDW` / `ANDL` |
| OR | `OR` | `OR` (WOR_W/WOR_DW in classic) | `OR` | `WOR` / `DOR` | `ORW` / `ORWL` |
| XOR | `XOR` | `XOR` (WXOR_W/WXOR_DW in classic) | `XOR` | `WXOR` / `DXOR` | `XORW` / `XORL` |
| NOT | `NOT` | `INV` | `NOT` | `WXNR` / complement forms | `COM` / `COML` |
| Shift left | `BSL` (bit array), `SHL` (some platforms) | `SHL` | `SHL` | `SFTL`, `SFL`, `\<\<` forms | `SFT`, `ASL`, `SLD` |
| Shift right | `BSR` (bit array), `SHR` (some platforms) | `SHR` | `SHR` | `SFTR`, `SFR`, `\>\>` forms | `SFT`, `ASR`, `SRD` |
| Rotate left | `ROL` (some platforms) | `ROL` | `ROL` | `ROL`, `RCL` | `ROL`, `RLC` |
| Rotate right | `ROR` (some platforms) | `ROR` | `ROR` | `ROR`, `RCR` | `ROR`, `RRC` |

Mnemonics and availability differ across families and software versions; consult the specific instruction reference for your controller. [Unverified for specific model and firmware combinations]

---

### Bitwise AND

**Purpose:** Clear selected bits, or extract (mask) selected bits while forcing all others to 0.

$$Q = A \;\&\; \text{Mask}$$

Where a mask bit is 1, the source bit passes through; where a mask bit is 0, the result bit is forced to 0.

**Example: Extract the lower nibble**

|  | Binary | Hex |
| --- | --- | --- |
| Source | `2#1011_0110` | `16#B6` |
| Mask | `2#0000_1111` | `16#0F` |
| Result | `2#0000_0110` | `16#06` |

```pascal
Lower_Nibble := Status_Byte AND 16#0F;
```

---

### Bitwise OR

**Purpose:** Set selected bits to 1 without disturbing the others.

$$Q = A \;|\; \text{Mask}$$

**Example: Set bits 0 and 7**

|  | Binary | Hex |
| --- | --- | --- |
| Source | `2#0011_0100` | `16#34` |
| Mask | `2#1000_0001` | `16#81` |
| Result | `2#1011_0101` | `16#B5` |

```pascal
Control_Word := Control_Word OR 16#0081;
```

---

### Bitwise XOR

**Purpose:** Toggle selected bits, detect differences between two words, and compute parity and checksums.

$$Q = A \oplus B$$

Properties useful in PLC work:

$$A \oplus A = 0 \qquad A \oplus 0 = A \qquad (A \oplus B) \oplus B = A$$

**Example: Toggle bit 3**

|  | Binary | Hex |
| --- | --- | --- |
| Source | `2#0000_1000` | `16#08` |
| Mask | `2#0000_1000` | `16#08` |
| Result | `2#0000_0000` | `16#00` |

```pascal
Flags := Flags XOR 16#0008;   (* each execution flips bit 3 *)
```

**Example: Detect which bits changed between two scans**

```pascal
Changed_Bits := Inputs_Now XOR Inputs_Prev;
Rising_Bits  := Changed_Bits AND Inputs_Now;
Falling_Bits := Changed_Bits AND Inputs_Prev;
Inputs_Prev  := Inputs_Now;
```

This provides multi-bit edge detection in a small number of instructions.

---

### Bitwise NOT (Complement)

**Purpose:** Invert every bit of the operand (one's complement).

$$Q = \sim A = \overline{A_{n-1}}\;\overline{A_{n-2}} \cdots \overline{A_0}$$

**Example (8-bit)**

|  | Binary | Hex |
| --- | --- | --- |
| Source | `2#1011_0110` | `16#B6` |
| Result | `2#0100_1001` | `16#49` |

For a signed integer in two's complement representation, the relationship to negation is:

$$\sim A = -A - 1$$

**Clearing bits using NOT + AND**

```pascal
(* Clear bits 2 and 5 while leaving all others unchanged *)
Flags := Flags AND (NOT 16#0024);
```

---

### Summary of Bit Manipulation Idioms

| Goal | Operation | Pattern |
| --- | --- | --- |
| Test if a bit is set | AND then compare to zero | `(W AND Mask) <> 0` |
| Set a bit | OR | `W := W OR Mask` |
| Clear a bit | AND with inverted mask | `W := W AND (NOT Mask)` |
| Toggle a bit | XOR | `W := W XOR Mask` |
| Extract a field | AND then shift right | `(W AND Mask) SHR n` |
| Insert a field | Clear field, then OR shifted value | `(W AND NOT Mask) OR ((V SHL n) AND Mask)` |
| Test whether all mask bits are set | AND then compare to mask | `(W AND Mask) = Mask` |

---

### Shift and Rotate Instructions

**Shift** instructions move bits left or right by a specified count. **Rotate** instructions do the same but wrap bits that leave one end back in at the other.

#### Shift Left (SHL)

Bits move toward the MSB. Vacated LSB positions are filled with 0; bits shifted out of the MSB are lost (or copied to a carry/flag on some platforms).

For unsigned values, shifting left by $n$ positions is equivalent to multiplication by $2^n$, provided no overflow occurs:

$$A \ll n = A \cdot 2^n$$

#### Shift Right (SHR)

Bits move toward the LSB. For unsigned values, this is integer division by $2^n$ (truncating):

$$A \gg n = \left\lfloor \frac{A}{2^n} \right\rfloor$$

**Logical vs. arithmetic right shift**

- **Logical** shift fills vacated MSB positions with 0.
- **Arithmetic** shift replicates the sign bit, preserving the sign of two's complement numbers.

Whether `SHR` on a signed type performs a logical or arithmetic shift depends on the platform and data type. [Unverified for specific PLC families; consult the manual]

**Example: 8-bit shifts**

| Operation | Source | Result |
| --- | --- | --- |
| `SHL(2#0011_0101, 2)` | `2#0011_0101` | `2#1101_0100` |
| `SHR(2#0011_0101, 2)` | `2#0011_0101` | `2#0000_1101` |
| `ROL(2#1001_0110, 3)` | `2#1001_0110` | `2#1011_0100` |
| `ROR(2#1001_0110, 3)` | `2#1001_0110` | `2#1101_0010` |

```mermaid
flowchart LR
    subgraph SHL[Shift Left by 1]
        direction LR
        A1[b7 b6 b5 b4 b3 b2 b1 b0] --> A2[b6 b5 b4 b3 b2 b1 b0 0]
        A1 -. b7 discarded .-> X1[lost or carry]
    end
    subgraph ROL[Rotate Left by 1]
        direction LR
        B1[b7 b6 b5 b4 b3 b2 b1 b0] --> B2[b6 b5 b4 b3 b2 b1 b0 b7]
    end
```

#### Rotate Through Carry

Some platforms (for example Mitsubishi `RCL`/`RCR`, Omron `RLC`/`RRC`) rotate through a carry flag, effectively making the register one bit wider during the operation.

#### Bit Shift Instructions in Allen-Bradley (BSL / BSR)

`BSL` (Bit Shift Left) and `BSR` (Bit Shift Right) operate on a **bit array** rather than a single word, and are edge-triggered by a rung transition.

- **Array**: the bit array being shifted.
- **Control**: a control structure holding the length, position, and status bits.
- **Bit Address**: the bit shifted into the array.
- **Length**: number of bits in the array.

These are typically used for tracking parts along a conveyor (a shift register).

```plaintext
Rung: Shift tracking array one position on each index pulse

      Index_Pulse                  +---[ BSL ]--------------------+
-----[ ONS ]---------------------- | Array:    Part_Track[0]      |
| Control:  Track_Ctl          |
| Bit Addr: Part_Detected      |
| Length:   16                 |
                                   +------------------------------+
```

---

### Structured Text Examples

#### Example 1: Test, Set, Clear, Toggle Helper Pattern

```pascal
VAR
    Status_Word : WORD := 16#0000;
    Bit_Index   : INT  := 5;
    Mask        : WORD;
END_VAR

Mask := SHL(WORD#1, Bit_Index);        (* 16#0020 for bit 5 *)

(* Test *)
Bit_Is_Set := (Status_Word AND Mask) <> 0;

(* Set *)
Status_Word := Status_Word OR Mask;

(* Clear *)
Status_Word := Status_Word AND (NOT Mask);

(* Toggle *)
Status_Word := Status_Word XOR Mask;
```

#### Example 2: Packing Discrete Inputs into a Word

```pascal
Packed := 0;
IF In_0 THEN Packed := Packed OR 16#0001; END_IF;
IF In_1 THEN Packed := Packed OR 16#0002; END_IF;
IF In_2 THEN Packed := Packed OR 16#0004; END_IF;
IF In_3 THEN Packed := Packed OR 16#0008; END_IF;
```

#### Example 3: Extracting a Bit Field

A 16-bit word contains a 4-bit recipe number in bits 8 to 11:

```pascal
Recipe_No := WORD_TO_INT(SHR(Config_Word AND 16#0F00, 8));
```

#### Example 4: Inserting a Bit Field

```pascal
(* Write New_Recipe (0..15) into bits 8..11 without disturbing others *)
Config_Word := (Config_Word AND 16#F0FF) OR SHL(INT_TO_WORD(New_Recipe) AND 16#000F, 8);
```

#### Example 5: Byte Swap (Endianness Correction)

```pascal
Swapped := SHL(Raw AND 16#00FF, 8) OR SHR(Raw AND 16#FF00, 8);
```

Useful when a device transmits 16-bit values in the opposite byte order from what the PLC expects (common with some Modbus devices). Verify the device's word and byte order in its documentation.

---

### Ladder Logic Representation

Most ladder platforms present bitwise instructions as function blocks with `Source A`, `Source B`, and `Dest`.

```plaintext
Rung 0: Mask off the upper byte of an input word

      Enable
-----[ ]-----------------+---[ AND ]------------------+
|  Source A:  Input_Word      |
|  Source B:  16#00FF         |
|  Dest:      Low_Byte_Only   |
                         +-----------------------------+

Rung 1: Set the "Auto Mode" bit (bit 2) of the control word on a start command

      Auto_Cmd
-----[ ]-----------------+---[ OR ]-------------------+
|  Source A:  Control_Word    |
|  Source B:  16#0004         |
|  Dest:      Control_Word    |
                         +-----------------------------+
```

Note that in ladder, these instructions execute **every scan the rung is true**. For toggle operations (`XOR`), this means the bit flips on every scan unless the rung is conditioned with a one-shot. Use `ONS` or `R_TRIG` to make the operation edge-triggered.

```plaintext
Rung 2: Toggle bit 3 once per button press

      Toggle_PB     +--[ONS]--+   +---[ XOR ]------------------+
-----[ ]------------|  Store  |---|  Source A:  Flags          |
                     +---------+   |  Source B:  16#0008        |
|  Dest:      Flags          |
                                   +----------------------------+
```

---

### Bit-Level Logical Instructions on BOOL Values

Boolean logic on single bits is expressed in ladder as contacts and coils, and in Structured Text with `AND`, `OR`, `XOR`, `NOT`.

```pascal
Motor_Run := (Start_PB OR Motor_Run) AND NOT Stop_PB AND NOT Overload;
Alarm     := Sensor_A XOR Sensor_B;   (* true when sensors disagree *)
```

**Operator precedence in IEC 61131-3 Structured Text** (highest to lowest, relevant subset):

| Priority | Operator |
| --- | --- |
| 1 (highest) | Parentheses `( )` |
| 2 | Function call |
| 3 | `NOT` (and unary minus) |
| 4 | `*`, `/`, `MOD` |
| 5 | `+`, `-` |
| 6 | Comparison `<`, `>`, `<=`, `>=` |
| 7 | Equality `=`, `<>` |
| 8 | `AND` |
| 9 | `XOR` |
| 10 (lowest) | `OR` |

Always use parentheses for mixed logical expressions instead of relying on precedence; it removes ambiguity and improves readability.

---

### Practical Applications

#### Application 1: Status Word Decoding

A drive returns a 16-bit status word over fieldbus:

| Bit | Meaning |
| --- | --- |
| 0 | Ready |
| 1 | Running |
| 3 | Fault |
| 7 | Warning |

```pascal
Drv_Ready   := (Drv_Status AND 16#0001) <> 0;
Drv_Running := (Drv_Status AND 16#0002) <> 0;
Drv_Fault   := (Drv_Status AND 16#0008) <> 0;
Drv_Warning := (Drv_Status AND 16#0080) <> 0;
```

Bit assignments are device-specific; always confirm against the drive's manual.

#### Application 2: Alarm Word with Acknowledge and Latch

```pascal
(* Alarm_Cond: current conditions, Alarm_Latched: retained until acknowledged *)
Alarm_Latched := Alarm_Latched OR Alarm_Cond;

IF Ack_PB THEN
    Alarm_Latched := Alarm_Latched AND Alarm_Cond;   (* clear only those no longer active *)
END_IF;

Any_Alarm := Alarm_Latched <> 0;
```

#### Application 3: Simple XOR Checksum

```pascal
Checksum := 0;
FOR i := 0 TO Len - 1 DO
    Checksum := Checksum XOR Buffer[i];
END_FOR;
```

XOR-based checksums (longitudinal redundancy check) are simple but weak. Protocols requiring stronger integrity typically use CRC. Verify which the protocol specifies.

#### Application 4: Parity Calculation

```pascal
Parity := 0;
Temp := Data_Byte;
FOR i := 0 TO 7 DO
    Parity := Parity XOR (Temp AND 16#01);
    Temp := SHR(Temp, 1);
END_FOR;
(* Parity = 1 when an odd number of bits are set *)
```

#### Application 5: Rotating Sequential Output (Chaser)

```pascal
(* Rotate a single lit bit around 8 outputs every 500 ms *)
IF Tick_500ms_Rising THEN
    Out_Byte := ROL(Out_Byte, 1);
END_IF;
(* Initialize Out_Byte to 16#01 at startup *)
```

#### Application 6: Multiplication and Division by Powers of Two

```pascal
Times_8 := SHL(Value, 3);    (* Value * 8 *)
Div_4   := SHR(Value, 2);    (* Value / 4 for unsigned Value *)
```

For signed negative values, behavior of `SHR` differs by platform (logical vs. arithmetic), so prefer normal arithmetic instructions when sign matters.

---

### Data Types and Width Considerations

| IEC Type | Width | Bit Range | Typical Hex Mask Range |
| --- | --- | --- | --- |
| BOOL | 1 | 0 | `0` to `1` |
| BYTE | 8 | 0 to 7 | `16#00` to `16#FF` |
| WORD | 16 | 0 to 15 | `16#0000` to `16#FFFF` |
| DWORD | 32 | 0 to 31 | `16#0000_0000` to `16#FFFF_FFFF` |
| LWORD | 64 | 0 to 63 | `16#0000_0000_0000_0000` to `16#FFFF_FFFF_FFFF_FFFF` |

- IEC 61131-3 defines bitwise operators for the **bit-string** types (BYTE, WORD, DWORD, LWORD). Many platforms also permit them on integer types, but this is an implementation extension. Check compatibility.
- Signed integers (INT, DINT) use two's complement; bitwise operations on them act on the raw bit pattern.
- Explicit type conversion functions (for example `INT_TO_WORD`, `WORD_TO_INT`, `DWORD_TO_DINT`) keep intent clear and avoid implicit-conversion surprises.
- Combining a 16-bit and a 32-bit operand in a single instruction may trigger sign extension, zero extension, or a compile error depending on the platform.

**Bit access syntax varies:**

| Platform | Accessing bit 5 of `MyWord` |
| --- | --- |
| Allen-Bradley Logix | `MyWord.5` |
| Siemens TIA Portal (S7-1200/1500) | `MyWord.%X5` |
| CODESYS | `MyWord.5` |
| Mitsubishi | `D100.5` |
| Omron | `D100.05` |

---

### Scan Behavior and Cautions

- Bitwise instructions in ladder are executed every scan while the rung is true. Use one-shots for actions that must occur once.
- Read-modify-write sequences (`OR`, `AND NOT`, `XOR` on the same word) are **not atomic** with respect to other tasks or interrupts. If a periodic task and a continuous task both modify the same word, updates may be lost. [Inference] Isolating each writer to its own bits or its own word avoids this class of race condition; confirm against the controller's task and memory model.
- Physical I/O words are updated by the I/O image process. Modifying an input image word in logic may be overwritten at the next input update.
- Shifting by a count greater than or equal to the operand width may give platform-defined results (zero, unchanged, or modulo behavior). Guard the shift count in code.

```pascal
(* Guard the shift count for a 16-bit word *)
IF (N >= 0) AND (N <= 15) THEN
    Result := SHL(Value, N);
ELSE
    Result := 0;
END_IF;
```

---

### Common Mistakes and Troubleshooting

| Problem | Likely Cause | Remedy |
| --- | --- | --- |
| Bit flips every scan | `XOR` or toggle logic not edge-triggered | Add `ONS` / `R_TRIG` |
| Mask has no effect | Mask constant entered in decimal instead of hex | Use explicit radix prefixes (`16#`, `2#`) |
| Wrong bits extracted | Off-by-one in bit numbering, or shift applied before mask | Recheck zero-based numbering; mask then shift |
| Sign changes unexpectedly after shift | Arithmetic vs. logical shift on signed type | Use unsigned/bit-string types (WORD, DWORD) |
| Upper bits corrupted after `NOT` | Operand width larger than intended (for example 32-bit vs. 16-bit) | Mask the result: `(NOT A) AND 16#FFFF` |
| `AND` result compared incorrectly | Comparing masked value to the mask vs. to zero | Choose `<> 0` for "any bit" and `= Mask` for "all bits" |
| Byte-order errors from remote device | Endianness mismatch | Apply byte or word swap |
| Lost bit updates | Two tasks modifying the same word | Separate the words, or serialize access |

---

### Best Practices

- Define named constants for masks instead of scattering raw hex literals.

```pascal
CONSTANT
    MASK_READY   : WORD := 16#0001;
    MASK_RUNNING : WORD := 16#0002;
    MASK_FAULT   : WORD := 16#0008;
END_CONSTANT
```

- Use user-defined structures or packed bit-field types where the platform supports them, so bits carry names instead of index numbers.
- Comment the bit map of every packed word directly next to its declaration.
- Prefer hexadecimal or binary literals for bit-pattern work.
- Test a bit with `(W AND Mask) <> 0`, not `= 1`; the latter is only correct for bit 0.
- Verify results with a known test vector before deploying, for example a value with alternating bits (`16#AAAA`, `16#5555`) exercises every bit position.
- Keep bit-manipulation code in a dedicated function or function block so it can be tested in isolation.

---

**Example: End-to-End Bit Field Function**

```pascal
FUNCTION SetField : WORD
VAR_INPUT
    Word_In  : WORD;
    Value    : WORD;     (* new field value, unshifted *)
    Position : INT;      (* LSB position of the field *)
    Width    : INT;      (* field width in bits *)
END_VAR
VAR
    FieldMask : WORD;
END_VAR

FieldMask := SHL(SHL(WORD#1, Width) - 1, Position);
SetField  := (Word_In AND (NOT FieldMask)) OR (SHL(Value, Position) AND FieldMask);
END_FUNCTION
```

**Output**

| Word_In | Value | Position | Width | Result |
| --- | --- | --- | --- | --- |
| `16#0000` | `16#0005` | 4 | 4 | `16#0050` |
| `16#FFFF` | `16#0000` | 8 | 4 | `16#F0FF` |
| `16#1234` | `16#000F` | 0 | 4 | `16#123F` |

This function assumes `Width` is less than 16 and `Position + Width` does not exceed 16; add range guards for production use.

---

**Conclusion**

Logical and bitwise instructions give a PLC program direct control over individual bits and bit fields: masking, setting, clearing, toggling, testing, packing, unpacking, and shifting. Reliable use depends on correct bit numbering, explicit radix notation, appropriate data types, edge-triggered execution where a single action is intended, and awareness that mnemonics, shift semantics, and bit-addressing syntax differ across vendors.

**Related Topics**

- Boolean algebra and De Morgan's theorems for ladder simplification
- Bit-addressing syntax and slice access by platform
- One-shot and edge-detection instructions
- Data conversion instructions (BCD, integer, real, bit-string conversions)
- Move, copy, and masked-move instructions
- Endianness, byte swapping, and fieldbus data mapping
- CRC and checksum algorithms
- Shift registers and FIFO/LIFO stack instructions
- Structured data types and packed bit-field UDTs
- Atomicity and shared-data handling across tasks
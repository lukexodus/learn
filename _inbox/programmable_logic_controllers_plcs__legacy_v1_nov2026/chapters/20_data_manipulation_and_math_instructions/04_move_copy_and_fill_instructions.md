## Move, Copy, and Fill Instructions


Move, copy, and fill instructions transfer data from one memory location to another inside a PLC. They are the most frequently used data-handling instructions in ladder logic, structured text, and function block programs. They are used to load setpoints, initialize arrays, pass values between program sections, buffer data for HMIs, and clear or preset memory.

> Instruction names, operand order, and edge-case behavior (overflow handling, overlap, status flags) differ by vendor, controller family, and firmware version. Confirm details against the manufacturer's instruction reference for your exact platform.

---

### Learning Progression

We need to build this topic in order, because each layer depends on the previous one:

1. **Memory, data types, and addresses**, because every transfer instruction names a source and a destination, and both have a size.
2. **Execution timing** (level versus edge), because a move instruction runs *every scan* the rung is true unless you deliberately restrict it.
3. **Single-value move**, the simplest case.
4. **Masked move**, a move that touches only selected bits.
5. **Block copy**, which moves many elements at once.
6. **Fill**, which repeats one value across many elements.
7. **Pitfalls**: type conversion, byte order, overlap, atomicity, and bounds.

---

### Prerequisites

#### Prerequisite 1: Memory Locations and Data Types

A PLC stores data in named or addressed memory locations. Each location has a **data type**, which defines its size and how its bits are interpreted.

| Type (common name) | Size | Range or meaning |
| --- | --- | --- |
| BOOL | 1 bit | 0 or 1 |
| SINT / BYTE | 8 bits | $-128$ to $127$ (SINT) |
| INT | 16 bits | $-32768$ to $32767$ |
| DINT | 32 bits | $-2147483648$ to $2147483647$ |
| REAL | 32 bits | IEEE 754 floating point |
| Array | N × element size | N contiguous elements of one type |
| Structure / UDT | sum of members | grouped mixed-type members |

**Concrete analogy:** Think of memory as a row of mailboxes. An INT box holds one 16-bit letter, and a DINT box is a double-width box holding 32 bits. An array is a block of identical boxes side by side.

#### Prerequisite 2: The Scan Cycle and Rung Conditions

A PLC repeats a loop called the **scan cycle**: read inputs, execute the program, write outputs. An instruction that sits on a rung with true conditions executes **on every scan** (level-triggered). A one-shot (edge-triggered) element makes it execute for only one scan when the condition changes from false to true.

#### Prerequisite 3: Source and Destination

- **Source**: where the data comes from (not modified by the instruction).
- **Destination**: where the data goes (overwritten).

#### Prerequisite 4: Array Indexing

An array element is selected by an **index**, for example `Buffer[3]`. Indexing from zero is typical (`Buffer[0]` is the first element). A variable index (`Buffer[i]`) is called **indirect addressing**.

**Checkpoint 1.** Before continuing, confirm you can answer:

- How many bytes are in an INT array of 10 elements? *(20 bytes)*
- If a MOV instruction is on a rung that stays true for 500 scans, how many times does it execute? *(500, unless a one-shot is used)*

---

### Core Concepts

#### Conceptual Comparison of the Three Operations

| Operation | Source size | Destination size | Type conversion? | Typical use |
| --- | --- | --- | --- | --- |
| **Move** | 1 value | 1 value | Usually yes (value-based) | Setpoints, scaling inputs, status words |
| **Masked move** | 1 value + mask | 1 value | Same-size words | Updating selected bits of a control word |
| **Copy** | N elements | N elements | Usually **no** (raw bits) | Recipes, buffers, structure transfer |
| **Fill** | 1 value | N elements | Usually yes (source converted) | Clearing or presetting arrays |

(svg_diagram) — the raw SVG below renders natively in Markdown environments such as Obsidian.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 290" width="780" height="290" font-family="sans-serif" font-size="13">
<title>Move, Copy, and Fill Data Flow (svg_diagram)</title>
<text x="390" y="20" text-anchor="middle" font-weight="bold" fill="currentColor">Move, Copy, and Fill Data Flow (svg_diagram)</text>
<text x="130" y="55" text-anchor="middle" font-weight="bold" fill="currentColor">MOV (one to one)</text>
<text x="10" y="103" fill="currentColor">Source</text>
<rect x="90" y="85" width="40" height="36" fill="#dbeafe" stroke="#1e3a8a" />
<text x="110" y="108" text-anchor="middle" fill="#111111">42</text>
<line x1="110" y1="121" x2="110" y2="178" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="10" y="203" fill="currentColor">Dest</text>
<rect x="90" y="185" width="40" height="36" fill="#dcfce7" stroke="#14532d" />
<text x="110" y="208" text-anchor="middle" fill="#111111">42</text>
<text x="130" y="255" text-anchor="middle" fill="currentColor">value converted to Dest type</text>
<text x="390" y="55" text-anchor="middle" font-weight="bold" fill="currentColor">COP (N to N)</text>
<text x="270" y="103" fill="currentColor">Source</text>
<rect x="330" y="85" width="40" height="36" fill="#dbeafe" stroke="#1e3a8a" />
<rect x="370" y="85" width="40" height="36" fill="#dbeafe" stroke="#1e3a8a" />
<rect x="410" y="85" width="40" height="36" fill="#dbeafe" stroke="#1e3a8a" />
<rect x="450" y="85" width="40" height="36" fill="#dbeafe" stroke="#1e3a8a" />
<text x="350" y="108" text-anchor="middle" fill="#111111">A</text>
<text x="390" y="108" text-anchor="middle" fill="#111111">B</text>
<text x="430" y="108" text-anchor="middle" fill="#111111">C</text>
<text x="470" y="108" text-anchor="middle" fill="#111111">D</text>
<line x1="350" y1="121" x2="350" y2="178" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="390" y1="121" x2="390" y2="178" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="430" y1="121" x2="430" y2="178" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="470" y1="121" x2="470" y2="178" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="270" y="203" fill="currentColor">Dest</text>
<rect x="330" y="185" width="40" height="36" fill="#dcfce7" stroke="#14532d" />
<rect x="370" y="185" width="40" height="36" fill="#dcfce7" stroke="#14532d" />
<rect x="410" y="185" width="40" height="36" fill="#dcfce7" stroke="#14532d" />
<rect x="450" y="185" width="40" height="36" fill="#dcfce7" stroke="#14532d" />
<text x="350" y="208" text-anchor="middle" fill="#111111">A</text>
<text x="390" y="208" text-anchor="middle" fill="#111111">B</text>
<text x="430" y="208" text-anchor="middle" fill="#111111">C</text>
<text x="470" y="208" text-anchor="middle" fill="#111111">D</text>
<text x="410" y="255" text-anchor="middle" fill="currentColor">raw bits, Length = 4</text>
<text x="650" y="55" text-anchor="middle" font-weight="bold" fill="currentColor">FLL (one to N)</text>
<text x="530" y="103" fill="currentColor">Source</text>
<rect x="630" y="85" width="40" height="36" fill="#dbeafe" stroke="#1e3a8a" />
<text x="650" y="108" text-anchor="middle" fill="#111111">0</text>
<line x1="650" y1="121" x2="590" y2="178" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="650" y1="121" x2="630" y2="178" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="650" y1="121" x2="670" y2="178" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="650" y1="121" x2="710" y2="178" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="530" y="203" fill="currentColor">Dest</text>
<rect x="570" y="185" width="40" height="36" fill="#dcfce7" stroke="#14532d" />
<rect x="610" y="185" width="40" height="36" fill="#dcfce7" stroke="#14532d" />
<rect x="650" y="185" width="40" height="36" fill="#dcfce7" stroke="#14532d" />
<rect x="690" y="185" width="40" height="36" fill="#dcfce7" stroke="#14532d" />
<text x="590" y="208" text-anchor="middle" fill="#111111">0</text>
<text x="630" y="208" text-anchor="middle" fill="#111111">0</text>
<text x="670" y="208" text-anchor="middle" fill="#111111">0</text>
<text x="710" y="208" text-anchor="middle" fill="#111111">0</text>
<text x="650" y="255" text-anchor="middle" fill="currentColor">value repeated, Length = 4</text>
</svg>

---

### Move Instructions

#### Purpose and Behavior

A **move** instruction copies the **value** of one source into one destination. The source is unchanged. If the source and destination data types differ, most platforms convert the value to the destination type.

#### Typical Syntax by Platform

| Platform | Instruction | Operands |
| --- | --- | --- |
| Allen-Bradley Logix (ControlLogix, CompactLogix) | `MOV` | Source, Dest |
| Allen-Bradley SLC 500 / PLC-5 | `MOV` | Source, Dest |
| Siemens TIA Portal (S7-1200/1500) | `MOVE` | IN, OUT1 (more outputs optional) |
| IEC 61131-3 Structured Text | `:=` assignment | `Dest := Source;` |
| Mitsubishi | `MOV` (16-bit), `DMOV` (32-bit) | S, D |
| Omron | `MOV` (16-bit), `MOVL` (32-bit) | S, D |
| Siemens STL (legacy) | `L` then `T` | Load source, Transfer to dest |

#### Ladder Logic Pattern (Rockwell-style notation)

```text
|--[ XIC Apply_PB ]--[ ONS Apply_OSR ]--[ MOV  Source: HMI_Setpoint   Dest: Active_Setpoint ]--|
```

`XIC` (Examine If Closed) is true when `Apply_PB` is on. `ONS` (One Shot) passes power for a single scan. The result is that the value transfers once per button press.

#### Structured Text Equivalent

```iecst
IF Apply_PB_Rising THEN
    Active_Setpoint := HMI_Setpoint;
END_IF;
```

#### Move Behavior with Different Data Types

| Source → Destination | Typical behavior (varies by platform) |
| --- | --- |
| INT → DINT | Sign-extended; value preserved |
| DINT → INT (value fits) | Value preserved |
| DINT → INT (value too large) | [Inference] Often only the low-order 16 bits are kept; some platforms clamp or set an overflow flag instead. Verify on your controller. |
| REAL → INT | Converted with rounding (rounding rule is platform-dependent; verify) |
| INT → REAL | Value preserved (exact for the INT range) |

**Worked example of narrowing.** Moving the DINT value 70000 into an INT on a platform that keeps the low 16 bits:

$$\text{Result} = 70000 \bmod 2^{16} = 70000 - 65536 = 4464$$

In hexadecimal, $70000 = \text{16\#00011170}$, and the low 16 bits are $\text{16\#1170} = 4464$. The upper word is silently lost, which is why range checks matter before narrowing moves.

#### Siemens MOVE Specifics

- `MOVE` has an `EN` input and `ENO` output in ladder and function block diagram (FBD). `ENO` indicates success.
- Multiple outputs can be added so a single source writes to several destinations in one instruction.
- Whole structures or arrays of **identical** type can be moved with a single `MOVE` or an `:=` assignment in SCL.

**Key Points**

- A move transfers a value, not a reference; later changes to the source do not affect the destination.
- Without a one-shot, a move re-executes every scan and can overwrite values written elsewhere.
- Narrowing conversions (large type to small type) can lose data.

---

### Masked Move Instructions

#### Prerequisite: Bitwise AND, OR, NOT

- AND ($\land$) keeps a bit only if both inputs are 1.
- OR ($\lor$) produces 1 if either input is 1.
- NOT ($\lnot$) inverts a bit.

#### Behavior

A **masked move** (Allen-Bradley `MVM`) copies only the bits of the source selected by a **mask**. Bits where the mask is 1 come from the source, and bits where the mask is 0 keep the old destination value:

$$\text{Dest}_{new} = (\text{Source} \land \text{Mask}) \lor (\text{Dest}_{old} \land \lnot\text{Mask})$$

#### Worked Example

Source = `16#AAAA`, Mask = `16#00FF`, Dest (old) = `16#1234`:

1. $\text{Source} \land \text{Mask} = \text{16\#00AA}$
2. $\text{Dest}_{old} \land \lnot\text{Mask} = \text{16\#1234} \land \text{16\#FF00} = \text{16\#1200}$
3. $\text{Dest}_{new} = \text{16\#00AA} \lor \text{16\#1200} = \text{16\#12AA}$

**Output**

| Quantity | Hex value |
| --- | --- |
| Source | `AAAA` |
| Mask | `00FF` |
| Dest before | `1234` |
| Dest after | `12AA` |

#### Platforms Without a Dedicated Masked Move

Use the three-step AND/OR pattern in structured text:

```iecst
Dest := (Source AND Mask) OR (Dest AND NOT Mask);
```

On Siemens S7-1200/1500 with optimized data blocks, **slice access** (for example `MyWord.%X0` for a bit, `MyDWord.%B0` for a byte) lets you move parts of a larger word without explicit masks.

---

### Copy (Block Move) Instructions

#### Purpose and Behavior

A **copy** instruction transfers a **block** of consecutive memory. Unlike a move, it is typically a raw memory transfer of bits, with **no value conversion**. The `Length` operand sets how much is copied.

#### Typical Syntax by Platform

| Platform | Instruction | Operands | Length unit |
| --- | --- | --- | --- |
| Allen-Bradley Logix | `COP` | Source, Dest, Length | Elements of the **destination** type |
| Allen-Bradley Logix | `CPS` | Source, Dest, Length | Same as COP, but synchronous (see below) |
| Allen-Bradley SLC / PLC-5 | `COP` | `#N7:0`, `#N7:10`, Length | 16-bit words |
| Siemens S7-1200/1500 | `MOVE_BLK` | IN, COUNT, OUT | Elements |
| Siemens S7-1200/1500 | `UMOVE_BLK` | IN, COUNT, OUT | Elements (uninterruptible) |
| Siemens S7-300/400 | `BLKMOV` (SFC20) | SRCBLK, DSTBLK, RET_VAL | Size of source area |
| IEC 61131-3 (ST) | Array assignment `Dst := Src;` | Same array type required | Whole array |
| CODESYS / TwinCAT | `MEMCPY` | Destination address, source address, byte count | Bytes |
| Mitsubishi | `BMOV` | S, D, n | Words |
| Omron | `XFER` | N, S, D | Words |

#### Ladder Pattern (Rockwell-style)

```text
|--[ XIC Load_Recipe ]--[ ONS Load_OSR ]--[ COP  Source: Recipe_Table[0]   Dest: Active_Recipe   Length: 1 ]--|
```

Here `Recipe_Table` is an array of a user-defined structure (UDT), and `Active_Recipe` is one element of that structure type. Length 1 copies one whole structure.

#### Structured Text Examples

Siemens SCL:

```iecst
MOVE_BLK(IN := "DataDB".Source[0],
         COUNT := 10,
         OUT => "DataDB".Dest[0]);
```

CODESYS or TwinCAT (library function names and placement can vary by version):

```iecst
MEMCPY(destAddr := ADR(Dst), srcAddr := ADR(Src), n := SIZEOF(Src));
```

Same-type arrays (IEC 61131-3):

```iecst
Dst := Src;   // both declared as ARRAY[0..9] OF INT
```

#### Why Copy Does Not Convert

Because COP is a raw bit transfer, the meaning of bits depends on the destination type.

**Example (Logix-style behavior).** The REAL value `1.0` has the IEEE 754 bit pattern `16#3F800000`.

| Instruction | Source (REAL) | Destination (DINT) result |
| --- | --- | --- |
| `MOV` | 1.0 | `1` (value converted) |
| `COP`, Length = 1 | 1.0 | `1065353216` (raw bits reinterpreted) |

$$\text{16\#3F800000} = 1065353216$$

#### Length Calculation Across Different Element Sizes

The number of bytes moved is:

$$\text{bytes} = \text{Length} \times \text{sizeof(Dest element)}$$

If you copy 10 DINT elements (40 bytes) into an INT array on a platform where Length counts destination elements, you need $\text{Length} = 40 / 2 = 20$.

#### Byte and Word Order

When copying between element sizes, **endianness** (the order in which bytes or words are stored) matters.

- Logix controllers are little-endian: the least significant byte or word is at the lowest address.
- Siemens S7 controllers store data big-endian: the most significant byte is first.
- For Mitsubishi and Omron 32-bit values spanning two 16-bit registers, the documented convention is typically that the low-order word occupies the lower register address (verify for your series).

**Worked example (little-endian).** Copy an `INT[2]` array holding `W0 = 1` and `W1 = 2` into one DINT with a raw copy:

$$D = W_1 \cdot 65536 + W_0 = 2 \cdot 65536 + 1 = 131073$$

On a big-endian platform with a similar raw copy of bytes, the result differs, so never assume a cross-size copy is portable between vendors.

#### Overlap Between Source and Destination

If the source and destination ranges overlap, a simple forward copy can overwrite source elements before they are read.

- [Unverified] Behavior of COP with overlapping ranges is not guaranteed on every platform; consult the instruction reference.
- General principle: C-style `memcpy` leaves overlap undefined, while `memmove` handles it correctly. TwinCAT provides both `MEMCPY` and `MEMMOVE`.
- Safest approach: avoid overlap, or use a loop with a defined direction.

#### Atomicity and Interruptions (Data Coherence)

A copy of a large block takes time. If a higher-priority task (for example a periodic or interrupt task) preempts the copy, another task may read a half-updated block, a problem called **tearing**.

| Platform | Interruptible | Uninterruptible |
| --- | --- | --- |
| Logix | `COP` | `CPS` (synchronous copy) |
| Siemens S7-1200/1500 | `MOVE_BLK` | `UMOVE_BLK` |

Uninterruptible variants protect data coherence but delay interrupt response for the duration of the copy. Use them only for blocks small enough that the added latency is acceptable.

**Key Points**

- Copy is for blocks and usually bit-exact; move is for values and usually converts.
- The Length unit differs between platforms (elements, words, or bytes).
- Cross-size copies depend on byte order and are not portable across vendors.
- Use the uninterruptible variant when another task reads the same block.

---

### Fill Instructions

#### Purpose and Behavior

A **fill** instruction writes one source value into every element of a destination range. It is the standard way to clear or preset arrays.

#### Typical Syntax by Platform

| Platform | Instruction | Operands |
| --- | --- | --- |
| Allen-Bradley Logix | `FLL` | Source, Dest, Length |
| Allen-Bradley SLC / PLC-5 | `FLL` | Source, `#N7:0`, Length (words) |
| Siemens S7-1200/1500 | `FILL_BLK` | IN, COUNT, OUT |
| Siemens S7-1200/1500 | `UFILL_BLK` | IN, COUNT, OUT (uninterruptible) |
| Siemens S7-300/400 | `FILL` (SFC21) | BVAL, RET_VAL, BLK |
| CODESYS / TwinCAT | `MEMSET` | Destination address, fill byte, byte count |
| Mitsubishi | `FMOV` | S, D, n |
| Omron | `BSET` | S, St, E (start to end address) |
| Any IEC platform | `FOR` loop | Assign value in each iteration |

#### Ladder Pattern

```text
|--[ XIC Clear_Buffer_PB ]--[ ONS Clear_OSR ]--[ FLL  Source: 0   Dest: Sample_Buffer[0]   Length: 100 ]--|
```

#### Structured Text Examples

Siemens SCL:

```iecst
FILL_BLK(IN := 0, COUNT := 100, OUT => "DataDB".Sample_Buffer[0]);
```

Portable loop form:

```iecst
FOR i := 0 TO 99 DO
    Sample_Buffer[i] := 0;
END_FOR;
```

Mitsubishi and Omron examples (instruction notation):

```text
FMOV  K0  D100  K10         (fill D100 to D109 with 0)
BSET  #0000  D100  D109     (fill D100 to D109 with 0)
```

#### Fill Value Choices

| Fill value | Purpose |
| --- | --- |
| `0` | Clear data, reset counters, initialize numeric buffers |
| `-1` | Mark entries as "empty" or "invalid" when 0 is a legitimate value |
| A default setpoint | Preload a table with defaults |

**Important:** `MEMSET`-style fills write a single **byte** pattern. Filling an INT array with `16#01` bytes yields `16#0101` (257) per element, not 1. Use value-based fills (`FLL`, `FILL_BLK`) when you need an exact numeric value.

#### Fill and Type Conversion

Unlike a raw copy, a value-based fill typically converts the source to the destination element type. For example, filling a REAL array with the INT value `5` results in `5.0` in each element. [Inference] This is based on commonly documented behavior; confirm for your platform and version.

**Key Points**

- A fill takes one source value and one destination range.
- Choose a Length that matches the destination array size exactly.
- Beware of byte-oriented fills (`MEMSET`) when the element is wider than one byte.

---

### Choosing the Right Instruction

```mermaid
flowchart TD
    A["Need to transfer data"] --> B{"How many destination elements?"}
    B -->|"One"| C{"Update all bits?"}
    C -->|"Yes"| D["MOV / MOVE / :="]
    C -->|"Only selected bits"| E["MVM or AND-OR with mask"]
    B -->|"Many"| F{"Same value for all?"}
    F -->|"Yes"| G["FLL / FILL_BLK / FMOV / BSET"]
    F -->|"No, a block of values"| H{"Same type and layout?"}
    H -->|"Yes"| I{"Read by another task?"}
    I -->|"Yes"| J["CPS / UMOVE_BLK"]
    I -->|"No"| K["COP / MOVE_BLK / BMOV / XFER"]
    H -->|"No, conversion needed"| L["Loop of MOV or MOVE"]
```

---

### Execution Control and Safe Usage

#### Level Versus Edge Execution

| Approach | Behavior | When to use |
| --- | --- | --- |
| Unconditioned or level-conditioned | Executes every scan while true | Continuous data mapping (for example mirroring an HMI tag to a display tag) |
| One-shot (`ONS`, `OSR`, `R_TRIG`, `P` suffix) | Executes once per false-to-true transition | Operator commands, recipe loads, initialization, "Apply" buttons |

Mitsubishi instructions have pulse variants with a `P` suffix (for example `MOVP`, `BMOVP`) that execute only on the rising edge of the enabling condition.

#### First-Scan Initialization

Initialize arrays and defaults once when the controller starts:

- Allen-Bradley: the first-scan system bit (`S:FS` in SLC; `S:FS` or `FirstScan` in Logix status words) enables a `FLL` or `COP` one time.
- Siemens: place initialization in the startup organization block (OB100).
- IEC: use a `FirstScan` Boolean that is set to FALSE after the first cycle.

#### Multiple Writers (Last Writer Wins)

If two rungs or code blocks write the same destination, whichever executes later in the scan determines the final value, and the earlier write is invisible to the rest of the program. Keep a **single owner** for each destination tag.

#### Moving into Outputs

Writing a whole word to an output image can override bit-level logic that controls individual outputs. Prefer bit-level control for physical outputs and document any word-level writes clearly.

#### Array Bounds

An index that exceeds the array size can cause a controller fault or an overwrite of neighboring memory.

- Logix raises a major fault when an array subscript is out of range (commonly reported as "array subscript too large").
- Siemens optimized blocks check bounds and can signal a programming error event.

Always limit variable indices before use:

```iecst
Index := LIMIT(MN := 0, IN := Index, MX := 99);
Buffer[Index] := New_Sample;
```

---

### Worked Examples

#### Example 1: Operator Setpoint with Range Check

**Goal:** Transfer an HMI setpoint to the active setpoint only on command, and only if it is in range.

```iecst
IF Apply_PB_Rising THEN
    IF (HMI_Setpoint >= 0) AND (HMI_Setpoint <= 1000) THEN
        Active_Setpoint := HMI_Setpoint;
        Setpoint_Rejected := FALSE;
    ELSE
        Setpoint_Rejected := TRUE;
    END_IF;
END_IF;
```

**Output** (HMI_Setpoint = 1200, Active_Setpoint = 500)

| Tag | Value after execution |
| --- | --- |
| `Active_Setpoint` | 500 (unchanged) |
| `Setpoint_Rejected` | TRUE |

#### Example 2: Recipe Load with Structure Copy

**Goal:** Copy recipe number `n` from a table into the working recipe.

```iecst
// Recipe_Table : ARRAY[0..19] OF Recipe_UDT
// Active_Recipe : Recipe_UDT
IF Load_Recipe_Rising THEN
    IF (Recipe_Number >= 0) AND (Recipe_Number <= 19) THEN
        Active_Recipe := Recipe_Table[Recipe_Number];
    END_IF;
END_IF;
```

In Rockwell ladder, the same transfer is a `COP` with Source `Recipe_Table[Recipe_Number]`, Dest `Active_Recipe`, and Length `1`. The structure must be the same UDT on both sides for the raw copy to be meaningful.

#### Example 3: Clearing a Data Log

```iecst
IF Clear_Log_Rising THEN
    FILL_BLK(IN := 0, COUNT := 500, OUT => "LogDB".Samples[0]);
    "LogDB".Count := 0;
END_IF;
```

#### Example 4: Updating Only the Low Byte of a Control Word

**Goal:** Replace the low 8 bits of `Control_Word` with `New_Command` while preserving the high 8 bits.

```iecst
Control_Word := (New_Command AND 16#00FF) OR (Control_Word AND 16#FF00);
```

**Output**

| Quantity | Hex value |
| --- | --- |
| `New_Command` | `00A5` |
| `Control_Word` before | `3C7E` |
| `Control_Word` after | `3CA5` |

#### Example 5: Shifting a History Buffer Safely

**Goal:** Insert a new sample at index 0 and shift older samples toward higher indices.

A copy with overlapping ranges can be unreliable, so use a loop that works from the end toward the front:

```iecst
FOR i := 99 TO 1 BY -1 DO
    History[i] := History[i - 1];
END_FOR;
History[0] := New_Sample;
```

Starting from the end ensures no element is overwritten before it has been read.

---

### Common Mistakes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Destination value keeps reverting | Another rung or program section writes the same tag | Find all writers; assign one owner |
| Destination changes unexpectedly every scan | Move executes continuously | Add a one-shot or condition |
| Values are garbage after a block copy | Source and destination types differ (raw copy reinterpreted bits) | Match types, or use a loop of value moves |
| Only part of an array was copied | Length counted in wrong units | Recompute Length in the platform's unit (elements, words, or bytes) |
| Copy overwrote neighboring data | Length too large for the destination | Use `SIZEOF`-based or constant-checked Length |
| Controller faults on copy or fill | Index or range exceeds array bounds | Clamp indices; verify array dimensions |
| Fill produced 257 instead of 1 | Byte-wise `MEMSET` on 16-bit elements | Use a value-based fill |
| Narrowing move gave a wrong value | DINT-to-INT overflow | Range-check before the move, or use a wider destination |
| Another task sees inconsistent data | Interrupt occurred mid-copy | Use `CPS` or `UMOVE_BLK`, or use handshake flags |
| Cross-vendor data transfer is scrambled | Byte or word order differs | Use explicit conversion functions or documented byte-swap logic |

---

### Verification and Testing Practices

1. **Watch the source and destination** in the online monitor before and after triggering the instruction.
2. **Test boundary conditions**: first element, last element, and Length of 1.
3. **Test out-of-range inputs** to confirm that guards prevent faults.
4. **Verify cross-size or cross-vendor copies** with a known test pattern (for example `16#0102`) and inspect the resulting bytes.
5. **Compare after copy** for critical data: loop through elements and compare source to destination, flagging any mismatch.
6. **Check status flags and `ENO`** where the platform provides them (for example Siemens `ENO`, or `RET_VAL` of system functions).

---

### Vendor Quick Reference

| Function | Logix | SLC / PLC-5 | Siemens S7-1200/1500 | Mitsubishi | Omron | IEC ST / CODESYS |
| --- | --- | --- | --- | --- | --- | --- |
| Single move | `MOV` | `MOV` | `MOVE` | `MOV` / `DMOV` | `MOV` / `MOVL` | `:=` |
| Masked move | `MVM` | `MVM` | Slice access or AND/OR | AND/OR logic | AND/OR logic | AND/OR |
| Block copy | `COP` / `CPS` | `COP` | `MOVE_BLK` / `UMOVE_BLK` | `BMOV` | `XFER` | Array `:=`, `MEMCPY` |
| Fill | `FLL` | `FLL` | `FILL_BLK` / `UFILL_BLK` | `FMOV` | `BSET` | `FOR` loop, `MEMSET` |

---

### Review Checkpoints

**Checkpoint 2: Concept check.** Try to answer before reading the answers.

1. What is the difference between `MOV` and `COP` when moving a REAL into a DINT?
2. A rung with an unconditioned `FLL` clears an array. Why might the array never hold data written by another rung?
3. You must copy 25 DINT elements into an INT array. On a platform where Length counts destination elements, what Length do you use?
4. Why can `FILL_BLK` with value 1 be safe but `MEMSET` with fill byte 1 on an INT array be wrong?
5. Compute `Dest_new` for Source = `16#F0F0`, Mask = `16#0FF0`, Dest_old = `16#1111`.

**Answers**

1. `MOV` converts the value (1.0 becomes 1), while `COP` reinterprets the raw bits (1.0 becomes 1065353216).
2. The fill executes every scan and erases the data right after it is written, and the later writer in scan order determines the final value. Use a one-shot.
3. $25 \times 2 = 50$ elements.
4. `FILL_BLK` writes the numeric value 1 to each element, while `MEMSET` writes the byte `16#01` into every byte, producing `16#0101` = 257 in each INT.
5. $\text{Source} \land \text{Mask} = \text{16\#00F0}$; $\text{Dest}_{old} \land \lnot\text{Mask} = \text{16\#1111} \land \text{16\#F00F} = \text{16\#1001}$; result $= \text{16\#00F0} \lor \text{16\#1001} = \text{16\#10F1}$.

---

**Conclusion**

Move instructions transfer single values with type conversion, masked moves update selected bits, copy instructions transfer raw blocks, and fill instructions replicate a value across a range. Reliable use depends on four habits: control execution with one-shots, match data types and lengths, avoid multiple writers to one destination, and use uninterruptible variants when another task reads the same data.

**Next Steps**

- Indirect addressing and array indexing in data manipulation
- Data type conversion instructions (integer, REAL, BCD)
- Shift registers, FIFO, and LIFO stack instructions
- Bitwise logical instructions (AND, OR, XOR, NOT)
- User-defined data types (UDTs) and structured data handling
- Byte swapping and endianness in communication data exchange
- Interrupt-safe data exchange between tasks
- Compare and limit instructions for validating data before transfer
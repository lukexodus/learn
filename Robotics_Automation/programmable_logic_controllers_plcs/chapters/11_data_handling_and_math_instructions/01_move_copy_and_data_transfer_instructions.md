## Move, Copy, and Data Transfer Instructions


**Data transfer instructions** move values between memory locations in a PLC: from a constant to a variable, from one variable to another, from an input image to working memory, from a source array to a destination array, or from one data type to another. They are the most frequently used non-Boolean instructions in PLC programming, and nearly every recipe, scaling, buffering, communication, and HMI function depends on them.

Standard IEC 61131-3 expresses simple transfers with the assignment operator `:=` in Structured Text, and with the `MOVE` function (or an assignment box) in Ladder Diagram and Function Block Diagram. Vendor instruction sets add specialized forms:

| Vendor | Common instructions |
| --- | --- |
| IEC 61131-3 | `:=` assignment, `MOVE`, type conversion functions (`INT_TO_REAL`, etc.), `SEL`, `MUX` |
| Rockwell (Studio 5000) | `MOV`, `MVM` (masked move), `COP` (copy), `CPS` (synchronous copy), `FLL` (fill), `CLR`, `SWPB` (swap byte) |
| Siemens (TIA Portal) | `MOVE`, `MOVE_BLK`, `UMOVE_BLK`, `MOVE_BLK_VARIANT`, `FILL_BLK`, `UFILL_BLK`, `BLKMOV`, `SWAP`, `Serialize`/`Deserialize` |
| Siemens (STL) | `L` (load) and `T` (transfer) through the accumulator |
| Mitsubishi | `MOV`, `DMOV`, `BMOV`, `FMOV`, `XCH` |
| Omron | `MOV`, `MOVL`, `XFER`, `BSET`, `XCHG` |

**Important note:** Instruction names, operand rules, data-type handling, behavior on mismatched types, and atomicity guarantees differ between vendors, so behavior may vary by vendor, runtime, and firmware. Verify against the documentation of the target platform.

### Memory and Data Type Fundamentals

Correct data transfer depends on understanding how data is stored.

| Type | Size | Range (typical) |
| --- | --- | --- |
| `BOOL` | 1 bit | 0 or 1 |
| `BYTE` | 8 bits | 0 to 255 |
| `WORD` | 16 bits | 0 to 65535 (bit string) |
| `DWORD` | 32 bits | 0 to $2^{32}-1$ (bit string) |
| `SINT` / `USINT` | 8 bits | -128 to 127 / 0 to 255 |
| `INT` / `UINT` | 16 bits | -32768 to 32767 / 0 to 65535 |
| `DINT` / `UDINT` | 32 bits | $-2^{31}$ to $2^{31}-1$ / 0 to $2^{32}-1$ |
| `LINT` / `ULINT` | 64 bits | $-2^{63}$ to $2^{63}-1$ / 0 to $2^{64}-1$ |
| `REAL` | 32 bits | IEEE 754 single precision |
| `LREAL` | 64 bits | IEEE 754 double precision |
| `TIME` | Implementation-dependent | Duration (often 32-bit milliseconds) |
| `STRING` | Variable | Character sequence, with a declared maximum length |

**Key Points**

- The representable range of a signed integer of $n$ bits is $-2^{n-1}$ to $2^{n-1}-1$.
- A `MOVE` copies a **value** when source and destination types match. When they differ, the result depends on the platform's implicit conversion rules, and strict IEC compilers reject the assignment without an explicit conversion function.
- Bit-string types (`BYTE`, `WORD`, `DWORD`) carry no numeric meaning in the standard, only bit patterns, so moving them into numeric types requires explicit conversion.

### Basic Move (MOVE / MOV / Assignment)

A basic move copies the source value into the destination:

$$Dest \leftarrow Source$$

The source is unchanged. The destination is overwritten completely.

#### Structured Text



```
VAR
    Setpoint_Cmd : INT;
    Setpoint_Act : INT;
    Tank_Name    : STRING[20];
    Run_Hours    : DINT;
END_VAR

Setpoint_Act := Setpoint_Cmd;        (* variable to variable *)
Setpoint_Cmd := 500;                 (* constant to variable *)
Tank_Name    := 'Tank 3';            (* string constant *)
Run_Hours    := 0;                   (* clear a value *)
```

#### Ladder Representation (Text Form)



```
|--[ Load_Recipe ]--------[ MOVE  IN:=Recipe_Temp  OUT:=Temp_SP ]--|
```

In IEC Ladder, `MOVE` has an enable input `EN` and an enable output `ENO`, and the move executes only while `EN` is TRUE. Whether the move executes **every scan** or **once on a rising edge** depends on how the rung is written, which is a frequent source of unintended behavior (see the one-shot section below).

#### Rockwell MOV

| Element | Description |
| --- | --- |
| Source | Value or tag to copy |
| Destination | Tag receiving the value |

`MOV` executes every scan while the rung is true. If source and destination types differ, Rockwell converts the value, with behavior such as truncation, rounding, or overflow that depends on the type pair; the math status flags can be set on overflow [Unverified: exact conversion and flag behavior varies by controller family and software version].

#### Siemens Classic STL Load and Transfer

Classic STL moves data through accumulator 1:



```
      L    IW0            // load input word into ACCU1
      T    MW10           // transfer ACCU1 to memory word
      L    100
      T    DB1.DBW4       // constant to data block word
```

`L` loads the source into ACCU1 (shifting the previous ACCU1 into ACCU2), and `T` writes ACCU1 to the destination. `T` does not modify ACCU1.



```
===MERMAID_DIAGRAM===
flowchart LR
    A[Source: constant, tag, or I/O] --> B[Data transfer instruction]
    B --> C{Types match?}
    C -- Yes --> D[Direct value copy]
    C -- No --> E[Conversion: implicit or explicit]
    E --> D
    D --> F[Destination overwritten]
```

### Execution Control: Continuous Versus One-Shot Moves

A move on a rung that stays TRUE executes on **every scan**. For most cases this is harmless, but it becomes a problem when:

- Another routine, an HMI, or a communication partner also writes the destination (the move overwrites their value each scan).
- The move copies large blocks, consuming scan time.
- The destination must retain a value that operators edit.

Use an edge detector to execute once per event:



```
Load_Edge(CLK := Load_Recipe_PB);

IF Load_Edge.Q THEN
    Active_Recipe := Recipe_Table[Recipe_Select];
END_IF;
```

Without the edge, `Active_Recipe` is overwritten every scan while the button is held, and any operator edits made to `Active_Recipe` are lost within one scan.

### Type Conversion During Transfer

#### Explicit Conversion Functions (IEC)

| Conversion | Function | Notes |
| --- | --- | --- |
| `INT` to `REAL` | `INT_TO_REAL` | Exact for values within the 24-bit mantissa |
| `REAL` to `INT` | `REAL_TO_INT` | Rounds to nearest in the IEC standard; out-of-range behavior is implementation-defined |
| `DINT` to `INT` | `DINT_TO_INT` | Values outside the `INT` range are undefined in the standard |
| `WORD` to `INT` | `WORD_TO_INT` | Reinterprets the bit pattern |
| `INT` to `STRING` | `INT_TO_STRING` | Formatting varies by vendor |
| `BYTE` to `BOOL` array | Bit access (`Byte.0` to `Byte.7`) or unpacking loop | Syntax varies |



```
Level_Real := INT_TO_REAL(Raw_Level);
Rounded    := REAL_TO_INT(Level_Real);
Count_16   := DINT_TO_INT(Count_32);     (* danger: possible overflow *)
```

**Truncation and rounding.** Converting `REAL` to an integer can round, truncate, or saturate depending on the platform:

- Standard IEC: `REAL_TO_INT` rounds to the nearest integer (with ties handled by implementation-specific rules) [Unverified: tie rounding rule varies].
- Some platforms provide separate `TRUNC`, `FLOOR`, and `CEIL` functions.

**Narrowing conversions** (larger to smaller type) can lose data. A safe form checks the range first:



```
IF (Big_Value >= -32768) AND (Big_Value <= 32767) THEN
    Small_Value := DINT_TO_INT(Big_Value);
    Conv_OK := TRUE;
ELSE
    Small_Value := 0;               (* or saturate *)
    Conv_OK := FALSE;
END_IF;
```

**Precision loss.** A 32-bit `REAL` has a 24-bit significand, so integers above $2^{24} = 16{,}777{,}216$ may not be represented exactly. Use `LREAL` for large integers or precise totals.

$$|x| > 2^{24} \Rightarrow \text{some integers not exactly representable in REAL}$$

### Masked Moves

A masked move transfers only selected bits and leaves the others in the destination unchanged:

$$Dest_{new} = (Dest_{old} \wedge \overline{Mask}) \vee (Source \wedge Mask)$$

Rockwell provides `MVM` (Masked Move). In Structured Text the same operation is written explicitly:



```
Control_Word := (Control_Word AND NOT Mask_Word) OR (New_Bits AND Mask_Word);
```

**Example.** Update bits 0 to 3 of a control word without disturbing bits 4 to 15:

| Item | Binary |
| --- | --- |
| `Control_Word` (old) | `1010 1100 0011 0101` |
| `Mask_Word` | `0000 0000 0000 1111` |
| `New_Bits` | `0000 0000 0000 1001` |
| `Control_Word` (new) | `1010 1100 0011 1001` |

Masked moves are essential when several functions share one word of packed bits (for example a drive control word).

### Block Copy (COP, BLKMOV, BMOV, MOVE_BLK)

Block instructions copy multiple consecutive elements in one operation:

$$Dest[i] \leftarrow Source[i] \quad \text{for } i = 0 \ldots N-1$$

#### Structured Text with Arrays



```
VAR
    Source_Arr : ARRAY[0..9] OF INT;
    Dest_Arr   : ARRAY[0..9] OF INT;
    i          : INT;
END_VAR

(* Element-by-element copy, portable *)
FOR i := 0 TO 9 DO
    Dest_Arr[i] := Source_Arr[i];
END_FOR;

(* Whole-array assignment, where supported *)
Dest_Arr := Source_Arr;
```

Whole-array assignment requires identical array types and sizes on most platforms [Unverified: rules vary by compiler].

#### Rockwell COP and CPS

| Instruction | Behavior |
| --- | --- |
| `COP` | Copies a specified length from the source to the destination; the copy can be interrupted by a higher-priority task partway through |
| `CPS` | Synchronous copy; the copy is not interrupted by other tasks, so the destination is consistent, at the cost of additional interrupt latency |

`COP` length is measured in elements of the **destination** type, and `COP` between different data types copies raw bytes without conversion. This is a common source of errors: copying a `REAL` array into a `DINT` array reinterprets the bit patterns rather than converting values [Unverified: verify byte-level semantics for the target controller].



```
|--[ Copy_Cmd ]--[ COP  Source:=Recipe_Table[3]  Dest:=Active_Recipe  Length:=1 ]--|
```

#### Siemens Block Move

| Instruction | Notes |
| --- | --- |
| `MOVE_BLK` | Interruptible block move between arrays (S7-1200/1500) |
| `UMOVE_BLK` | Uninterruptible block move; keeps the data consistent but increases interrupt latency |
| `MOVE_BLK_VARIANT` | Moves blocks of `VARIANT`-typed operands |
| `BLKMOV` (classic) | Moves a memory area, with source and destination given as `ANY` pointers |

Availability and exact parameter names depend on the CPU family and TIA Portal version [Unverified].

#### Overlapping Source and Destination

If the source and destination ranges overlap in the same array, a naive forward copy can overwrite source elements before reading them. To shift array contents:

- Shifting toward **higher** indexes: copy from the highest index downward.
- Shifting toward **lower** indexes: copy from the lowest index upward.



```
(* Shift array up by one position: [0..8] -> [1..9] *)
FOR i := 9 TO 1 BY -1 DO
    Buffer[i] := Buffer[i - 1];
END_FOR;
Buffer[0] := New_Sample;
```

Block-copy instructions may or may not handle overlap safely, so test or avoid overlapping ranges [Unverified: behavior varies by instruction and vendor].

### Fill Instructions (FLL, FMOV, FILL_BLK)

A fill writes one value repeatedly across a destination range:

$$Dest[i] \leftarrow Value \quad \text{for } i = 0 \ldots N-1$$



```
(* Portable fill *)
FOR i := 0 TO 99 DO
    Data_Log[i] := 0;
END_FOR;
```

Rockwell `FLL` fills an array with a single source value. Siemens provides `FILL_BLK` and `UFILL_BLK`. Fills are used to clear buffers, initialize arrays at start-up, and reset recipe tables.

### Structure and User-Defined Type Copies

Transferring a whole structure copies all its members in one statement, provided source and destination are the **same type**:



```
TYPE Recipe_T :
STRUCT
    Name      : STRING[20];
    Target_A  : REAL;
    Temp_SP   : REAL;
    Hold_Time : TIME;
END_STRUCT
END_TYPE

VAR
    Recipes : ARRAY[1..20] OF Recipe_T;
    Active  : Recipe_T;
END_VAR

Active := Recipes[Recipe_Select];     (* copies every member *)
```

The alternative is to copy members individually, which is verbose but tolerates differing types. Copying a structure while another task or an HMI is reading it can yield an inconsistent snapshot unless the copy is atomic or protected (see the consistency section below).

### String Transfers

| Operation | Typical function |
| --- | --- |
| Assignment | `Dest := Source;` (truncates if the destination is shorter) |
| Concatenate | `CONCAT(IN1, IN2)` |
| Substring | `LEFT`, `RIGHT`, `MID` |
| Length | `LEN` |
| Insert, delete, replace | `INSERT`, `DELETE`, `REPLACE` |

**Key Points**

- Assigning a longer string to a shorter declared string truncates silently on many platforms.
- Strings carry a length field and a character buffer, so copying strings with a raw byte block copy may copy the length bytes inconsistently [Unverified: string layout varies by vendor].
- Character encoding (ASCII versus UTF-16 `WSTRING`) must match between source and destination.

### Byte Order, Word Order, and Swapping

Data exchanged with other devices (drives, meters, other PLCs, Modbus devices) often has a different byte or word order from the PLC's native format.

| Term | Meaning |
| --- | --- |
| Big-endian | Most significant byte first (used by Siemens S7 and many industrial protocols) |
| Little-endian | Least significant byte first (used by Rockwell Logix and most PC processors) |
| Word swap | Exchange of the two 16-bit halves of a 32-bit value |
| Byte swap | Exchange of the two bytes within a 16-bit word |

Example: the 32-bit value `16#12345678` stored in different orders:

| Order | Byte sequence |
| --- | --- |
| Big-endian | `12 34 56 78` |
| Little-endian | `78 56 34 12` |
| Big-endian bytes, swapped words | `56 78 12 34` |

Swap instructions include Rockwell `SWPB` and Siemens `SWAP`. A portable Structured Text byte swap on a `WORD`:



```
Swapped := SHL(Word_In, 8) OR SHR(Word_In, 8);
```

The exact behavior of `SHL` and `SHR` on 16-bit operands (whether bits shift out of the word cleanly) depends on the platform [Unverified: confirm width handling].

A word swap on a `DWORD`:



```
Swapped_D := SHL(DWord_In, 16) OR SHR(DWord_In, 16);
```

**Floating-point over Modbus.** A 32-bit `REAL` transmitted as two 16-bit registers must be reassembled using the device's documented word order. Reassembly often needs a pointer, union, or vendor function to reinterpret the `DWORD` bit pattern as `REAL` (for example `DWORD_TO_REAL` as bit reinterpretation on some platforms, or a numeric conversion on others). Confusing reinterpretation with numeric conversion yields a wrong value with no error [Unverified: behavior of `DWORD_TO_REAL` varies by platform].

### Bit-Level Transfers

| Task | Approach |
| --- | --- |
| Copy one bit | `Dest_Bit := Source_Bit;` |
| Extract a bit from a word | `Bit := Word.5;` or `(Word AND 16#0020) <> 0` |
| Pack booleans into a word | `Word := Word OR SHL(BOOL_TO_WORD(Bit), n);` |
| Unpack a word into booleans | Loop with mask and shift |



```
(* Unpack a status word into 16 BOOL flags *)
FOR i := 0 TO 15 DO
    Flags[i] := (Status_Word AND SHL(WORD#1, i)) <> 0;
END_FOR;
```

Bit-access syntax (`Word.5`, `Word[5]`, `%IX`, `%MW0.5`) is vendor-specific.

### Indirect and Indexed Transfers

Array indexing selects the source or destination at runtime:



```
Active_Temp := Temp_Table[Zone_Index];
Temp_Table[Zone_Index] := New_Temp;
```

**Index bounds must be validated**, since an out-of-range index reads or writes memory outside the array on some platforms, or triggers a major fault on others:



```
IF (Zone_Index >= 0) AND (Zone_Index <= 9) THEN
    Active_Temp := Temp_Table[Zone_Index];
ELSE
    Active_Temp := 0.0;
    Index_Fault := TRUE;
END_IF;
```

Rockwell indexed addressing (`Array[Index]`) that goes out of range can set a major fault in the controller [Unverified: behavior varies by controller and configuration]. Siemens classic register-indirect addressing (`AR1`, `AR2`) and pointer-based access bypass symbolic checking and carry a higher risk of writing to the wrong location.

### Selecting Data: SEL, MUX, LIMIT, and CASE

IEC selection functions transfer one of several values based on a condition:

| Function | Behavior |
| --- | --- |
| `SEL(G, IN0, IN1)` | Returns `IN0` if `G` is FALSE, `IN1` if TRUE |
| `MUX(K, IN0, IN1, ...)` | Returns the input selected by integer `K` |
| `LIMIT(MN, IN, MX)` | Clamps `IN` to the range `MN` to `MX` |
| `MAX`, `MIN` | Larger or smaller of the inputs |



```
Speed_SP := SEL(Auto_Mode, Manual_Speed, Auto_Speed);
Chosen   := MUX(Recipe_Select, 10, 20, 30, 40);
Safe_SP  := LIMIT(0.0, Operator_SP, 100.0);
```

Using `LIMIT` when moving an operator-entered setpoint into a control variable is a standard safeguard against out-of-range values.

### Data Consistency and Atomicity

A data transfer is not necessarily **atomic**. A multi-word transfer can be interrupted between words by a higher-priority task, an interrupt, or a communication update, leaving the destination half old and half new.

| Data size | Typical atomicity (varies by platform) |
| --- | --- |
| `BOOL`, `BYTE`, `WORD` | Usually atomic |
| `DWORD`, `DINT`, `REAL` | Often atomic on 32-bit CPUs, not guaranteed everywhere |
| `LREAL`, `LINT` | May not be atomic on 32-bit CPUs |
| Arrays, structures, strings | Generally not atomic |

Consequences and countermeasures:

- A `REAL` or `DINT` read by an HMI or another task **during** a write can produce a corrupted value on non-atomic systems [Unverified: depends on platform].
- Use synchronous or uninterruptible copy instructions (`CPS`, `UMOVE_BLK`) for data shared across tasks, understanding the added interrupt latency.
- Use a **handshake** or **double buffer**: write to a staging buffer, then set a "data valid" flag; the consumer copies only when the flag is set and clears it afterward.
- Copy shared structures into a local variable at one defined point in the scan, and use the local copy for the rest of the scan.



```
===MERMAID_DIAGRAM===
sequenceDiagram
    participant Prod as Producer task
    participant Buf as Staging buffer
    participant Flag as Data valid flag
    participant Cons as Consumer task
    Prod->>Buf: Write complete record
    Prod->>Flag: Set valid = TRUE
    Cons->>Flag: Check valid
    Cons->>Buf: Copy record to local
    Cons->>Flag: Clear valid = FALSE
```

### Process Image and I/O Transfers

PLCs normally copy physical inputs into an **input process image** at the start of the scan and copy the **output process image** to the physical outputs at the end. Moves that read `%I` or write `%Q` addresses operate on this image, not directly on the hardware.

| Access | Effect |
| --- | --- |
| Read from input image | Value is consistent for the entire scan |
| Write to output image | Physical output changes at the end of the scan |
| Direct I/O access (immediate instructions, peripheral addresses such as Siemens `IW0:P`) | Reads or writes the hardware at the moment of execution |

Copying inputs into working variables at one point in the program provides a **consistent snapshot** for the whole scan and simplifies logic that would otherwise see different values in different places if immediate reads were used. Immediate I/O instructions and their names vary by vendor [Unverified].

**Forced I/O.** Forcing overrides values at the process image or hardware level, so a move that reads a forced input sees the forced value, not the real field state.

### Worked Example 1: Recipe Load with One-Shot and Validation

**Requirement:** when the operator presses Load, copy the selected recipe into the active recipe structure, validating the index and limiting the setpoints.



```
VAR
    Recipes       : ARRAY[1..20] OF Recipe_T;
    Active        : Recipe_T;
    Recipe_Select : INT;
    Load_PB       : BOOL;
    Load_Edge     : R_TRIG;
    Recipe_Valid  : BOOL;
    Idle_State    : BOOL;
END_VAR

Load_Edge(CLK := Load_PB);

IF Load_Edge.Q AND Idle_State THEN
    IF (Recipe_Select >= 1) AND (Recipe_Select <= 20) THEN
        Active := Recipes[Recipe_Select];
        Active.Temp_SP := LIMIT(20.0, Active.Temp_SP, 150.0);
        Recipe_Valid := TRUE;
    ELSE
        Recipe_Valid := FALSE;
    END_IF;
END_IF;
```

The load occurs only on the button edge and only when the process is idle, so an in-progress batch cannot have its parameters changed. The active recipe is a **working copy**, so edits to the master table do not affect a running batch.

### Worked Example 2: Rolling Buffer for Trending

**Requirement:** keep the last 10 temperature samples, taking a new sample every second.



```
VAR
    Sample_Tick : TON;
    Tick_Edge   : R_TRIG;
    History     : ARRAY[0..9] OF REAL;
    i           : INT;
    Average     : REAL;
    Sum         : REAL;
END_VAR

Sample_Tick(IN := NOT Sample_Tick.Q, PT := T#1S);
Tick_Edge(CLK := Sample_Tick.Q);

IF Tick_Edge.Q THEN
    FOR i := 9 TO 1 BY -1 DO
        History[i] := History[i - 1];       (* shift older samples up *)
    END_FOR;
    History[0] := Temperature;
END_IF;

Sum := 0.0;
FOR i := 0 TO 9 DO
    Sum := Sum + History[i];
END_FOR;
Average := Sum / 10.0;
```

**Output**

| Second | `History[0]` | `History[1]` | `History[2]` |
| --- | --- | --- | --- |
| 1 | 20.0 | 0.0 | 0.0 |
| 2 | 20.5 | 20.0 | 0.0 |
| 3 | 21.0 | 20.5 | 20.0 |

Shifting from the top index downward avoids overwriting elements before they are copied. A circular buffer with a write index avoids the shift entirely and is cheaper for large buffers.

### Worked Example 3: Scaling Raw Analog Input into Engineering Units

**Requirement:** move a 0 to 27648 raw value (a common analog range) into a 0.0 to 100.0 percent variable.



```
Raw_Clamped := LIMIT(0, Raw_Input, 27648);
Level_Pct   := INT_TO_REAL(Raw_Clamped) * 100.0 / 27648.0;
```

The scaling is:

$$Level_{pct} = \frac{Raw}{27648} \times 100$$

The raw range depends on the analog module and configuration, so confirm it in the hardware documentation [Unverified: 27648 is typical for Siemens 4 to 20 mA / 0 to 10 V modules; other vendors use different ranges]. Convert to `REAL` **before** multiplying to avoid integer overflow and truncation.

### Worked Example 4: Masked Update of a Drive Control Word

**Requirement:** set the "run" and "direction" bits (bits 0 and 1) of a drive control word without disturbing the other bits, which are written elsewhere.



```
Run_Dir_Bits := 16#0000;
IF Run_Cmd THEN Run_Dir_Bits := Run_Dir_Bits OR 16#0001; END_IF;
IF Reverse  THEN Run_Dir_Bits := Run_Dir_Bits OR 16#0002; END_IF;

Drive_Ctrl := (Drive_Ctrl AND NOT 16#0003) OR (Run_Dir_Bits AND 16#0003);
```

Only bits 0 and 1 change. Other functions writing bits 2 to 15 of the same word are unaffected, provided all writers use masked updates within one task, to avoid read-modify-write races between tasks.

### Worked Example 5: Reading a 32-Bit Float from Two Modbus Registers

**Requirement:** a meter provides a `REAL` as two 16-bit registers with word order low-word first.



```
VAR
    Reg_Low   : WORD;
    Reg_High  : WORD;
    Combined  : DWORD;
END_VAR

Combined := SHL(WORD_TO_DWORD(Reg_High), 16) OR WORD_TO_DWORD(Reg_Low);
(* Reinterpret the DWORD bit pattern as REAL using a platform-specific method *)
```

The final reinterpretation step differs by platform: some provide a bit-reinterpreting conversion, others require a union or `MEMCPY`-style block copy of the four bytes into a `REAL` variable [Unverified: verify the reinterpretation method]. Numeric conversion (for example `DWORD_TO_REAL`) may convert the integer value instead, giving a wrong result. Confirm with a known value from the meter.

### Performance Considerations

| Factor | Effect |
| --- | --- |
| Large block copies every scan | Adds scan time proportional to the data size |
| String operations | Slower than numeric moves |
| Uninterruptible copies | Increase interrupt latency for other tasks |
| Loops copying element by element | Slower than a native block instruction on many platforms |
| Indirect addressing | Slightly slower than direct addressing |

Execute large copies only on demand (edge or event triggered) rather than continuously, and use block instructions rather than loops where the platform provides them.

### Retentive Memory and Initial Values

- Variables receive their **initial values** at cold start or download; retentive variables keep their previous values across power cycles if declared retentive.
- A move into a retentive variable persists across power loss, but a move into a non-retentive variable does not.
- Frequent writes to retentive memory that uses flash or EEPROM can wear the storage. Avoid writing retentive data every scan [Unverified: applies to platforms with flash-backed retentive areas].
- After a program download, retentive values may be reinitialized or preserved depending on the download method [Unverified: varies by vendor].

### Design Guidelines

- Match source and destination data types, and use **explicit conversion functions** when they differ.
- Check the range before narrowing conversions, and use `LIMIT` on operator-entered values.
- Execute moves on an **edge or event** when the destination may be written by other logic, an HMI, or a communication partner.
- Use a **working copy** of shared data (recipe, setpoints) rather than referencing the master directly during a process.
- Validate array indexes before use, and provide a defined behavior for out-of-range values.
- Use masked writes for shared bit-packed words, and assign each bit to a single owner where possible.
- Protect data shared between tasks with synchronous copies, handshakes, or double buffering.
- Keep byte and word order conversions in one clearly named function or block, and document the source device's format.
- Give each variable a single writer whenever possible; multiple unconditional moves into one variable produce last-write-wins behavior.
- Use structures and arrays to keep related data together, and copy them as a unit only between identical types.
- Comment the engineering units and scaling of every transferred value.
- Avoid writing retentive or flash-backed memory continuously.

### Common Pitfalls

- **Continuous move overwriting operator edits**: an unconditional `MOVE` re-writes the destination every scan.
- **Implicit narrowing**: moving a `DINT` into an `INT` and losing the high bits.
- **Integer arithmetic before conversion**: scaling in integers, overflowing or truncating, then converting to `REAL`.
- **`COP` versus `MOV` confusion**: block copy between different types copies raw bytes without converting values.
- **Wrong length units**: `COP` length counted in the destination element size, copying too much or too little.
- **Overlapping copies**: source and destination ranges overlapping, corrupting data.
- **Out-of-range index**: a bad array index causing a fault or memory corruption.
- **Non-atomic reads**: an HMI or another task reading a `REAL` or structure during a write.
- **Byte or word order mismatch**: values from other devices appearing scrambled.
- **Reinterpretation versus conversion**: treating a bit pattern as a number, or the reverse.
- **String truncation**: a longer string silently cut short in a shorter destination.
- **Multiple writers**: several routines moving different values to one variable.
- **Read-modify-write races**: two tasks masking bits of the same word concurrently.
- **Reading forced or immediate I/O unaware**: a logic that trusts a forced value or mixes process-image and immediate reads.
- **Assuming portability**: instruction names, conversion behavior, and atomicity differ across vendors.

**Conclusion**

Data transfer instructions cover a spectrum from a single-value `MOVE` to masked moves, block copies, fills, structure copies, string handling, and byte or word reordering. Reliable use depends on matching or explicitly converting data types, validating ranges and array indexes, triggering moves on events rather than every scan when other writers exist, protecting shared data with atomic or handshaked transfers, applying masks to shared bit-packed words, and handling byte order and reinterpretation correctly for external devices. Because instruction names, conversion rules, atomicity guarantees, and retentive behavior vary by vendor, every transfer pattern should be verified on the target platform.

### Related Topics

- Arithmetic, comparison, and math instructions
- Data types, type conversion, and scaling of analog values
- Arrays, structures, and user-defined data types
- Shift, rotate, and bit manipulation instructions
- Indirect addressing, pointers, and indexed access
- FIFO and LIFO stack instructions
- Communication data exchange and byte-order handling
- Recipe management and retentive memory
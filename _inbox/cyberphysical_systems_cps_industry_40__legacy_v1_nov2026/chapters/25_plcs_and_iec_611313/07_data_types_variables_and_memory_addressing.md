## Data Types, Variables, and Memory Addressing


### Overview

IEC 61131-3 defines a **strongly typed** data model for PLC programming. Every variable has a declared data type, a scope, and optionally a physical or logical memory location. Understanding how types map to memory, how variables are scoped and initialized, and how symbolic names relate to direct hardware addresses is foundational for writing correct, portable, and maintainable control software.

In Cyber-Physical Systems (CPS) and Industry 4.0, the data model is also the interface between the control layer and the information layer. Structured types describe equipment and recipes, variable attributes control retention and visibility, and tag or node mappings expose process data to SCADA, MES, and cloud services (for example through OPC UA).

All variable access happens within the PLC **scan cycle**: the program reads from and writes to **process images** (input and output images) and internal memory, and the images are exchanged with physical I/O at the input and output scan boundaries. Physical outputs therefore change only at the output scan, regardless of when the program assigns them.

**Key Points**

- IEC 61131-3 is **strongly typed**: mixing types requires explicit conversion (many tools allow safe implicit widening).
- Variables are declared in **sections** (`VAR`, `VAR_INPUT`, `VAR_OUTPUT`, `VAR_GLOBAL`, and others) that define scope, direction, and lifetime.
- **Direct addresses** (`%IX0.0`, `%QW4`, `%MD10`) bind variables to memory areas, while **symbolic names** are preferred for readability and portability.
- Storage size, alignment, overflow behavior, and retention semantics vary by vendor and CPU. Verify against the target platform documentation.

---

### Elementary Data Types

#### Overview Table

| Category | Types | Size | Notes |
| --- | --- | --- | --- |
| **Boolean** | `BOOL` | 1 bit (often stored in 1 byte) | `FALSE` / `TRUE` |
| **Bit strings** | `BYTE`, `WORD`, `DWORD`, `LWORD` | 8, 16, 32, 64 bits | Bitwise operations, no arithmetic meaning |
| **Signed integers** | `SINT`, `INT`, `DINT`, `LINT` | 8, 16, 32, 64 bits | Two's complement |
| **Unsigned integers** | `USINT`, `UINT`, `UDINT`, `ULINT` | 8, 16, 32, 64 bits | Non-negative values |
| **Floating point** | `REAL`, `LREAL` | 32, 64 bits | IEEE 754 single and double precision |
| **Duration** | `TIME`, `LTIME` | Implementation-defined (commonly 32 bits for `TIME`, 64 bits for `LTIME`) | Literals such as `T#5s` |
| **Date and time** | `DATE`, `TIME_OF_DAY` (`TOD`), `DATE_AND_TIME` (`DT`) | Implementation-defined | Long variants (`LDATE`, `LTOD`, `LDT`) in Edition 3 |
| **Character strings** | `STRING`, `WSTRING`, `CHAR`, `WCHAR` | 8 or 16 bits per character | `CHAR` and `WCHAR` added in Edition 3 |

The 64-bit types (`LINT`, `ULINT`, `LWORD`, `LREAL`, `LTIME`) and several Edition 3 types are not available on all controllers. Support depends on the CPU and engineering tool [Unverified for any given toolchain].

#### Integer Ranges

For an $n$-bit signed integer in two's complement:

$$-2^{n-1} \le x \le 2^{n-1} - 1$$

For an $n$-bit unsigned integer:

$$0 \le x \le 2^{n} - 1$$

| Type | Range |
| --- | --- |
| `SINT` | $-128$ to $127$ |
| `INT` | $-32{,}768$ to $32{,}767$ |
| `DINT` | $-2{,}147{,}483{,}648$ to $2{,}147{,}483{,}647$ |
| `USINT` | $0$ to $255$ |
| `UINT` | $0$ to $65{,}535$ |
| `UDINT` | $0$ to $4{,}294{,}967{,}295$ |

Overflow behavior (silent wraparound, saturation, or a runtime fault) is implementation-dependent. Do not rely on a specific behavior, and guard accumulators and counters explicitly.

#### Floating-Point Representation

IEEE 754 single precision (`REAL`) uses 1 sign bit, 8 exponent bits, and 23 mantissa bits:

$$x = (-1)^{s} \times 1.m \times 2^{\,e - 127}$$

| Property | `REAL` (32-bit) | `LREAL` (64-bit) |
| --- | --- | --- |
| Significant decimal digits | About 7 | About 15 to 16 |
| Approximate magnitude range | $\pm 1.2\times10^{-38}$ to $\pm 3.4\times10^{38}$ | $\pm 2.2\times10^{-308}$ to $\pm 1.8\times10^{308}$ |

**Key Points**

- `REAL` cannot exactly represent most decimal fractions (for example $0.1$), so avoid direct equality comparison of floating-point results. Compare with a tolerance: `ABS(A - B) < Epsilon`.
- Accumulating small increments into a `REAL` totalizer eventually loses precision once the total is large relative to the increment. Use `LREAL` or an integer accumulator for long-running totals.
- Division by zero, overflow, and invalid operations can produce infinity or NaN. Behavior and fault handling vary by platform, so validate inputs.

#### Literals

```iecst
Flag     := TRUE;
Count    := 16#FF;              // Hexadecimal literal (255)
Mask     := 2#1010_0101;        // Binary literal with underscore separator
Octal    := 8#377;              // Octal literal (255)
Ratio    := 3.14;               // REAL literal
Sci      := 1.5E3;              // Scientific notation (1500.0)
Delay    := T#2s500ms;          // TIME literal
Elapsed  := T#1h30m;            // TIME literal
Today    := D#2026-10-04;       // DATE literal
Clock    := TOD#14:30:00;       // TIME_OF_DAY literal
Stamp    := DT#2026-10-04-14:30:00;  // DATE_AND_TIME literal
Name     := 'Pump_01';          // STRING literal
Typed    := INT#100;            // Typed literal
Typed2   := REAL#3.0;           // Typed literal
```

Typed literals (`INT#100`) remove ambiguity when the context does not determine the type.

---

### Type Conversion

#### Explicit Conversion Functions

```iecst
RealVal := INT_TO_REAL(IntVal);
IntVal  := REAL_TO_INT(RealVal);       // Rounding rule: implementation-dependent in some tools
DintVal := INT_TO_DINT(IntVal);        // Widening, safe
IntVal  := DINT_TO_INT(DintVal);       // Narrowing, may truncate or overflow
Str     := INT_TO_STRING(IntVal);
Bits    := WORD_TO_BYTE(W);            // Truncates upper bits
TimeVal := DINT_TO_TIME(Ms);           // Unit (ms) is commonly assumed, verify per tool
```

Edition 3 introduced a generic form `TO_INT(x)`, `TO_REAL(x)`, and similar, along with `TRUNC`. Availability depends on the tool.

#### Implicit Conversion

| Direction | Typical behavior |
| --- | --- |
| **Widening** (for example `INT` to `DINT`, `INT` to `REAL`) | Often allowed implicitly in modern tools, with no data loss for integers |
| **Narrowing** (for example `DINT` to `INT`, `REAL` to `INT`) | Requires explicit conversion |
| **Between signed and unsigned** | Requires explicit conversion |
| **`BOOL` to numeric** | Requires explicit conversion |

Prefer explicit conversion for portability and readability.

**Key Points**

- `REAL_TO_INT` may round to nearest (with a vendor-specific tie rule) or truncate. Use `TRUNC` or an explicit `+0.5` pattern only after confirming the target behavior.
- Narrowing conversions of out-of-range values are implementation-defined. Range-check before converting.
- **Bit-string types are not numbers.** Do not do arithmetic on `WORD` values. Convert to `UINT` first.

---

### Derived and User-Defined Data Types

#### Declaring Types

```iecst
TYPE
    // Enumeration
    E_State : (IDLE, STARTING, RUNNING, STOPPING, FAULT);

    // Enumeration with explicit values
    E_Mode : (MANUAL := 0, AUTO := 1, MAINT := 2);

    // Subrange
    T_Percent : INT (0..100);

    // Alias (simple derived type)
    T_Temperature : REAL;

    // Array
    T_Temps : ARRAY[1..8] OF REAL;

    // Multi-dimensional array
    T_Grid : ARRAY[0..3, 0..7] OF INT;

    // Structure
    ST_Motor :
    STRUCT
        Run       : BOOL;
        Speed_Ref : REAL := 0.0;
        Current   : REAL;
        Hours     : UDINT;
        Name      : STRING[20];
    END_STRUCT;
END_TYPE
```

#### Structures and Arrays

```iecst
VAR
    Motors   : ARRAY[1..4] OF ST_Motor;
    Temps    : T_Temps;
    i        : INT;
END_VAR

Motors[2].Run       := TRUE;
Motors[2].Speed_Ref := 1450.0;

FOR i := 1 TO 4 DO
    IF Motors[i].Run THEN
        Motors[i].Hours := Motors[i].Hours + 1;
    END_IF;
END_FOR;
```

Structures group related data (a motor record, a recipe, a message) and arrays of structures underpin equipment templates, batch logging, and recipe handling.

**Key Points**

- **Always range-check array indices.** Out-of-range access may fault the CPU on some platforms and silently read adjacent memory on others.
- Structure assignment (`Active := Recipes[n];`) copies all members.
- Structures are the natural unit for mapping to **OPC UA** objects and for exchanging blocks of data between controllers.
- Memory layout (padding and alignment of structure members) is implementation-dependent. Do not assume a packed layout when exchanging raw binary data between systems or with other languages [Unverified for any given toolchain].

#### Memory Footprint and Alignment

For a structure with members of different sizes, compilers may insert padding to align members to word or double-word boundaries. An approximate size is:

$$S_{struct} \ge \sum_{i} S_i$$

with the actual size depending on alignment rules. Ordering members from largest to smallest type commonly reduces padding on many compilers [Inference: general compiler behavior, and results vary by tool and CPU].

```mermaid
flowchart TD
    A[Elementary types: BOOL, INT, REAL, TIME, STRING] --> B[Derived types]
    B --> C[Enumeration]
    B --> D[Subrange]
    B --> E[Array]
    B --> F[Structure]
    F --> G[Arrays of structures: equipment and recipe tables]
    G --> H[Function block instances: data plus behavior]
    H --> I[Mapping to OPC UA objects and HMI tags]
```

---

### Variables: Declaration, Scope, and Lifetime

#### Variable Sections

| Section | Purpose | Visibility and lifetime |
| --- | --- | --- |
| `VAR` | Local variables | Visible inside the POU. Persist between calls in programs and function blocks |
| `VAR_INPUT` | Input parameters | Passed by value into the POU |
| `VAR_OUTPUT` | Output parameters | Returned to the caller |
| `VAR_IN_OUT` | Parameters passed by reference | Caller's variable is read and modified directly |
| `VAR_GLOBAL` | Global variables | Visible across POUs within the configuration or resource |
| `VAR_EXTERNAL` | Reference to a global | Declares access to a `VAR_GLOBAL` |
| `VAR_TEMP` | Temporary variables | Reinitialized on each call |
| `VAR_ACCESS` | Access paths | Named paths for external communication |
| `VAR_CONFIG` | Instance configuration | Assigns locations to instance variables |

#### Qualifiers

| Qualifier | Meaning |
| --- | --- |
| `CONSTANT` | Read-only value fixed at compile time |
| `RETAIN` | Value preserved across power cycles and warm restarts (implementation-dependent semantics) |
| `NON_RETAIN` | Explicitly not preserved |
| `R_EDGE`, `F_EDGE` | Edge-detected `VAR_INPUT` qualifiers (rising and falling) |
| `PERSISTENT` | Preserved even across a cold restart or program download (vendor-specific, not in every tool) |

```iecst
VAR_GLOBAL
    System_Mode   : E_Mode := AUTO;
END_VAR

VAR_GLOBAL RETAIN
    Total_Parts   : UDINT := 0;
    Recipe_Active : INT := 1;
END_VAR

VAR_GLOBAL CONSTANT
    MAX_MOTORS    : INT := 4;
    PI            : REAL := 3.14159265;
END_VAR
```

#### Scope and Lifetime by POU Type

| POU | Local variable lifetime |
| --- | --- |
| **Program** | Persists between scans (static) |
| **Function block instance** | Persists between calls, per instance |
| **Function** | Not retained between calls. Locals are reinitialized each call |

Because function locals are not retained, a function is **stateless**: output depends only on inputs. State that must persist belongs in a function block or program.

#### Initialization

```iecst
VAR
    Counter  : INT := 0;
    Setpoint : REAL := 50.0;
    Name     : STRING[20] := 'Pump_01';
    Limits   : ARRAY[1..3] OF REAL := [10.0, 20.0, 30.0];
    Motor    : ST_Motor := (Run := FALSE, Speed_Ref := 1000.0);
END_VAR
```

- Uninitialized variables take the **type's default** (zero, `FALSE`, empty string) unless the tool states otherwise.
- **Cold start** reinitializes non-retentive variables to their declared initial values, and **warm start** keeps retentive values. Exact semantics, and which restart type occurs after a power loss, are vendor-dependent.

**Key Points**

- Declare retained variables in a dedicated section to make power-loss behavior reviewable.
- Retentive memory is finite, and on many controllers it is a separate and limited area [Unverified for any given CPU].
- Retained sequence state (a step or state variable) can resume a process mid-cycle after power restoration. Decide deliberately whether to restore or reset it.

---

### Memory Addressing

#### Direct (Located) Variables

IEC 61131-3 defines a hierarchical address format:

$$\%\;\langle\text{location}\rangle\;\langle\text{size}\rangle\;\langle\text{index}_1\rangle\;[.\langle\text{index}_2\rangle\ldots]$$

| Part | Values | Meaning |
| --- | --- | --- |
| **Location prefix** | `I`, `Q`, `M` | Input, output, memory |
| **Size prefix** | `X` (or none), `B`, `W`, `D`, `L` | Bit, byte, word (16-bit), double word (32-bit), long word (64-bit) |
| **Index** | Numbers separated by dots | Byte, bit, or hierarchical position |

| Address | Meaning |
| --- | --- |
| `%IX0.0` | Input bit 0 of byte 0 |
| `%IB1` | Input byte 1 |
| `%IW2` | Input word starting at byte 2 |
| `%QX0.3` | Output bit 3 of byte 0 |
| `%QD4` | Output double word at byte 4 |
| `%MX10.2` | Memory bit 2 of byte 10 |
| `%MW20` | Memory word 20 |
| `%MD24` | Memory double word 24 |
| `%ML32` | Memory long word 32 |

```iecst
VAR
    Start_PB   AT %IX0.0 : BOOL;
    Motor_Run  AT %QX0.0 : BOOL;
    Temp_Raw   AT %IW2   : INT;
    Setpoint   AT %MD24  : REAL;
END_VAR
```

An **unspecified location** uses `*` (for example `AT %I* : BOOL`), allowing the tool to assign the address later. Interpretation of the numeric index (byte-based versus word-based numbering) differs between vendors, so confirm it for the target platform.

#### Overlapping Memory

Different size prefixes can address overlapping memory.



```
Byte index:    10      11      12      13
              +-------+-------+-------+-------+
%MB            | MB10  | MB11  | MB12  | MB13  |
%MW (word at byte 10 covers MB10 and MB11 on byte-addressed models)
%MD (double word at byte 10 covers MB10..MB13)
```

On many platforms, `%MW10` overlaps `%MB10` and `%MB11`, and `%MD10` overlaps `%MW10` and `%MW12`. Whether word addresses are byte-indexed (as shown) or word-indexed varies by vendor [Unverified for any given toolchain]. Overlapping writes silently corrupt neighboring data, so **never let two variables share overlapping physical memory unintentionally**.

**Key Points**

- Maintain a **memory map** document for all `%M` allocations.
- Prefer arrays and structures over hand-numbered marker words.
- Bit access within a word (`Status.5` in many tools, or `%MX10.5`) is convenient for bit-packed status words, and its syntax varies.

#### Process Images and I/O Access

```mermaid
flowchart LR
    A[Physical inputs] -->|input scan| B[Input image: %I]
    B --> C[User program: reads %I, %M, globals]
    C --> D[Output image: %Q]
    C --> E[Internal memory: %M, VAR, RETAIN]
    D -->|output scan| F[Physical outputs]
    E -.->|retentive copy| G[(Non-volatile storage)]
```

- The program reads the **input image**, a snapshot taken at the start of the scan, so an input that changes mid-scan is seen on the next scan.
- Writes to `%Q` update the output image. Only the final value of a scan reaches the field.
- Many platforms offer **immediate I/O instructions** that bypass the image, trading consistency for speed.
- Tasks with different periods may use separate image consistency regions. Handle shared data between tasks explicitly, for example with copy-in and copy-out, or protected blocks.

#### Memory Areas on a Typical Controller

| Area | Contents | Volatility |
| --- | --- | --- |
| **Input image** | Copy of physical inputs | Rewritten each input scan |
| **Output image** | Values destined for outputs | Rewritten by the program |
| **Marker / memory** | General-purpose internal bits and words | Volatile unless retentive |
| **Data blocks / global data** | Structured data, recipes, parameters | Volatile or retentive by configuration |
| **Instance data** | State of function block instances | Per instance, volatile or retentive |
| **Stack and temporary** | Local temporaries during calls | Volatile |
| **Load memory** | Stored project | Non-volatile |

Names and organization (data blocks, tag tables, global tags) differ by vendor. The above is a conceptual model.

---

### Symbolic Addressing and Tag Models

#### Symbolic Versus Direct Addressing

| Approach | Advantages | Disadvantages |
| --- | --- | --- |
| **Direct** (`%IX0.0`) | Explicit hardware mapping, simple and compact | Poor readability, fragile to hardware changes |
| **Symbolic** (`Start_PB`) | Readable, self-documenting, refactor-friendly | Needs an I/O mapping table or auto-allocation |

Best practice is to confine direct addresses to **one I/O mapping location** and use symbolic names everywhere else.

```iecst
// I/O mapping layer (one location)
VAR_GLOBAL
    DI_StartPB     AT %IX0.0 : BOOL;
    DO_MotorRun    AT %QX0.0 : BOOL;
    AI_TankLevel   AT %IW2   : INT;
END_VAR

// Application logic uses only symbolic names
Motor_Request := DI_StartPB;
```

#### Tag-Based Platforms

Some platforms (tag-oriented controllers) do not use `%` addresses by default. Variables are tags in controller scope or program scope, and physical I/O appears as structured tags (for example module-defined input and output tags). The same strong-typing and structure concepts apply, while the addressing syntax and memory allocation are vendor-managed. Migrating between direct-address and tag-based platforms requires a mapping layer.

#### Naming Conventions

| Element | Example convention |
| --- | --- |
| Inputs | `DI_`, `AI_` prefix |
| Outputs | `DO_`, `AO_` prefix |
| Function blocks | `FB_` prefix, instances in meaningful nouns |
| Structure types | `ST_` prefix |
| Enumerations | `E_` prefix |
| Constants | Upper case with underscores |

Use a documented convention consistently. The specific prefixes are a team choice rather than a standard requirement.

---

### Bit and Byte Manipulation

#### Bit-String Operations

| Function | Operation |
| --- | --- |
| `AND`, `OR`, `XOR`, `NOT` | Bitwise on bit-string types |
| `SHL`, `SHR` | Shift left and right |
| `ROL`, `ROR` | Rotate left and right |

```iecst
VAR
    Status : WORD := 16#0000;
    Alarms : WORD;
END_VAR

Status := Status OR 16#0004;        // Set bit 2
Status := Status AND NOT 16#0004;   // Clear bit 2
Status := Status XOR 16#0004;       // Toggle bit 2
IsSet  := (Status AND 16#0004) <> 0;   // Test bit 2
Shifted := SHL(IN := Status, N := 4);
```

Bit masks may be expressed as the decimal sum of powers of two:

$$\text{mask} = \sum_{k \in B} 2^{k}$$

where $B$ is the set of bit positions. For bits 0 and 3, the mask is $2^0 + 2^3 = 9$, which is `16#0009`.

#### Byte Order (Endianness) and Data Exchange

When data crosses a boundary (a fieldbus, Modbus registers, a drive, or a different CPU architecture), byte and word order matter.

| Concern | Detail |
| --- | --- |
| **Byte order** | Some devices are big-endian (most significant byte first), others little-endian |
| **Word order for 32-bit values** | A `DINT` or `REAL` spread over two 16-bit registers may be high-word-first or low-word-first |
| **Floating-point over Modbus** | Commonly two registers, with device-specific ordering |

Example for a 32-bit value $V$ split into 16-bit words:

$$V = (W_{hi} \ll 16) \;|\; W_{lo}$$

```iecst
// Combine two 16-bit registers (high word first) into a DWORD
Combined := SHL(IN := WORD_TO_DWORD(RegHi), N := 16) OR WORD_TO_DWORD(RegLo);
```

Whether a given device uses high-word-first or low-word-first is device-specific, so consult the device documentation and verify with a known test value.

#### BCD Values

Some legacy devices, thumbwheel switches, and displays use **binary-coded decimal (BCD)**, where each 4-bit nibble holds one decimal digit. Standard functions such as `BCD_TO_INT` and `INT_TO_BCD` convert between them. In BCD, `16#0123` represents decimal 123, whereas as a plain binary integer it equals 291. Treating BCD as binary is a common bug when interfacing legacy hardware.

---

### Strings and Time

```iecst
VAR
    Msg  : STRING[40] := 'Line 1 running';
    Len  : INT;
END_VAR

Len  := LEN(Msg);
Msg  := CONCAT('Pump_', INT_TO_STRING(Id));
Pos  := FIND(Msg, 'ERR');
```

- `STRING[n]` reserves space for `n` characters, plus implementation-specific overhead (for example a length field or terminator). The default maximum length is vendor-defined (commonly 80 characters) [Unverified for any given toolchain].
- Exceeding the declared length typically truncates silently or faults, depending on the platform.
- String operations take variable time and memory, so keep them out of fast cyclic tasks.
- `TIME` literals such as `T#5s` convert to numeric values using a vendor-defined unit (commonly milliseconds), so check the unit before arithmetic.

---

### Pointers, References, and Dynamic Features

Edition 3 introduced **`REF_TO`** and **`REFERENCE TO`**, and many vendors offer pointer-style features (`POINTER TO`, `ADR()`, dereference `^`).

```iecst
VAR
    Value : INT;
    pVal  : POINTER TO INT;     // Vendor-style syntax, not identical across tools
END_VAR

pVal  := ADR(Value);
pVal^ := 100;                    // Writes 100 to Value
```

**Key Points**

- Pointers can cause **invalid memory access** and non-deterministic faults if they are uninitialized, stale, or out of bounds. Always validate them before dereferencing.
- Prefer `VAR_IN_OUT`, arrays with checked indices, and structures over raw pointers wherever possible.
- Pointer and reference syntax, and the availability of `REF_TO`, differ across vendors and standard editions [Unverified for any given toolchain].
- Safety-related programs and certified function blocks often prohibit pointers entirely.

---

### Worked Example: Equipment Data Model

**Example**

**Requirements**

- Model four pumps, each with command, status, speed reference, runtime counter, and an alarm word.
- Retain runtime hours across power cycles.
- Expose a structured block suitable for an HMI or OPC UA server.
- Map physical I/O in a single location.

```iecst
TYPE
    E_PumpState : (P_IDLE, P_STARTING, P_RUNNING, P_STOPPING, P_FAULT);

    ST_PumpCmd :
    STRUCT
        Start     : BOOL;
        Stop      : BOOL;
        Reset     : BOOL;
        Speed_Ref : REAL;        // Percent, 0..100
    END_STRUCT;

    ST_PumpSts :
    STRUCT
        State     : E_PumpState := P_IDLE;
        Running   : BOOL;
        Speed_Act : REAL;
        AlarmWord : WORD;        // Bit 0: overload, bit 1: no feedback, bit 2: sensor fault
    END_STRUCT;

    ST_Pump :
    STRUCT
        Cmd       : ST_PumpCmd;
        Sts       : ST_PumpSts;
    END_STRUCT;
END_TYPE

VAR_GLOBAL
    Pumps         : ARRAY[1..4] OF ST_Pump;
END_VAR

VAR_GLOBAL RETAIN
    Pump_Hours    : ARRAY[1..4] OF UDINT;
END_VAR

VAR_GLOBAL CONSTANT
    PUMP_COUNT    : INT := 4;
    ALM_OVERLOAD  : WORD := 16#0001;
    ALM_NOFEEDBK  : WORD := 16#0002;
    ALM_SENSOR    : WORD := 16#0004;
END_VAR
```

```iecst
// I/O mapping layer: the only place with direct addresses
VAR_GLOBAL
    DO_Pump_Run   AT %QX0.0 : ARRAY[1..4] OF BOOL;   // Array location mapping is tool-specific
    DI_Pump_Fbk   AT %IX0.0 : ARRAY[1..4] OF BOOL;
    AO_Pump_Speed AT %QW2   : ARRAY[1..4] OF INT;
END_VAR
```

```iecst
// Application logic (symbolic only)
PROGRAM PumpLogic
VAR
    i        : INT;
    SpeedRaw : INT;
END_VAR

FOR i := 1 TO PUMP_COUNT DO

    // Alarm bit set and clear
    IF Pumps[i].Sts.Running AND NOT DI_Pump_Fbk[i] THEN
        Pumps[i].Sts.AlarmWord := Pumps[i].Sts.AlarmWord OR ALM_NOFEEDBK;
    END_IF;
    IF Pumps[i].Cmd.Reset THEN
        Pumps[i].Sts.AlarmWord := 16#0000;
    END_IF;

    // Scale speed reference (0..100 %) to raw DAC counts (0..27648 assumed, platform-specific)
    SpeedRaw := REAL_TO_INT(LIMIT(0.0, Pumps[i].Cmd.Speed_Ref, 100.0) * 276.48);
    AO_Pump_Speed[i] := SpeedRaw;

    // Output mapping
    DO_Pump_Run[i] := Pumps[i].Sts.Running;

END_FOR;
END_PROGRAM
```

The scaling equation implemented:

$$Raw = \frac{SP_{\%}}{100}\times Raw_{max}$$

**Output / behavior**

1. Each pump's command, status, and alarm data live in one structure instance, so the whole block can be passed to a function block, logged, or exposed to an HMI.
2. Runtime hours are held in a `RETAIN` array and survive power cycles. Their update logic is omitted here for brevity.
3. The alarm word packs three alarms into 16 bits using named constants for the masks, so no magic numbers appear in logic.
4. Only the I/O mapping section contains `%` addresses. Moving to different hardware changes that section only.
5. The index loop is bounded by a constant, which keeps scan time deterministic.

**Conclusion**: separating the **data model** (types), **I/O mapping** (located variables), and **application logic** (symbolic) keeps the program portable, reviewable, and ready for exposure to higher-level systems. The raw-count range and array-location syntax depend on the analog module and the tool, so confirm them in the hardware documentation.

---

### Exposing Data to Higher Layers (Industry 4.0)

| Mechanism | Description | Notes |
| --- | --- | --- |
| **OPC UA** | Variables and structures published as nodes in an information model | Structures map naturally to objects. Access rights and namespaces are configured per tool |
| **Fieldbus cyclic data** | Fixed I/O areas exchanged with other devices | Layout, byte order, and update rate must match on both ends |
| **Modbus registers** | 16-bit register maps | Word and byte ordering for 32-bit values are device-specific |
| **MQTT / REST gateways** | Structured payloads (often JSON) produced from structure data | Serialization usually in ST, done in a slow task |
| **Companion specifications** | Standardized information models, such as PackML and PLCopen-based OPC UA models | Align type definitions with the specification where applicable |

Design considerations:

- Expose **structures**, not scattered tags, so consumers get consistent, atomic snapshots.
- Mark write-access carefully. Writable tags are an attack and error surface, and should follow the principle of least privilege (see IEC 62443).
- Use **engineering units and documented ranges** in type or tag metadata so consumers interpret values correctly.
- Data copied between tasks or exposed asynchronously can be inconsistent across members if read during an update. Use handshake or double-buffer techniques for multi-member consistency.

---

### Common Pitfalls and Troubleshooting

| Issue | Cause | Remedy |
| --- | --- | --- |
| Type mismatch compile errors | Mixing `INT`, `DINT`, `REAL`, `WORD` without conversion | Use explicit conversion functions |
| Integer overflow or wraparound | Counter or accumulator exceeds the type range | Use a wider type, or saturate explicitly |
| Floating-point equality never true | Binary representation of decimals | Compare with a tolerance |
| Totalizer stops increasing | `REAL` precision loss at large values | Use `LREAL` or an integer accumulator |
| Array out-of-range fault or corruption | Unchecked index | Range-check indices before use |
| Two variables corrupt each other | Overlapping `%M` addresses (byte, word, and double word overlap) | Maintain a memory map, and use structures or arrays |
| Values wrong between systems | Byte or word order mismatch | Verify endianness with known test values |
| BCD device shows odd numbers | BCD treated as binary | Use `BCD_TO_INT` and `INT_TO_BCD` |
| Variable resets after power cycle | Not declared `RETAIN` (or retentive memory not configured) | Declare retention deliberately, and test cold and warm starts |
| Process resumes in odd state after power loss | Retained state variables restored | Reset sequence state on startup, or require explicit restart |
| String truncated | Declared length too short | Size strings for the maximum content |
| Function "forgets" values | Locals in a function are not retained | Use a function block or program for state |
| Different results on another PLC | Vendor-dependent rounding, overflow, or default sizes | Test on the target platform, and avoid implementation-defined behavior |
| Pointer fault | Uninitialized or stale pointer | Validate before dereferencing, or avoid pointers |
| Inconsistent data read by HMI | Structure updated while being read | Use handshake or snapshot techniques |

**Debugging tools**: online watch tables, cross-reference lists (to find all readers and writers of an address), memory usage reports, trace features, and forcing (use with extreme caution because forcing bypasses logic and can create hazards).

---

### Best Practices

- Use **symbolic names** and a documented naming convention, with direct addresses confined to one I/O mapping layer.
- Choose the **narrowest type that is safe**, and use `LREAL` or `DINT` where range or precision requires.
- Use **explicit type conversion** and avoid dependence on implementation-defined rounding or overflow.
- Define **enumerations** instead of magic numbers, and **constants** instead of literals scattered through code.
- Group related data in **structures**, and pass them to function blocks as `VAR_IN_OUT` to avoid copying.
- **Range-check** array indices, pointers, string lengths, and analog inputs.
- Declare **retentive** variables deliberately and in dedicated sections, and define startup behavior for retained state.
- Assign each output **in exactly one place**, with a defined safe state.
- Keep a **memory map** and I/O list as living documents under version control.
- Verify **byte and word order** against device documentation when exchanging data.
- Minimize or avoid **pointers**, and avoid them entirely in safety-related code.
- Do not implement **personnel-safety functions** (emergency stop, light curtains, guard interlocks) in standard PLC logic alone. Use safety-rated hardware and logic per applicable standards (for example IEC 62061 and ISO 13849).
- Apply the **principle of least privilege** to variables exposed through OPC UA or other networks (see IEC 62443).
- Test on the **target hardware and firmware**, since sizes, alignment, and edge-case behavior may vary by platform and firmware version.

**Key Points**

- Correct data modeling depends on understanding **type sizes and ranges**, **variable scope and retention**, and **memory addressing and overlap**.
- Separating **types**, **I/O mapping**, and **logic** improves portability, testing, and exposure to Industry 4.0 information layers.
- Vendor implementations differ in supported types, default string lengths, address numbering, retention behavior, structure layout, and pointer features, even though IEC 61131-3 provides the common foundation.

---

**Related Topics**

- Structured Text programming
- Function Block programming and instance data
- Program Organization Units and task configuration
- IEC 61131-3 Edition 3 object-oriented extensions
- Analog signal scaling, filtering, and calibration
- Fieldbus data mapping (PROFINET, EtherNet/IP, EtherCAT, Modbus)
- OPC UA information modeling and companion specifications
- PLCopen XML exchange format
- Retentive memory, restart behavior, and power-loss handling
- Industrial cybersecurity for exposed variables (IEC 62443)
- Functional safety data handling (IEC 61508, IEC 62061, ISO 13849)
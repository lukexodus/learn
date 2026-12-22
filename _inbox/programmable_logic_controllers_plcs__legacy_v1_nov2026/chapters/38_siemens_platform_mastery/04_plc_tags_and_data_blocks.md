## PLC Tags and Data Blocks


### Overview

A PLC program must store and exchange values: switch states, setpoints, process values, recipes, and machine status. In a Siemens S7-1200 or S7-1500 controller programmed with **TIA Portal** (Siemens' engineering framework for STEP 7), data is organized in two main ways:

- **PLC tags** give symbolic names to absolute memory addresses: the process image of inputs (`%I`), the process image of outputs (`%Q`), and bit memory (`%M`). They live in **tag tables** at the CPU level.
- **Data blocks (DBs)** are named memory containers. They hold structured, user-defined data, which can include arrays, structures, and user-defined data types (UDTs). Data blocks are either **global** (shared by any block) or **instance** (belonging to one function block call).

Both support **symbolic addressing**: the program refers to `"Motor_Start"` or `"DB_Motors".Motor[1].Cmd_Start` rather than to raw addresses, so that address changes do not break logic. This reference covers the concepts, memory layout, data types, access modes, runtime behavior, and design practices. Behavior and limits vary by CPU family, firmware, and TIA Portal version.

### Data Memory Map

```mermaid
flowchart LR
    IO["Field I/O modules"] -->|"update"| PII["Process image of inputs (%I)"]
    PIQ["Process image of outputs (%Q)"] -->|"update"| IO
    PII --> PRG["Program (OBs, FBs, FCs)"]
    PRG --> PIQ
    PRG <--> M["Bit memory (%M)"]
    PRG <--> GDB["Global data blocks"]
    PRG <--> IDB["Instance data blocks"]
    PRG <--> TMP["Temp variables (L stack)"]
    HMI["HMI / OPC UA / Web"] <-->|"flags: accessible, writable"| GDB
    HMI <--> M
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 400" width="860" height="400" role="img" aria-label="CPU data memory areas and access paths">
<title>(svg_diagram) CPU Data Memory Areas and Access Paths</title>
<rect width="860" height="400" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">(svg_diagram) CPU Data Memory Areas and Access Paths</text>
<rect x="20" y="95" width="150" height="160" rx="6" fill="#eceff1" stroke="#546e7a" stroke-width="2" />
<text x="95" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Field I/O</text>
<text x="95" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">DI / DQ / AI / AQ</text>
<rect x="215" y="70" width="175" height="100" rx="6" fill="#e3f1fb" stroke="#1f6fb2" stroke-width="2" />
<text x="302" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Process image</text>
<text x="302" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC tags: %I and %Q</text>
<text x="302" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Updated per cycle</text>
<rect x="215" y="190" width="175" height="90" rx="6" fill="#fff4d6" stroke="#b58900" stroke-width="2" />
<text x="302" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Bit memory</text>
<text x="302" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC tags: %M</text>
<text x="302" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">System and clock bits</text>
<rect x="435" y="70" width="230" height="210" rx="6" fill="#e6f6e6" stroke="#2e7d32" stroke-width="2" />
<text x="550" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Data blocks</text>
<text x="550" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Global DB (shared data)</text>
<text x="550" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Instance DB (per FB call)</text>
<text x="550" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">DB based on a UDT</text>
<text x="550" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Optimized or standard access</text>
<text x="550" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Work memory and load memory</text>
<rect x="705" y="70" width="135" height="100" rx="6" fill="#f3e5f5" stroke="#7b1fa2" stroke-width="2" />
<text x="772" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Program</text>
<text x="772" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">OBs, FBs, FCs</text>
<text x="772" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Symbolic access</text>
<rect x="705" y="190" width="135" height="90" rx="6" fill="#ffebee" stroke="#c62828" stroke-width="2" />
<text x="772" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Temp (L stack)</text>
<text x="772" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Per block call only</text>
<rect x="215" y="315" width="450" height="50" rx="6" fill="#eceff1" stroke="#546e7a" stroke-width="2" />
<text x="440" y="337" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">HMI / OPC UA / Web: need Accessible, Writable, Visible flags</text>
<text x="440" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">on tags and DB variables</text>
<line x1="170" y1="150" x2="213" y2="120" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="390" y1="125" x2="703" y2="125" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="665" y1="150" x2="703" y2="150" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="390" y1="235" x2="703" y2="160" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="440" y1="313" x2="440" y2="282" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
</svg>

### Addressing Concepts

| Concept | Description | Example |
| --- | --- | --- |
| Absolute address | Memory area plus location | `%I0.0`, `%QW64`, `%MD10`, `%DB5.DBX0.0` |
| Symbolic name | A name linked to an address or DB variable | `"Start_PB"`, `"DB_Motors".Motor[1].Speed_SP` |
| Global scope | Visible to every block in the CPU | PLC tags, global DB variables |
| Local scope | Visible only inside a block | Block interface: Input, Output, InOut, Static, Temp, Constant |

Symbolic names are enclosed in double quotes in SCL, and local (block interface) variables are prefixed with `#`. TIA Portal inserts these markers automatically in most editors.

### PLC Tags

#### Tag Tables

Each PLC contains a **PLC tags** node in the project tree with:

- **Show all tags**: a combined view of all tag tables in the CPU.
- **Add new tag table**: creates user tag tables for grouping (for example by machine section).
- **Default tag table**: created automatically and holds tags for I/O channels and other defaults.

A tag table has two tabs: **Tags** and **Constants** (which separates user constants from system constants).

| Column | Meaning |
| --- | --- |
| Name | The symbolic name, unique across the CPU (all tag tables combined) |
| Data type | Elementary type, such as `Bool`, `Int`, `Real` |
| Address | Absolute address in the `%I`, `%Q`, or `%M` area |
| Retain | Keeps the value across power cycles (bit memory addresses only) |
| Accessible from HMI/OPC UA | The tag may be read by HMI or OPC UA clients |
| Writable from HMI/OPC UA | HMI or OPC UA clients may write the tag |
| Visible in HMI engineering | Offered in HMI tag selection |
| Supervisions | Alarm and supervision settings (where supported) |
| Comment | Free text documentation |

A PLC tag is generally an elementary-type variable tied to the I/Q/M address space. Structured data (arrays, structures, UDTs) belongs in data blocks. Tag names have a maximum length and a restricted character set. [Unverified: the commonly stated limit is 128 characters. Confirm in the TIA Portal information system.]

#### IO Tags

When modules are configured in the device view, TIA Portal can create **IO tags** for individual channels directly in the module's properties (the "IO tags" tab). These tags stay linked to the module addresses and appear in the tag tables, which keeps hardware and program in sync.

#### User Constants

A **user constant** is a named fixed value defined on the Constants tab, such as `MAX_MOTORS` of type `Int` with value `8`. It is replaced at compile time, uses no process memory, and is a good way to avoid magic numbers. User constants can often be used as array bounds in block interfaces and DBs, as in `Array[1..MAX_MOTORS]`. [Unverified: availability varies by CPU and TIA Portal version.]

#### System Constants

**System constants** are created by the system for hardware identifiers (HW IDs), such as a module or a PROFINET interface, and give those numeric IDs symbolic names. They are used as parameters (for example `LADDR` or `ID`) of diagnostic and communication instructions.

#### System and Clock Memory Bytes

In the CPU properties, a bit memory byte can be reserved for **system memory bits** and another for **clock memory bits**. Both then appear as bit memory addresses that can be named as tags.

| System memory byte bit | Function |
| --- | --- |
| Bit 0 | FirstScan (TRUE for the first cycle after startup) |
| Bit 1 | DiagStatusUpdate (set when diagnostic status changes) |
| Bit 2 | AlwaysTRUE |
| Bit 3 | AlwaysFALSE |

| Clock memory byte bit | Frequency (Hz) | Period (s) |
| --- | --- | --- |
| Bit 0 | 10 | 0.1 |
| Bit 1 | 5 | 0.2 |
| Bit 2 | 2.5 | 0.4 |
| Bit 3 | 2 | 0.5 |
| Bit 4 | 1.25 | 0.8 |
| Bit 5 | 1 | 1.0 |
| Bit 6 | 0.625 | 1.6 |
| Bit 7 | 0.5 | 2.0 |

Clock bits are asynchronous to the program cycle, so they can change state mid-cycle. Use them only for non-critical tasks such as blinking indicators.

**Example**

A tag table for a small conveyor station:

| Name | Data type | Address | Retain | HMI accessible | Comment |
| --- | --- | --- | --- | --- | --- |
| Start_PB | Bool | %I0.0 | No | No | Start pushbutton (NO) |
| Stop_PB_NC | Bool | %I0.1 | No | No | Stop pushbutton (NC), TRUE = not pressed |
| Overload_OK | Bool | %I0.2 | No | No | Motor protection OK |
| Motor_Contactor | Bool | %Q0.0 | No | No | Motor contactor coil |
| Tank_Level_Raw | Int | %IW64 | No | No | Analog level, 0 to 27648 raw |
| Auto_Mode | Bool | %M10.0 | Yes | Yes | Automatic mode selected |
| Clock_1Hz | Bool | %M0.5 | No | No | Clock memory bit, 1 Hz |

### Data Types

#### Elementary Data Types

| Category | Type | Size | Range or format |
| --- | --- | --- | --- |
| Bit | Bool | 1 bit | FALSE (0) or TRUE (1) |
| Bit string | Byte, Word, DWord | 8, 16, 32 bits | 16#00 to 16#FF, and so on |
| Bit string | LWord | 64 bits | S7-1500 (S7-1200 support depends on firmware) |
| Signed integer | SInt, Int, DInt | 8, 16, 32 bits | -128..127, -32768..32767, -2^31..2^31-1 |
| Signed integer | LInt | 64 bits | S7-1500 (firmware dependent elsewhere) |
| Unsigned integer | USInt, UInt, UDInt | 8, 16, 32 bits | 0..255, 0..65535, 0..2^32-1 |
| Unsigned integer | ULInt | 64 bits | S7-1500 (firmware dependent elsewhere) |
| Floating point | Real | 32 bits | IEEE 754 single precision |
| Floating point | LReal | 64 bits | IEEE 754 double precision |
| Time | Time | 32 bits | T#-24d_20h_31m_23s_648ms to T#24d_20h_31m_23s_647ms |
| Time | LTime | 64 bits | Nanosecond resolution (S7-1500) |
| Time | S5Time | 16 bits | Legacy timer format |
| Date and time | Date, Time_Of_Day (TOD) | 16, 32 bits | Date; time since midnight in ms |
| Date and time | DTL | 12 bytes | Year, month, day, weekday, hour, minute, second, nanosecond |
| Character | Char, WChar | 8, 16 bits | Single character (ASCII or Unicode) |
| String | String[n], WString[n] | n + 2 bytes (String) | Default maximum 254 characters, so declare a smaller n where possible |

Some types (the 64-bit family and long date types) are not available on every CPU and firmware version.

#### Complex and Special Types

| Type | Description |
| --- | --- |
| Array | A fixed number of elements of one type, e.g., `Array[1..8] of Real`. Multi-dimensional arrays are supported (up to six dimensions, per common documentation). |
| Struct | A group of variables of different types, treated as one unit |
| UDT (PLC data type) | A reusable, named structure defined once in the project |
| Variant | A generic reference to a variable, used for flexible block parameters |
| Hardware data types | Types such as `HW_IO`, `HW_DEVICE`, `HW_INTERFACE`, `HW_SUBMODULE` holding hardware identifiers |
| Pointer, Any | Legacy pointer types, mainly for standard (non-optimized) access |
| System data types | Types such as `IEC_TIMER`, `TON_TIME`, `IEC_COUNTER` for instruction instances |

#### Byte Order

Siemens CPUs store multi-byte values in **big-endian** order: the most significant byte sits at the lowest address. This matters when exchanging raw bytes with devices that use little-endian order (many PCs and some Modbus devices), where bytes or words must be swapped.

#### Constant Notation

| Notation | Example | Meaning |
| --- | --- | --- |
| Decimal | `100`, `-5`, `1.5` | Integer or Real |
| Hexadecimal | `16#FF`, `16#1A2B` | Byte, Word, or DWord |
| Binary | `2#1010_0101` | Bit string |
| Time | `T#5s`, `T#1h_30m` | Time |
| String | `'RUN'` | String |
| Typed constant | `INT#5`, `REAL#3.14` | Constant with explicit type |

### Data Blocks

#### Types of Data Blocks

| Type | Created by | Contents | Typical use |
| --- | --- | --- | --- |
| Global DB | Add new block > Data block | Variables defined by the programmer, accessible from every block | Shared machine data, recipes, interface to HMI or other CPUs |
| Instance DB | Automatically when an FB call is created | Static, input, output, and in/out data of one FB instance | Per-instance state of a function block (motors, valves, controllers) |
| DB based on a UDT | Add new block with the type set to a PLC data type | A single variable of a UDT type | One consistent structure, with the structure defined once |
| Array DB (S7-1500) | Add new block > Array data block | An array of one data type | Large uniform data sets, such as measurement buffers [Unverified: confirm availability per CPU] |

An instance DB cannot be edited freely. Its contents are defined by the interface of its function block. If the function block is called from another function block as a **multi-instance**, its data is stored inside the calling block's instance DB, with no separate DB for the child.

#### Block Interface Sections (Function Blocks)

| Section | Meaning |
| --- | --- |
| Input | Values passed in by the caller |
| Output | Values returned to the caller |
| InOut | Values passed by reference, read and written by the block |
| Static | Persistent memory kept between calls (stored in the instance DB) |
| Temp | Temporary values existing only during the call (L stack) |
| Constant | Block-local constants |

Functions (FCs) have no static memory and no instance DB. Their Temp variables are undefined at the start of each call, so initialize them before use.

#### Optimized Versus Standard Access

| Aspect | Optimized block access | Standard (non-optimized) access |
| --- | --- | --- |
| Addressing | Symbolic only. The compiler decides the layout. | Symbolic and absolute (e.g., `%DB5.DBW2`) |
| Memory layout | Compiler arranges variables to minimize padding | Fixed, in declaration order, with alignment rules |
| Performance | Generally better, especially on S7-1500 | Generally lower |
| Retain | Per variable (CPU and firmware dependent) | Whole block |
| Download | Variables can often be added without losing existing values (Download without reinitialization), subject to CPU and settings | Structure changes typically require reinitialization |
| Dynamic arrays (`Array[*]`) in block interfaces | Supported (CPU dependent) | Not supported |
| S7 PUT/GET from a remote partner | Not possible without standard layout | Supported when the partner accesses by absolute address |
| Legacy and third-party access | Not suitable if absolute addresses are needed | Suitable |

Optimized access is the recommended default for new projects. Use standard access only when a partner requires fixed absolute addressing, for example S7-300/400 communication through PUT/GET, or a third-party device that maps raw byte offsets. For PUT/GET, the CPU protection setting that permits access from a remote partner must also be enabled, and the DB must not be optimized.

#### Start Values and Actual Values

- The **start value** is stored in load memory with the project. It is the initial value used when the block is initialized (for example after a download that reinitializes the block, or when the CPU loads it at memory reset).
- The **actual value** (monitor value) is the current value in work memory.
- **Snapshots** of monitor values can be captured in the DB editor and copied to the start values. This is a convenient way to store tuned parameters, such as PID settings, as defaults.
- A normal download initializes the actual values with the start values, except for variables or blocks handled by **download without reinitialization** (which preserves actual values when the change is compatible).

#### Retentive Data

- **PLC tags**: only bit memory (`%M`) addresses can be marked retentive, and the retentive area is sized in the CPU properties.
- **Data blocks**: retentive behavior is set per variable in optimized blocks (where supported) or for the whole block in standard blocks.
- The amount of retentive memory is limited and CPU-dependent. [Unverified: confirm the limits in the CPU manual.]
- Retentive data should be used selectively, for example for setpoints, counters, and operating hours, not for transient values.

#### Memory Placement

| Memory | Content |
| --- | --- |
| Work memory | Running program and DBs (volatile, fast) |
| Load memory | Project and non-volatile storage, including start values (internal and on the memory card) |
| Retentive memory | Selected data kept across power cycles |

A DB can be set to be stored **in load memory only**, which saves work memory (useful for large recipes or data sets). Data in such blocks is accessed through instructions such as `READ_DBL` and `WRIT_DBL`, not through direct symbolic access.

### Memory Layout of Standard Data Blocks

In standard (non-optimized) DBs, variables are placed in declaration order with these alignment rules:

- `Bool` variables fill bits of a byte in sequence.
- `Byte` and `Char` start at the next byte boundary.
- `Int`, `UInt`, `Word`, and larger types (such as `Real`, `DInt`, `DWord`, and `Time`) start at an even byte address.
- Structures, arrays (of non-Bool types), and strings start at an even byte address.
- The total block length is padded to an even number of bytes.

Alignment details vary by CPU family and type. Check the CPU manual before depending on offsets.

**Example**

A standard-access structure:

```scl
STRUCT
   Flag1   : Bool;           // byte 0, bit 0
   Flag2   : Bool;           // byte 0, bit 1
   Counter : Int;            // word-aligned
   Temp    : Real;           // even byte
   Name    : String[10];     // 10 characters plus 2 header bytes
   Mode    : Byte;
END_STRUCT;
```

**Output**

| Variable | Offset | Size (bytes) | Absolute address |
| --- | --- | --- | --- |
| Flag1 | 0.0 | (bit) | `%DBX0.0` |
| Flag2 | 0.1 | (bit) | `%DBX0.1` |
| Counter | 2.0 | 2 | `%DBW2` |
| Temp | 4.0 | 4 | `%DBD4` |
| Name | 8.0 | 12 | `%DBB8` to `%DBB19` |
| Mode | 20.0 | 1 | `%DBB20` |
| Total |  | 22 (21 used, padded to even) |  |

#### Size and Offset Calculations

The number of elements in an array with lower bound $L$ and upper bound $U$ is:

$$n = U - L + 1$$

and its size (for a non-Bool element type of size $s$ bytes) is:

$$size_{array} = n \times s$$

The byte offset of element $i$ relative to the start of the array is:

$$offset_i = (i - L) \times s$$

The padded offset of a variable that must be word-aligned, with natural offset $o$, is:

$$o_{aligned} = 2 \times \left\lceil \frac{o}{2} \right\rceil$$

**Example**

For `Array[1..8] of Real`: $n = 8 - 1 + 1 = 8$, $size = 8 \times 4 = 32$ bytes. Element 5 starts at $offset_5 = (5 - 1) \times 4 = 16$ bytes from the array start.

### Accessing Data in Programs

#### Symbolic Access (SCL)

```scl
// PLC tag (global, quoted)
"Motor_Contactor" := "Start_PB" AND "Stop_PB_NC";

// Global DB variable
"DB_Motors".Motor[1].Cmd_Start := TRUE;

// Block-local variable
#counter := #counter + 1;
```

#### Absolute Access (Standard DBs Only)

```scl
// Valid only in a standard (non-optimized) DB
%DB5.DBX0.0 := TRUE;
%DB5.DBW2   := 100;
```

Avoid absolute access in new code. It breaks silently when the layout changes.

#### Slice Access (Bit, Byte, Word)

Bit and byte slices of larger elementary variables are accessed with `.%X`, `.%B`, and `.%W`:

```scl
"DB_Status".StatusWord.%X3 := TRUE;     // bit 3 of a Word
#rawDWord.%B1 := 16#FF;                 // byte 1 of a DWord
#rawDWord.%W0 := 16#1234;               // word 0 of a DWord
```

#### Indexed and Dynamic Array Access

```scl
FOR #i := 1 TO 8 DO
   "DB_Motors".Motor[#i].Sts_Running := FALSE;
END_FOR;
```

An index outside the declared array bounds causes a runtime programming error (handled by OB121 if present, otherwise per CPU behavior). Validate indexes derived from external data.

A function with a dynamic array parameter (`Array[*]`, available only in suitable optimized blocks and CPUs):

```scl
FUNCTION "FC_Average" : Real
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
   VAR_INPUT
      values : Array[*] of Real;
   END_VAR
   VAR_TEMP
      i   : DInt;
      sum : Real;
      n   : DInt;
   END_VAR
BEGIN
   #sum := 0.0;
   #n := UPPER_BOUND(ARR := #values, DIM := 1) - LOWER_BOUND(ARR := #values, DIM := 1) + 1;
   FOR #i := LOWER_BOUND(ARR := #values, DIM := 1) TO UPPER_BOUND(ARR := #values, DIM := 1) DO
      #sum := #sum + #values[#i];
   END_FOR;
   #FC_Average := #sum / DINT_TO_REAL(#n);
END_FUNCTION
```

### User-Defined Data Types (UDTs)

A **PLC data type** (UDT) is a named structure created under **PLC data types** in the project tree. It is defined once and used wherever the structure is needed: as the type of a DB variable, as an element of an array, or as a block interface parameter.

```scl
TYPE "UDT_Motor"
VERSION : 0.1
   STRUCT
      Cmd_Start   : Bool;
      Cmd_Stop    : Bool;
      Sts_Running : Bool;
      Sts_Fault   : Bool;
      Speed_SP    : Real;
      Speed_PV    : Real;
      RunHours    : UDInt;
   END_STRUCT;
END_TYPE
```

Benefits:

- **Consistency**: every motor, valve, or drive uses the same structure.
- **Maintainability**: adding a variable to the UDT updates all uses.
- **Interface clarity**: HMI faceplates and SCADA templates bind to one structure.
- **Fewer parameters**: one structured parameter replaces many scalar ones.

Changing a UDT marks dependent blocks and DBs as inconsistent. After recompiling, a download may reinitialize the affected data blocks, which resets actual values and retained data. Plan structural changes for a maintenance window, and check the update behavior in your CPU and TIA Portal version.

UDTs can also be placed in a project or global library as versioned **types**, so that a type update propagates through the project in a controlled way.

### Function Blocks, Instance DBs, and Multi-Instance

**Example**

A reusable motor function block with static memory (its data is kept in its instance DB):

```scl
FUNCTION_BLOCK "FB_Motor"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
   VAR_INPUT
      Start       : Bool;
      Stop        : Bool;    // TRUE = stop requested
      OverloadOK  : Bool;
   END_VAR
   VAR_OUTPUT
      Run         : Bool;
      Fault       : Bool;
   END_VAR
   VAR
      runLatch    : Bool;
      startDelay  : TON_TIME;   // IEC timer stored as a static (multi-)instance
   END_VAR
BEGIN
   #Fault := NOT #OverloadOK;
   #runLatch := (#Start OR #runLatch) AND NOT #Stop AND NOT #Fault;
   #startDelay(IN := #runLatch, PT := T#2s);
   #Run := #startDelay.Q;
END_FUNCTION_BLOCK
```

A parent function block that contains the motor block as a multi-instance (no separate DB for the motor):

```scl
FUNCTION_BLOCK "FB_Conveyor"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
   VAR_INPUT
      StartCmd   : Bool;
      StopCmd    : Bool;
      OverloadOK : Bool;
   END_VAR
   VAR_OUTPUT
      Running    : Bool;
   END_VAR
   VAR
      motor1     : "FB_Motor";   // multi-instance
   END_VAR
BEGIN
   #motor1(Start := #StartCmd, Stop := #StopCmd, OverloadOK := #OverloadOK);
   #Running := #motor1.Run;
END_FUNCTION_BLOCK
```

The call from OB1 uses an instance DB (here `"DB_Conveyor1"`) created when the call is inserted:

```scl
"DB_Conveyor1"(StartCmd   := "Start_PB",
               StopCmd    := NOT "Stop_PB_NC",
               OverloadOK := "Overload_OK");
"Motor_Contactor" := "DB_Conveyor1".Running;
```

The structure of `"DB_Conveyor1"` is dictated by `FB_Conveyor`, including the nested `motor1` data and the timer instance.

### Runtime Data Block Instructions

| Instruction | Purpose |
| --- | --- |
| `CREATE_DB` | Creates a data block in work or load memory at runtime |
| `READ_DBL` | Copies a DB from load memory to work memory |
| `WRIT_DBL` | Copies a DB from work memory to load memory |
| `DELETE_DB` | Deletes a runtime-created DB |
| `MOVE_BLK`, `MOVE_BLK_VARIANT` | Copy blocks of data between variables, including arrays and structures |
| `Serialize`, `Deserialize` | Convert structured data to and from byte arrays |
| `DataLogCreate`, `DataLogOpen`, `DataLogWrite` | Log data to CSV files on the memory card |

Availability and parameter details vary by CPU family and firmware.

### Monitoring and Testing

- In the DB editor, **Monitor all** adds a column of live values next to the start values.
- **Watch tables** monitor and modify tags and DB variables, including ones from different blocks, with trigger options (permanent or once).
- **Force tables** apply a fixed value to peripheral I/O addresses (`%I...:P`, `%Q...:P`). Forcing applies to I/O, not to ordinary DB variables.
- **Cross-references** (where-used) list every access to a tag or DB variable (read or write).
- **Compare** (offline versus online) shows structural differences between the project and the device.

### Data Consistency

- Access to a single elementary variable (for example an `Int` or `Real`) is consistent: it is read or written in one operation.
- Copying structures or arrays with assignment or `MOVE_BLK` is **not** atomic with respect to interrupt OBs. An interrupt OB can modify the source or destination mid-copy.
- When two OBs (for example OB1 and a cyclic interrupt OB) share a structure, use an agreed handshake (a "data valid" or sequence flag), disable and re-enable interrupts around the copy with `DIS_AIRT` and `EN_AIRT`, or exchange data through a single writer. [Behavior is CPU-dependent. Verify in the manual.]
- For PROFINET and other network exchanges, consistency is guaranteed only over the specified data length of the I/O or communication object.

### Design Patterns

| Pattern | Description |
| --- | --- |
| Structured equipment data | One UDT per equipment type (motor, valve, drive, PID loop), arranged in arrays inside a global DB |
| Interface DB | A global DB acts as the contract between PLC, HMI, and external systems, with only the needed variables exposed |
| Instance-per-device | One FB instance per physical device, with its state in the instance DB |
| Parameter and status separation | Separate structures for commands, parameters, and status, to simplify access rights |
| Recipe storage | Large recipe sets in load-memory-only DBs, with active recipe data copied to a work-memory structure |
| Constants for sizing | User constants define array sizes and limits, so one edit rescales the design |

### Naming Conventions

| Item | Convention | Example |
| --- | --- | --- |
| Input tag | Prefix or suffix indicating direction and signal type | `DI_Start_PB`, `AI_Tank_Level` |
| Output tag | Likewise | `DQ_Motor_Contactor`, `AQ_Valve_Pos` |
| Memory tag | Functional name, avoid generic names | `M_Auto_Mode` |
| Global DB | `DB_` plus subject | `DB_Motors` |
| Instance DB | `DB_` plus object | `DB_Conveyor1` |
| UDT | `UDT_` plus object type | `UDT_Motor` |
| FB, FC | `FB_`, `FC_` plus function | `FB_Motor`, `FC_Scaling` |
| Constants | Upper case | `MAX_MOTORS` |

Use consistent language, avoid special characters and spaces, and always fill in the comment column.

### Import, Export, and Bulk Editing

- **Tag tables** can be exported to and imported from Excel files, so that large I/O lists can be edited in a spreadsheet and re-imported. Check the column format required by your TIA Portal version.
- **External source files** (SCL for blocks, UDTs, and DBs) can be generated into blocks and blocks can be generated back to source, which supports review and code generation.
- **SimaticML (XML)** import and export, and the TIA Portal Openness API, allow scripted generation of tags, UDTs, and DBs for repetitive project structures.

### Common Pitfalls

- **Optimized DB with PUT/GET or absolute addressing**: remote partners cannot read an optimized DB by absolute address. Use a standard DB for such interfaces, or use symbolic protocols such as OPC UA.
- **Structure changes wiping values**: editing a UDT or a standard DB can reinitialize actual values and retained data on download. Back up values (snapshots, online backup) first.
- **Retain on the wrong data**: only `%M` tags and selected DB variables can be retentive, and retentive memory is limited.
- **Duplicate or overlapping addresses**: two tags mapped to the same absolute address, or overlapping I/O ranges, create hard-to-find bugs. Check compile messages and the address overview.
- **Hard-coded absolute addresses and DB numbers**: these break when layouts or numbering change.
- **Oversized strings**: `String` defaults to 254 characters (256 bytes), so declare `String[n]` with the real maximum.
- **Out-of-range array indexes**: these trigger programming errors. Clamp or validate indexes.
- **Uninitialized Temp variables**: Temp memory holds undefined data at block entry.
- **HMI flags forgotten**: variables not marked accessible, writable, or visible do not appear in HMI or OPC UA selection.
- **Endianness mistakes**: swapping bytes or words is required when exchanging data with little-endian systems.
- **Everything in bit memory**: global `%M` use scales poorly. Prefer structured DBs and UDTs.
- **Shared structure access across OBs without consistency measures**: this produces torn reads and writes.
- **Assuming all CPUs are identical**: availability of data types, retentive sizes, and DB features differs between S7-1200 and S7-1500, and between firmware versions.

### Decision Guide

```mermaid
flowchart TD
    A["Need to store a value"] --> B{"Directly tied to physical I/O or system bits?"}
    B -->|"Yes"| C["PLC tag (%I, %Q, %M) in a tag table"]
    B -->|"No"| D{"Used only during one block call?"}
    D -->|"Yes"| E["Temp variable (L stack)"]
    D -->|"No"| F{"Belongs to one FB instance?"}
    F -->|"Yes"| G["Static variable in the instance DB"]
    F -->|"No"| H{"Shared by several blocks, HMI, or other devices?"}
    H -->|"Yes"| I["Global DB, structured with UDTs"]
    H -->|"No"| J["Static variable or small global DB"]
    I --> K{"Remote partner needs absolute addresses?"}
    K -->|"Yes"| L["Standard (non-optimized) access"]
    K -->|"No"| M["Optimized access (default)"]
```

```mermaid
flowchart LR
    UDT["PLC data type (UDT)"] --> GDB["Global DB"]
    UDT --> FBI["FB interface (Input, Output, Static)"]
    UDT --> ARR["Array of UDT"]
    ARR --> GDB
    FB["Function block (FB)"] --> IDB["Instance DB"]
    FBI --> IDB
    FB --> MI["Multi-instance (inside a parent FB's instance DB)"]
    IDB --> HMI["HMI / OPC UA tags"]
    GDB --> HMI
    TAGS["PLC tags (%I, %Q, %M)"] --> HMI
```

**Key Points**

- PLC tags name absolute I/Q/M addresses and live in tag tables. Data blocks hold structured data with symbolic access.
- Global DBs are shared. Instance DBs belong to function block calls, and multi-instance nests child data inside the parent's instance DB.
- Optimized access is the default recommendation. Standard access is needed only when absolute addressing is required.
- Start values are stored with the project. Actual values live in work memory and can differ after runtime changes.
- Memory layout of standard DBs follows alignment rules, and array sizes follow $size = (U - L + 1) \times s$.
- UDTs give consistent, reusable structures, but structural changes can reinitialize data on download.
- Direct and tag-based access to I/O, retentive data handling, and consistency across OBs need explicit design.
- Use naming conventions, constants, and comments to keep large projects maintainable.

**Conclusion**

PLC tags handle the interface to physical signals and system bits, while data blocks (supported by UDTs and function block instances) organize everything else. A project built on structured, symbolic data with optimized access, deliberate retention, and clear naming is easier to extend, safer to modify, and simpler to connect to HMI, SCADA, and other controllers.

**Related Topics**

- Hardware configuration and device addressing
- Process image partitions and direct peripheral access
- Function blocks, functions, and multi-instance design
- User-defined data types and library types
- Retentive memory and memory reset behavior
- Download without reinitialization and project upgrade behavior
- OPC UA server configuration and data access
- S7 communication (PUT/GET) and Open User Communication
- Data logging, recipes, and load memory DBs
- Interrupt OBs and data consistency
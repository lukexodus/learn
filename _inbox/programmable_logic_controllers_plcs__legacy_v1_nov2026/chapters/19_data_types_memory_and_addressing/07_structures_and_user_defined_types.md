## Structures and User Defined Types


### Overview

A **structure** (`STRUCT`) is a composite data type that groups several variables, called **members** or **fields**, under one name. Each member can have a different data type, so a single structure can hold a `BOOL` command, a `REAL` setpoint, a `TIME` delay, a `STRING` name, and even other structures or arrays.

A **User Defined Type (UDT)**, called a **derived data type** in IEC 61131-3, is a type that the programmer declares once and then uses to create many variables. In IEC 61131-3 the declaration block is `TYPE ... END_TYPE`. Vendors use their own names for the same idea: Siemens calls it a **PLC data type** (or UDT in classic STEP 7), Rockwell calls it a **User-Defined Data Type**, and Mitsubishi GX Works calls it a **structure** in the label editor.

Structures and UDTs are the main tool for building data models that mirror the machine: one `ST_Motor` type describes every motor, one `ST_Valve` type describes every valve, and one `ST_Recipe` type describes every recipe.

**Key Points**

- A structure groups **heterogeneous** members. An array groups **homogeneous** elements. The two are combined often: an array of structures represents a collection of identical devices.
- A UDT is a **type definition**, not a variable. It uses no memory until a variable of that type is declared.
- Changing a UDT definition propagates to every variable of that type, which reduces duplication and errors but can also change memory layout, retained data, and communication mappings.
- Memory layout, alignment, padding, maximum nesting depth, and maximum size are **implementation-defined**. They differ by vendor, model, and firmware. Always verify against the target platform's documentation.
- Structures are the foundation of reusable function blocks, HMI tag models, and standardized interfaces between programs and external systems.

---

### Declaration Syntax

#### IEC 61131-3 structure declaration

```iecst
TYPE ST_Motor :
STRUCT
    Cmd       : BOOL;                  (* start command *)
    Running   : BOOL;                  (* running feedback *)
    Fault     : BOOL;                  (* fault status *)
    Speed_SP  : REAL := 50.0;          (* setpoint in percent, with default value *)
    Speed_PV  : REAL;                  (* measured speed *)
    RunHours  : DINT;                  (* accumulated run time in hours *)
    StartDly  : TIME := T#2s;          (* start delay *)
END_STRUCT
END_TYPE
```

Variables of this type are declared like any other type:

```iecst
VAR
    Pump1 : ST_Motor;
    Pump2 : ST_Motor;
    aFans : ARRAY[1..4] OF ST_Motor;
END_VAR
```

#### Member access

Members are accessed with the **dot operator**:

```iecst
Pump1.Cmd      := TRUE;
Speed          := Pump1.Speed_PV;
aFans[2].Fault := FALSE;
IF Pump2.Running AND NOT Pump2.Fault THEN
    ...
END_IF
```

**Output**

After `Pump1.Speed_SP` has not been written, the default from the type applies:

| Variable | Value |
| --- | --- |
| `Pump1.Cmd` | FALSE |
| `Pump1.Speed_SP` | 50.0 |
| `Pump1.StartDly` | `T#2s` |
| `Pump1.RunHours` | 0 |

#### Initialization of a structure variable

```iecst
VAR
    Pump3 : ST_Motor := (Cmd := FALSE, Speed_SP := 75.0, StartDly := T#5s);
END_VAR
```

Members not listed take the default value from the type declaration, or the data type's default (0, `FALSE`, empty string) if none is given. Some vendors write the initializer with different syntax, so check the platform.

#### Vendor syntax examples

| Platform | Where the type is defined | Notes |
| --- | --- | --- |
| CODESYS-based, Beckhoff TwinCAT | `DUT` (Data Unit Type) object containing `TYPE ... STRUCT ... END_STRUCT END_TYPE` | Supports `EXTENDS` for inheritance in the CODESYS V3 object model |
| Siemens TIA Portal (S7-1200/1500) | **PLC data type** in the project tree, edited in a table editor | Used in data blocks, block interfaces, and the HMI |
| Siemens STEP 7 classic (S7-300/400) | **UDT** block (`UDT1`, `UDT2`, ...) | Can be used to define data block layouts |
| Rockwell Studio 5000 (Logix) | **User-Defined** data type in the Controller Organizer | Members edited in a table. Used for tags |
| Mitsubishi GX Works3 | **Structure** in the global label or data type settings | Used in labels and function block interfaces |
| Omron Sysmac Studio | **Structure** in the data type editor | Supports nested structures and arrays |

---

### Structure Members: Types Allowed

| Member type | Example | Notes |
| --- | --- | --- |
| Elementary types | `BOOL`, `INT`, `DINT`, `REAL`, `TIME`, `STRING` | The most common case |
| Arrays | `Qty : ARRAY[1..3] OF REAL;` | Fixed bounds |
| Other structures | `Limits : ST_Limits;` | Nested structures |
| Enumerations | `State : E_State;` | Named integer constants |
| Function block instances | `Tmr : TON;` | Platform-dependent inside a `STRUCT` |
| Pointers or references | `Ptr : POINTER TO INT;` | Platform-dependent, avoid where possible |

[Inference] Restrictions on what a structure may contain differ by platform. For example, some platforms do not allow function block instances in a UDT, and Rockwell Logix limits some constructs when UDTs are used in message instructions or produced and consumed tags.

#### Nested structures

```iecst
TYPE ST_Limits :
STRUCT
    Lo   : REAL;
    Hi   : REAL;
    Dead : REAL;
END_STRUCT
END_TYPE

TYPE ST_AnalogIn :
STRUCT
    Raw    : INT;
    Eng    : REAL;
    Limits : ST_Limits;
    Alarm  : BOOL;
END_STRUCT
END_TYPE
```

Access chains the dot operator:

```iecst
Tank.Level.Limits.Hi := 90.0;
IF Tank.Level.Eng > Tank.Level.Limits.Hi THEN
    Tank.Level.Alarm := TRUE;
END_IF
```

Most platforms limit the **nesting depth**. [Inference] Deep nesting also makes HMI tag paths long and slows online monitoring, so keep the hierarchy shallow (two to three levels is typical).

---

### Memory Layout, Alignment, and Padding

A structure occupies contiguous memory with members stored **in declaration order**. Many platforms insert **padding** bytes so that multi-byte members start at addresses that are multiples of their size. This is called **alignment**.

The total size is:

$$S_{struct} = \sum_{i} S_i + P_{internal} + P_{trailing}$$

where $S_i$ is the size of each member, $P_{internal}$ is padding inserted between members, and $P_{trailing}$ is padding added at the end so that arrays of the structure stay aligned.

#### Alignment rule (typical for 4-byte-aligned CPUs)

A member of size $s$ (up to the maximum alignment $a_{max}$) is placed at an offset that is a multiple of $\min(s, a_{max})$. The padding needed before a member at current offset $o$ is:

$$p = (a - (o \bmod a)) \bmod a, \qquad a = \min(s, a_{max})$$

**Example: padding with a poor member order**

```iecst
TYPE ST_Bad :
STRUCT
    Flag1 : BOOL;     (* 1 byte *)
    Count : DINT;     (* 4 bytes, wants 4-byte alignment *)
    Flag2 : BOOL;     (* 1 byte *)
    Level : INT;      (* 2 bytes, wants 2-byte alignment *)
END_STRUCT
END_TYPE
```

| Member | Size | Offset | Padding before | Notes |
| --- | --- | --- | --- | --- |
| `Flag1` | 1 | 0 | 0 |  |
| `Count` | 4 | 4 | 3 | Aligned to a 4-byte boundary |
| `Flag2` | 1 | 8 | 0 |  |
| `Level` | 2 | 10 | 1 | Aligned to a 2-byte boundary |
| (end) |  | 12 | 0 | Size already a multiple of 4 |

Total: 12 bytes, of which 4 are padding. The member data adds up to only $1 + 4 + 1 + 2 = 8$ bytes.

**Example: reordered members**

```iecst
TYPE ST_Good :
STRUCT
    Count : DINT;     (* offset 0 *)
    Level : INT;      (* offset 4 *)
    Flag1 : BOOL;     (* offset 6 *)
    Flag2 : BOOL;     (* offset 7 *)
END_STRUCT
END_TYPE
```

| Member | Size | Offset |
| --- | --- | --- |
| `Count` | 4 | 0 |
| `Level` | 2 | 4 |
| `Flag1` | 1 | 6 |
| `Flag2` | 1 | 7 |

Total: 8 bytes, with no padding. Ordering members from largest to smallest usually reduces padding on platforms that pad.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" font-family="Arial, sans-serif" font-size="13">
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold">Structure Padding Comparison (svg_diagram)</text>
<text x="20" y="75" font-weight="bold">ST_Bad (12 B)</text>
<g stroke="#2b5d9b" fill="#e8f1fb">
<rect x="180" y="55" width="40" height="30" />
<rect x="260" y="55" width="160" height="30" />
<rect x="420" y="55" width="40" height="30" />
<rect x="500" y="55" width="80" height="30" />
</g>
<g stroke="#c0392b" fill="#fbe9e7">
<rect x="220" y="55" width="40" height="30" />
<rect x="460" y="55" width="40" height="30" />
</g>
<text x="200" y="75" text-anchor="middle">F1</text>
<text x="240" y="75" text-anchor="middle" font-size="11">pad</text>
<text x="340" y="75" text-anchor="middle">Count (4)</text>
<text x="440" y="75" text-anchor="middle">F2</text>
<text x="480" y="75" text-anchor="middle" font-size="11">pad</text>
<text x="540" y="75" text-anchor="middle">Level (2)</text>
<text x="20" y="165" font-weight="bold">ST_Good (8 B)</text>
<g stroke="#2f7d32" fill="#eaf6ea">
<rect x="180" y="145" width="160" height="30" />
<rect x="340" y="145" width="80" height="30" />
<rect x="420" y="145" width="40" height="30" />
<rect x="460" y="145" width="40" height="30" />
</g>
<text x="260" y="165" text-anchor="middle">Count (4)</text>
<text x="380" y="165" text-anchor="middle">Level (2)</text>
<text x="440" y="165" text-anchor="middle">F1</text>
<text x="480" y="165" text-anchor="middle">F2</text>
<text x="400" y="240" text-anchor="middle" font-size="12">Same members, different order: padding is removed by sorting largest to smallest.</text>
<text x="400" y="262" text-anchor="middle" font-size="12">Actual padding rules depend on the platform and compiler.</text>
</svg>

#### Platform behavior

| Platform | Layout behavior |
| --- | --- |
| CODESYS-based, TwinCAT | Compiler pads to natural alignment by default. A pack-mode attribute (for example `{attribute 'pack_mode' := '1'}`) can remove padding. |
| Siemens S7-300/400 and S7-1500 standard (non-optimized) blocks | Word and larger members are aligned to even byte offsets. `BOOL` members pack into bytes, and a byte boundary is inserted before the next non-`BOOL` member. |
| Siemens S7-1200/1500 optimized blocks | The compiler chooses the layout and absolute offsets are not available. Layout is not a stable interface. |
| Rockwell Logix | `BOOL` members are packed into hidden 32-bit `DINT` words. Members are aligned, and the total UDT size is rounded up. The controller sizes the UDT, and the tool displays the resulting size. |
| Mitsubishi, Omron | Structure layout and padding depend on the model and programming tool. |

**Key Points**

- Use a size function (for example `SIZEOF` where available) instead of computing sizes by hand. Padding rules change with compilers and firmware.
- When a structure maps onto a communication buffer, a message to another controller, or a file, use one of: explicit packing, an explicit padding member, or serialization into a byte array. Do not rely on the in-memory layout matching on both sides.

**Explicit reserved members for layout control**

```iecst
TYPE ST_Frame :
STRUCT
    Id      : UINT;
    Status  : BYTE;
    Spare1  : BYTE;       (* reserved to keep the next member word-aligned *)
    Value   : REAL;
END_STRUCT
END_TYPE
```

Reserved members also leave room for future additions without changing the offsets of later members. [Inference] Whether that is useful depends on how the structure is used externally.

---

### Whole-Structure Operations

#### Assignment

Two variables of the **identical structure type** can be assigned in one statement:

```iecst
Pump2 := Pump1;                (* copies every member *)
```

This copies all members, including nested structures and arrays. The two variables must use the same type definition. Two structures with identical members but different type names are not assignment compatible on strict compilers.

#### Initialization and reset

```iecst
Pump1 := Default_Motor;        (* a constant or template instance of ST_Motor *)
```

Keeping a template instance gives a one-line reset to known defaults.

#### Comparison

IEC 61131-3 does not define `=` for whole structures. Compare members individually, or compare raw memory with a function such as `MEMCMP` where available. Raw comparison also compares padding bytes, whose contents may be undefined. [Inference] Prefer member-wise comparison for reliability.

```iecst
Same := (A.Id = B.Id) AND (A.Status = B.Status) AND (ABS(A.Value - B.Value) < 0.001);
```

#### Partial assignment by an aggregate

```iecst
Pump1 := (Cmd := TRUE, Speed_SP := 60.0);    (* some compilers allow this; unspecified members may take defaults *)
```

Behavior for unspecified members varies by compiler.

---

### Structures as Interfaces

#### Passing structures to function blocks and functions

A structure can be passed as a single parameter, which shortens the interface compared with listing every member.

```iecst
FUNCTION_BLOCK FB_MotorCtrl
VAR_IN_OUT
    Motor : ST_Motor;
END_VAR
VAR_INPUT
    Enable : BOOL;
END_VAR

IF Enable AND NOT Motor.Fault THEN
    Motor.Running := Motor.Cmd;
ELSE
    Motor.Running := FALSE;
END_IF
END_FUNCTION_BLOCK
```

```iecst
Ctrl1(Motor := Pump1, Enable := Auto);
Ctrl2(Motor := Pump2, Enable := Auto);
```

The three parameter-passing modes affect behavior:

| Mode | Behavior |
| --- | --- |
| `VAR_INPUT` | Copy of the structure passed in (can cost scan time for large structures). Changes inside the block do not affect the caller. |
| `VAR_IN_OUT` | Passed by reference, so the block reads and writes the caller's variable directly. No copy. |
| `VAR_OUTPUT` | Block writes its own copy, which the caller reads. |

[Inference] Large structures passed by value in `VAR_INPUT` add copy time. Prefer `VAR_IN_OUT` for large structures, noting that on some platforms `VAR_IN_OUT` requires a variable (not a constant or expression) as the actual parameter.

#### Standardized device interfaces

A common pattern separates a device's data into groups by direction and purpose:

```iecst
TYPE ST_Valve_Cmd :
STRUCT
    Open     : BOOL;
    Close    : BOOL;
    Reset    : BOOL;
END_STRUCT
END_TYPE

TYPE ST_Valve_Sts :
STRUCT
    IsOpen   : BOOL;
    IsClosed : BOOL;
    Fault    : BOOL;
    Travel   : BOOL;
END_STRUCT
END_TYPE

TYPE ST_Valve_Cfg :
STRUCT
    TravelTimeout : TIME := T#10s;
    UsesFeedback  : BOOL := TRUE;
END_STRUCT
END_TYPE

TYPE ST_Valve :
STRUCT
    Cmd : ST_Valve_Cmd;
    Sts : ST_Valve_Sts;
    Cfg : ST_Valve_Cfg;
END_STRUCT
END_TYPE
```

This **Cmd / Sts / Cfg** separation (commands in, status out, configuration) makes the data model easy to document, easy to bind to HMI faceplates, and easy to interlock. The HMI writes only to `Cmd` and `Cfg`, the program writes only to `Sts`.

---

### Arrays of Structures

An array of structures represents a collection of identical devices or records.

```iecst
VAR CONSTANT
    NUM_VALVES : INT := 16;
END_VAR

VAR
    aValves : ARRAY[1..NUM_VALVES] OF ST_Valve;
    i       : INT;
END_VAR

FOR i := 1 TO NUM_VALVES DO
    ValveCtrl[i](Valve := aValves[i]);      (* one FB instance per valve *)
END_FOR
```

Size of the array:

$$S_{array} = N \times S_{struct}$$

**Example**

If `ST_Valve` occupies 12 bytes after alignment, `ARRAY[1..16] OF ST_Valve` occupies 192 bytes.

Many platforms impose a maximum size for a single data block, tag, or structure. For example, Siemens data blocks have a CPU-dependent size limit, and Logix tags have a size limit in addition to controller memory. [Inference] Check limits for the model when planning large arrays of structures.

---

### Modifying a Type: Versioning and Impact

Changing a UDT that is already in use can have wide effects. The impact depends on the platform.

| Change | Typical effect |
| --- | --- |
| Add a member at the end | Existing member offsets are preserved on some platforms, but the structure size changes. External mappings may need an update. |
| Insert or reorder members | Offsets of later members change. Retained values, stored recipes, and external mappings may become invalid. |
| Change a member's type or size | Offsets and total size change, and stored values may be reinterpreted or reset. |
| Rename a member | Symbolic references update automatically in many tools, but external references by name (HMI, OPC UA, historians) can break. |
| Delete a member | References to the member fail to compile or become invalid. |

**Key Points**

- After a UDT change, expect data blocks or tags of that type to be **reinitialized** or require an **initial value reload** on some platforms, so retentive data may be lost. [Inference] Siemens often requires data block reinitialization after layout changes in standard blocks, while optimized blocks can preserve values by name in some cases.
- Plan a **version member** in structures that are stored in files, exchanged with other systems, or retained across program updates.

```iecst
TYPE ST_Recipe :
STRUCT
    Version : UINT := 1;          (* increment when the layout changes *)
    Name    : STRING(20);
    Qty     : ARRAY[1..3] OF REAL;
    MixTime : TIME;
END_STRUCT
END_TYPE
```

A reader checks `Version` first and applies a conversion routine if it differs from the expected version.

---

### Enumerations and Related User Defined Types

Structures are one of several derived data types in IEC 61131-3.

| Derived type | Purpose | Example |
| --- | --- | --- |
| **Structure** (`STRUCT`) | Group of members with different types | `ST_Motor` |
| **Enumeration** | Named set of integer values | `(Idle, Starting, Running, Stopping, Faulted)` |
| **Array type** | Named array definition | `T_Temps10 : ARRAY[1..10] OF REAL` |
| **Subrange type** | Integer restricted to a range | `T_Percent : INT (0..100)` |
| **Alias** (type renaming) | New name for an existing type | `T_Speed : REAL` |
| **Union** (extension) | Overlays several views on the same memory | Platform-dependent |

#### Enumeration

```iecst
TYPE E_MotorState :
(
    Idle     := 0,
    Starting := 1,
    Running  := 2,
    Stopping := 3,
    Faulted  := 99
);
END_TYPE

VAR
    State : E_MotorState := E_MotorState.Idle;
END_VAR

CASE State OF
    E_MotorState.Idle:     ...
    E_MotorState.Starting: ...
    E_MotorState.Running:  ...
END_CASE
```

Enumerations replace "magic numbers" with names, which makes state machines readable. The underlying integer size, scope rules (qualified or unqualified names), and conversion rules to integers vary by platform. [Inference] Some platforms require an explicit conversion to and from `INT`. Siemens classic and Logix do not provide a native enumeration type in all versions, so state names are often defined as constants or tag aliases.

#### Subrange and alias types

```iecst
TYPE T_Percent : INT (0..100); END_TYPE
TYPE T_Flow    : REAL;         END_TYPE
```

Aliases document intent and make a later type change (for example `REAL` to `LREAL`) a one-line edit. Subrange checking at run time is implementation-defined.

#### Unions (overlay)

A union lets different data types occupy the same memory, which is a common way to reinterpret bits, for example viewing a `REAL` as a `DWORD`.

```iecst
TYPE U_RealBits :
UNION
    AsReal  : REAL;
    AsDword : DWORD;
    AsBytes : ARRAY[0..3] OF BYTE;
END_UNION
END_TYPE
```

`UNION` is a vendor extension supported by CODESYS and TwinCAT and not part of the core IEC standard on every platform. Byte order follows the CPU's endianness, so the layout of `AsBytes` is not portable between platforms of different endianness.

**Output**

For `AsReal := 25.0`:

| View | Value |
| --- | --- |
| `AsReal` | 25.0 |
| `AsDword` | `16#41C80000` |
| `AsBytes` (little-endian CPU) | `[16#00, 16#00, 16#C8, 16#41]` |
| `AsBytes` (big-endian CPU) | `[16#41, 16#C8, 16#00, 16#00]` |

---

### Bit-Packed Structures and Status Words

Many devices and protocols expose a status word where each bit has a meaning. A structure of `BOOL` members is more readable, but its memory layout differs from a packed word.

```iecst
TYPE ST_DriveStatus :
STRUCT
    Ready     : BOOL;
    Running   : BOOL;
    Fault     : BOOL;
    AtSpeed   : BOOL;
END_STRUCT
END_TYPE
```

Mapping between a packed `WORD` from a drive and a `BOOL` structure is done with explicit code, not by overlaying memory:

```iecst
Sts.Ready   := (RawWord AND 16#0001) <> 0;
Sts.Running := (RawWord AND 16#0002) <> 0;
Sts.Fault   := (RawWord AND 16#0004) <> 0;
Sts.AtSpeed := (RawWord AND 16#0008) <> 0;
```

**Output**

For `RawWord = 16#000B` (`2#0000_1011`):

| Member | Value |
| --- | --- |
| `Ready` | TRUE |
| `Running` | TRUE |
| `Fault` | FALSE |
| `AtSpeed` | TRUE |

**Reasons to avoid overlaying a `BOOL` structure on a word**

- `BOOL` storage may be one bit, one byte, or a bit in a 32-bit word, depending on the platform.
- Padding may separate members.
- Endianness and word order differ between systems.

Use an explicit pack and unpack function for any interface that has a documented bit layout.

---

### Data Exchange Considerations

When a structure crosses a boundary (PLC to HMI, SCADA, another PLC, a database, or a protocol like Modbus, OPC UA, or EtherNet/IP), agree on:

1. **Member order, types, and sizes.**
2. **Padding and alignment** on both sides.
3. **Byte order and word order** for multi-byte members.
4. **Representation of `BOOL`, `STRING`, and `TIME`** (these differ widely).
5. **Version** of the structure definition.
6. **Update consistency**: a structure transmitted in several frames can be read half-old, half-new.

#### Rockwell produced and consumed tags and messaging

Logix controllers exchanging a UDT must have **identical UDT definitions** (same members, order, and types) on both ends, and the tool may check a signature. Changing the UDT on one controller without updating the other breaks the connection.

#### OPC UA

An OPC UA server can expose a PLC structure as a **structured data type** with named fields, which clients read as a single object. The server's type description is the contract. Changing the structure changes the type, so clients may need to re-read the type definition.

#### Consistent update

A structure that is written by one task and read by another should be copied as a unit. Use an indivisible copy instruction (for example `UMOVE_BLK` on Siemens, or `CPS` on Rockwell) or a handshake with a "data valid" flag.

```iecst
(* Writer: fill the staging copy, then publish with a valid flag *)
Staging.Value  := NewValue;
Staging.Status := NewStatus;
Published      := Staging;          (* may not be atomic: protect if read by another task *)
PublishedValid := TRUE;
```

[Inference] Whole-structure assignment is typically not guaranteed to be atomic across tasks. Use the platform's documented method for task-safe data exchange.

**Serialization for portability**

When two systems do not share a type definition, convert the structure to a defined byte sequence (a **frame**) member by member, with fixed byte order and explicit field widths, and parse it the same way on the other side. This avoids relying on in-memory layout.

```iecst
(* Serialize: 16-bit ID (big-endian), 8-bit status, 32-bit REAL (big-endian) *)
abFrame[0] := UINT_TO_BYTE(SHR(Rec.Id, 8));
abFrame[1] := UINT_TO_BYTE(Rec.Id AND 16#00FF);
abFrame[2] := Rec.Status;
(* REAL bytes appended by a bit-reinterpretation method *)
```

---

### Design Patterns

#### Device template (one type, many instances)

Define one type per device class, fill an array of that type, and use one function block per device. A new device means a new array element, not new code.

#### Command / Status / Config separation

As in the valve example, grouping by direction makes it clear which side owns each member and simplifies HMI binding and security.

#### Parameter set (recipe) and active copy

Store configurations in an array of `ST_Recipe` (the library), copy the selected one into an `Active` structure, and run the process only from `Active`. This isolates the running process from edits to stored recipes.

#### Alarm and event records

```iecst
TYPE ST_Alarm :
STRUCT
    Id        : UINT;
    Active    : BOOL;
    Acked     : BOOL;
    Stamp     : DT;
    Value     : REAL;
END_STRUCT
END_TYPE

VAR
    aAlarms : ARRAY[1..64] OF ST_Alarm;
END_VAR
```

Each alarm is a record. The array forms the alarm table, and a circular index forms an event history.

#### Naming conventions

| Element | Common convention | Example |
| --- | --- | --- |
| Structure type | Prefix `ST_` or suffix `_t` | `ST_Motor` |
| Enumeration type | Prefix `E_` | `E_MotorState` |
| Array type | Prefix `T_` or `A_` | `T_Temps10` |
| Union type | Prefix `U_` | `U_RealBits` |
| Member | Clear noun, units in the name or comment | `Speed_PV`, `Temp_degC` |

Consistent names make HMI tag paths and diagnostics easier to read.

---

### Worked Example: Pump Station Data Model

**Problem.** A station has three identical pumps. Each pump has a command set, a status set, a configuration set, and statistics. The program must start a pump only if it is enabled and not faulted, accumulate run hours, and expose each pump to an HMI as a single tag.

```iecst
TYPE ST_PumpCmd :
STRUCT
    Start   : BOOL;
    Stop    : BOOL;
    Reset   : BOOL;
END_STRUCT
END_TYPE

TYPE ST_PumpSts :
STRUCT
    Running  : BOOL;
    Fault    : BOOL;
    Ready    : BOOL;
    RunSecs  : UDINT;
END_STRUCT
END_TYPE

TYPE ST_PumpCfg :
STRUCT
    Enabled   : BOOL := TRUE;
    StartDly  : TIME := T#3s;
    MaxStarts : UINT := 10;      (* per hour *)
END_STRUCT
END_TYPE

TYPE ST_Pump :
STRUCT
    Cmd : ST_PumpCmd;
    Sts : ST_PumpSts;
    Cfg : ST_PumpCfg;
END_STRUCT
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_Pump
VAR_IN_OUT
    P : ST_Pump;
END_VAR
VAR_INPUT
    RunFb  : BOOL;                  (* run feedback from the contactor *)
    OneSec : BOOL;                  (* one-second pulse *)
END_VAR
VAR_OUTPUT
    Contactor : BOOL;
END_VAR
VAR
    DlyTmr : TON;
END_VAR

P.Sts.Ready := P.Cfg.Enabled AND NOT P.Sts.Fault;

IF P.Cmd.Reset THEN
    P.Sts.Fault := FALSE;
    P.Cmd.Reset := FALSE;
END_IF

DlyTmr(IN := P.Cmd.Start AND P.Sts.Ready AND NOT P.Cmd.Stop, PT := P.Cfg.StartDly);
Contactor := DlyTmr.Q;

P.Sts.Running := RunFb;

(* Fault if commanded but no feedback after the start delay plus a margin *)
IF Contactor AND NOT RunFb AND (DlyTmr.ET >= P.Cfg.StartDly) THEN
    P.Sts.Fault := TRUE;
END_IF

IF P.Sts.Running AND OneSec THEN
    P.Sts.RunSecs := P.Sts.RunSecs + 1;
END_IF
END_FUNCTION_BLOCK
```

```iecst
VAR
    aPumps  : ARRAY[1..3] OF ST_Pump;
    aCtrl   : ARRAY[1..3] OF FB_Pump;
    aRunFb  : ARRAY[1..3] OF BOOL;
    aCont   : ARRAY[1..3] OF BOOL;
    i       : INT;
END_VAR

FOR i := 1 TO 3 DO
    aCtrl[i](P := aPumps[i], RunFb := aRunFb[i], OneSec := Clock1s, Contactor => aCont[i]);
END_FOR
```

**Output**

| Condition | `Contactor` | `Sts.Fault` | Note |
| --- | --- | --- | --- |
| `Cfg.Enabled` FALSE, `Cmd.Start` TRUE | FALSE | FALSE | `Ready` is FALSE, so the start is blocked |
| Start commanded, feedback arrives within 3 s | TRUE after 3 s | FALSE | Normal start |
| Start commanded, no feedback after the delay | TRUE | TRUE | Fault latched until `Cmd.Reset` |

Run time: at 3,600 one-second pulses while running, `Sts.RunSecs` increases by 3,600, which is

$$\frac{3600}{3600} = 1 \text{ hour.}$$

Adding a fourth pump needs only a larger array bound and constant, not new logic.

---

### Selecting a Data Organization

```mermaid
flowchart TD
    A[Related data to organize] --> B{Same data type for every item?}
    B -- Yes --> C{Same item repeated many times?}
    C -- Yes --> D[Use ARRAY of the elementary type]
    C -- No --> E[Use separate variables]
    B -- No --> F[Define a STRUCT with named members]
    F --> G{Multiple identical devices or records?}
    G -- Yes --> H[Array of STRUCT with a constant size]
    G -- No --> I[Single STRUCT variable]
    H --> J{Shared with another system?}
    I --> J
    J -- Yes --> K[Fix layout: order, padding, byte order, version member]
    J -- No --> L[Let the compiler manage layout]
    K --> M[Document the type and keep one definition in a library]
    L --> M
```

---

### Testing Strategies

1. **Default values:** declare an instance with no initializer and confirm each member takes its documented default.
2. **Size and layout:** read the size from the compiler (`SIZEOF` or the tool's display) and compare with the expected value, especially after changing a type.
3. **Whole-structure copy:** copy a filled structure to another instance and compare every member.
4. **Nested access:** write and read at every nesting level, including array members inside structures.
5. **Type change impact:** after changing a UDT, check retained values, HMI bindings, OPC UA types, messaging, and stored files.
6. **Boundary members:** test minimum and maximum values for each member type, and the longest string.
7. **Interface test:** send a structure with a known pattern to the other system and confirm the decoded field values, including byte order and padding.
8. **Concurrent access:** verify that a structure updated in one task and read in another is never used half-updated.
9. **Download and restart:** check structure contents after power cycle, STOP to RUN, and program download, according to retention settings.

---

### Common Pitfalls

- Assuming the memory layout of a structure is identical across platforms, compilers, or optimization settings.
- Overlaying a structure on a communication buffer without accounting for padding, `BOOL` packing, and byte order.
- Reordering or inserting members in a type that is retained, stored, or exchanged, which silently shifts offsets and corrupts data.
- Passing large structures by value into function blocks, adding scan time, instead of using a reference parameter.
- Comparing whole structures with raw memory comparison and getting false mismatches from padding bytes.
- Deeply nesting structures, which makes tag paths long and monitoring slow.
- Forgetting that a UDT change can reinitialize data blocks or tags and erase retained values.
- Mismatched UDT definitions between controllers that exchange data (for example produced and consumed tags).
- Storing too many fields in one structure and exceeding block or tag size limits.
- Using the same structure for commands and status, so the HMI and the program overwrite each other's data.
- Assuming whole-structure assignment is atomic and reading it from another task mid-update.
- Treating `UNION` byte views as portable between processors of different endianness.

---

### Best Practices Checklist

- Define one type per device or record class, and keep all type definitions in a single, version-controlled library.
- Separate commands, status, and configuration into sub-structures, and let each side write only its own part.
- Order members from largest to smallest where padding matters, and add reserved members when a layout must stay stable.
- Add a `Version` member to any structure that is stored, retained across updates, or exchanged with other systems.
- Use `VAR_IN_OUT` for large structures passed to function blocks.
- Use enumerations for states and modes instead of numeric literals.
- Use named constants for array sizes and loop bounds.
- Serialize structures explicitly (fixed byte order and field widths) when exchanging with systems that do not share the type definition.
- Keep nesting shallow, and use clear member names with units noted in the name or comment.
- Test after every type change, and plan how retained data, HMI bindings, and external mappings are migrated.
- Check platform limits (maximum structure size, nesting depth, allowed member types, alignment rules, retention behavior) in the manufacturer's documentation, since they vary by vendor, model, and firmware.

---

**Conclusion**

Structures and user defined types let a PLC program model real equipment and records as single, named data objects, with members of mixed types, nested groups, and arrays, all defined once and reused many times. Combined with arrays, enumerations, and function blocks that take structures as parameters, they make programs shorter, easier to maintain, and easier to connect to HMIs and other systems. Using them well requires attention to memory layout and padding, the impact of changing a type that is already deployed, atomicity of updates between tasks, and explicit serialization when data crosses system boundaries. Because layout rules, size limits, nesting depth, initialization syntax, and retention behavior differ across vendors and firmware, each design should be validated against the target controller's documentation.

**Related Topics**

- Arrays
- Enumerations, subranges, and type aliases
- Bit, byte, word, and double word memory units
- Endianness and word order in industrial protocols
- Function blocks, instances, and interface design (`VAR_IN_OUT`)
- Unions, pointers, and memory overlays
- Recipe management and data logging
- HMI tag models, faceplates, and OPC UA structured data types
- Produced and consumed tags and messaging between controllers
- Library management and version control of PLC types
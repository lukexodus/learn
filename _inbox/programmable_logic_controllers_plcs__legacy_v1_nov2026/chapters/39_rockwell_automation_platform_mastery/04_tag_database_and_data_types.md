## Tag Database and Data Types


### Overview

Rockwell Automation's Logix 5000 controller family (ControlLogix, CompactLogix, GuardLogix, Compact GuardLogix, and SoftLogix) programmed with Studio 5000 Logix Designer uses a **tag-based**, symbolic memory model. Programmers name and type their data instead of manipulating fixed numeric memory addresses. The set of all named data items, their data types, scopes, and properties held in a controller project is the **tag database**.

This reference covers:

- The tag-based addressing model and how it differs from legacy file-based addressing
- Tag anatomy, naming rules, tag types, and scope
- Elementary, predefined, user-defined, add-on-defined, and module-defined data types
- Memory allocation and alignment
- Arrays, bit-level addressing, and strings
- Type conversion, display styles, and data protection
- Import/export, online editing, and legacy mapping
- Best practices, troubleshooting, and a worked data-model example

> Behavior described here may vary by controller family, firmware revision, and Studio 5000 Logix Designer version. Items that depend on version are flagged, and the product release notes and manuals for your exact revision remain the authority.

### Tag-Based Addressing Model

In legacy file-based platforms (PLC-5, SLC 500, MicroLogix), data lived in numbered files with fixed addresses such as `N7:0/3` or `B3:1/5`. In Logix 5000 controllers:

- The programmer **names** the data (`Pump01_Run`, `Tank1.Level`) and chooses a **data type**.
- The controller allocates and manages the memory. The programmer does not choose or see physical addresses.
- Logic references the tag name directly (symbolic addressing).
- External systems (HMI, SCADA, OPC, other controllers) address the same symbolic name over EtherNet/IP/CIP.

| Aspect | File-based (SLC/PLC-5) | Tag-based (Logix 5000) |
| --- | --- | --- |
| Addressing | Numeric `N7:0` | Symbolic `Tank1.Level` |
| Memory allocation | Programmer-defined files | Controller-managed |
| Structured data | Limited | UDTs, arrays, nesting |
| Self-documentation | Descriptions optional | Name is the documentation |
| Scope | Global only | Controller and program scope |

### Anatomy of a Tag

Every tag in the database carries a set of properties. Some are shown in the **Edit Tags** grid and others in the **Tag Properties** dialog.

| Property | Description |
| --- | --- |
| Name | Symbolic identifier used in logic |
| Description | Free-text documentation, optionally displayed in logic |
| Type | Base, Alias, Produced, or Consumed |
| Alias For | Target tag when Type is Alias |
| Data Type | Elementary, predefined, user-defined, add-on-defined, or module-defined |
| Scope | Controller or a specific program (or an AOI for its parameters and local tags) |
| Style (Radix) | Display format only (Decimal, Hex, Binary, Float, ASCII, etc.) |
| External Access | Read/Write, Read Only, or None (version-dependent) |
| Constant | Prevents logic writes when enabled (version-dependent) |
| Dimensions | Array size (up to three dimensions) |
| Usage | Input, Output, InOut, or Local, for AOI/program parameters |

### Tag Naming Rules and Conventions

**Rules enforced by the software (Logix 5000):**

- Up to 40 characters.
- Letters, digits, and underscores only.
- Must start with a letter or underscore, not a digit.
- No consecutive underscores and no trailing underscore.
- Not case-sensitive: `Motor_Run` and `MOTOR_RUN` are the same tag.
- Cannot duplicate a name within the same scope, or collide with instruction mnemonics and reserved words.

**Recommended conventions (organizational, not enforced):**

- Use a consistent hierarchy: `Area_Equipment_Function`, for example `Pkg_Filler01_RunCmd`.
- Prefer one UDT instance per equipment item over many loose tags: `Filler01.Cmd.Start`.
- Use prefixes or suffixes for UDT names (`UDT_Motor` or `Motor_T`), consistently.
- Put units in names or descriptions: `Tank1_Level_mm`, `Pump_Speed_RPM`.
- Never rely on case to distinguish tags.

### Tag Types

**Base tags** store the data themselves. They are the standard tag type and the only type that owns memory directly. Message (MSG) tags, timers, counters, and arrays are all base tags.

**Alias tags** are another name for a base tag, a member of a structure, a bit of a tag, or another alias. They take the data type of their target and do not allocate separate data memory.



```
Alias Tag Name:   Pump01_RunFb
Alias For:        Local:3:I.Data.4        (BOOL)

Alias Tag Name:   Pump01_RunCmd
Alias For:        Local:2:O.Data.2        (BOOL)
```

Aliases are typically used to give I/O points meaningful names. Logic can be written before the physical I/O mapping is finalized, then the alias is retargeted. Changing the target changes behavior everywhere the alias is used.

**Produced tags** are controller-scope tags broadcast to other controllers over a network (EtherNet/IP, ControlNet) using connections.

**Consumed tags** are controller-scope tags that receive data from another controller's produced tag. The consumed tag's data type must match the producer's (typically the same UDT definition, same size and layout).

Guidelines for produced/consumed tags (verify against the manual for your version):

- Use controller scope.
- Typically use DINT, REAL, arrays of these, or UDTs built from them.
- Keep data small. Each tag is limited by the connection payload (on the order of several hundred bytes, which varies by network and controller).
- Include a heartbeat or status member to detect stale data.

### Tag Scope

**Controller scope (global)** tags are visible to all programs, tasks, and external communications. Use them for I/O alias targets, produced/consumed tags, MSG tags, and data shared across programs.

**Program scope (local)** tags are visible only inside one program's routines. Use them as the default for equipment data, intermediate values, and timers.

**Scope resolution:** when a program-scope tag and a controller-scope tag share a name, logic inside that program resolves to the program-scope tag.

```mermaid
flowchart TD
    A["Routine references tag name"] --> B{"Program-scope tag with this name exists?"}
    B -- Yes --> C["Use program-scope tag"]
    B -- No --> D{"Controller-scope tag with this name exists?"}
    D -- Yes --> E["Use controller-scope tag"]
    D -- No --> F["Verification error: undefined tag"]
```

**External access to program-scope tags:** HMIs, MSG instructions, and OPC/FactoryTalk Linx clients reference program-scope tags with a qualifier such as `Program:MainProgram.Tag_Name`. Controller-scope tags need no qualifier.

**Program Parameters** (available in newer Studio 5000 versions) let programs expose Input, Output, and Public data to one another without making the data controller-scope.

**Add-On Instruction scope:** AOI parameters (Input, Output, InOut) and Local tags live inside the AOI definition. Each AOI instance tag holds its own copy of these members. Input parameters are passed by value, while InOut parameters are passed by reference.

### Tag Database Organization in Studio 5000 Logix Designer

The Controller Organizer presents the database in these locations:

- **Controller Tags** holds controller-scope tags and the module-defined I/O tags.
- **Program Tags** holds program-scope tags for each program under a task.
- **Assets > Data Types** holds User-Defined, Strings, Add-On-Defined, Predefined, and Module-Defined types.
- **Tag Browser / Edit Tags grid** supports sorting, filtering, bulk edit, and a Monitor Tags tab for live values.
- **Cross Reference** shows every place a tag is read or written.

```mermaid
flowchart TD
    C["Controller Project"] --> CT["Controller Tags (global scope)"]
    C --> IO["I/O Configuration - module-defined tags"]
    C --> DT["Data Types"]
    C --> T["Tasks"]
    T --> P["Program"]
    P --> PT["Program Tags (local scope)"]
    P --> R["Routines"]
    DT --> U["User-Defined"]
    DT --> PR["Predefined"]
    DT --> M["Module-Defined"]
    DT --> A["Add-On-Defined"]
    DT --> S["Strings"]
```

### Elementary (Atomic) Data Types

| Type | Size | Range / Notes |
| --- | --- | --- |
| BOOL | 1 bit (a standalone BOOL tag occupies 32 bits of memory) | 0 or 1 |
| SINT | 8-bit signed | −128 to 127 |
| INT | 16-bit signed | −32,768 to 32,767 |
| DINT | 32-bit signed | −2,147,483,648 to 2,147,483,647 |
| LINT | 64-bit signed | $-2^{63}$ to $2^{63}-1$ (version/controller-dependent) |
| USINT / UINT / UDINT / ULINT | Unsigned 8/16/32/64-bit | 0 to $2^{n}-1$ (version/controller-dependent; limited instruction support) |
| REAL | 32-bit IEEE 754 single precision | Approximately ±1.18×10⁻³⁸ to ±3.40×10³⁸ |
| LREAL | 64-bit IEEE 754 double precision | Approximately ±2.23×10⁻³⁰⁸ to ±1.80×10³⁰⁸ (version/controller-dependent) |

For an $n$-bit signed integer, the range is:

$$-2^{n-1} \le x \le 2^{n-1}-1$$

[Version-dependent] Support for LINT, LREAL, and the unsigned types, and the set of instructions that accept them, differs by Studio 5000 version and controller family. Confirm in the release notes and instruction reference.

**DINT is the native, preferred integer type.** Logix controllers operate natively on 32-bit values. SINT and INT usually convert to and from DINT internally, and a standalone SINT or INT tag still consumes 4 bytes. Use SINT/INT mainly for protocol or module compatibility, packed arrays, or structure layout.

### Memory Allocation and Alignment

The controller allocates tag memory in 4-byte (32-bit) units. Inside structures and arrays, packing and alignment rules apply:

- Standalone BOOL, SINT, INT, and DINT tags each occupy at least 4 bytes.
- SINT and INT arrays are packed, then the total array size is rounded up to a 4-byte boundary.
- BOOL arrays are allocated in 32-bit blocks, so the number of elements is rounded up to a multiple of 32.
- In a UDT, BOOL members share a hidden host integer (SINT/INT/DINT), INT members align to 2-byte offsets, and DINT/REAL members align to 4-byte offsets.
- Total structure size is rounded up to a multiple of 4 bytes.

Approximate array size, where $n$ is the element count and $s$ is the element size in bytes:

$$\text{bytes} = 4\left\lceil \frac{n \cdot s}{4} \right\rceil$$

[Layout details can vary by controller family and software version. The UDT editor displays the actual data type size.]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 270" width="640" height="270" role="img" aria-labelledby="udtlayout">
<title id="udtlayout">UDT Memory Layout (svg_diagram)</title>
<rect width="640" height="270" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Illustrative UDT Memory Layout (svg_diagram)</text>
<text x="162" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Byte 0</text>
<text x="287" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Byte 1</text>
<text x="412" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Byte 2</text>
<text x="537" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Byte 3</text>
<text x="10" y="92" font-family="Arial, sans-serif" font-size="12" fill="#111111">Offset 0</text>
<text x="10" y="142" font-family="Arial, sans-serif" font-size="12" fill="#111111">Offset 4</text>
<text x="10" y="192" font-family="Arial, sans-serif" font-size="12" fill="#111111">Offset 8</text>
<rect x="100" y="65" width="125" height="44" fill="#cfe8ff" stroke="#333333" />
<text x="162" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Hidden host SINT</text>
<text x="162" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Run=b0, Fault=b1</text>
<rect x="225" y="65" width="125" height="44" fill="#d8f5d0" stroke="#333333" />
<text x="287" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Mode</text>
<text x="287" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SINT</text>
<rect x="350" y="65" width="250" height="44" fill="#ffe9b8" stroke="#333333" />
<text x="475" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Speed (INT)</text>
<text x="475" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">2-byte aligned</text>
<rect x="100" y="115" width="500" height="44" fill="#f3d1f5" stroke="#333333" />
<text x="350" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Setpoint (DINT)</text>
<text x="350" y="149" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">4-byte aligned</text>
<rect x="100" y="165" width="500" height="44" fill="#ffd6d6" stroke="#333333" />
<text x="350" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Actual (REAL)</text>
<text x="350" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">IEEE 754 single precision</text>
<text x="320" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Total size: 12 bytes (multiple of 4)</text>
</svg>

### Predefined Structured Data Types

Predefined types are built into Studio 5000 Logix Designer. Common ones:

| Type | Purpose | Key members |
| --- | --- | --- |
| TIMER | On-delay/off-delay/retentive timers | `.PRE`, `.ACC` (DINT, milliseconds); `.EN`, `.TT`, `.DN` |
| COUNTER | Up/down counters | `.PRE`, `.ACC` (DINT); `.CU`, `.CD`, `.DN`, `.OV`, `.UN` |
| CONTROL | Array/file/sequencer instructions | `.LEN`, `.POS`, `.EN`, `.DN`, `.ER`, and others |
| MESSAGE | MSG instruction | Configuration, status, and error members |
| STRING | Character data | `.LEN` (DINT), `.DATA` (SINT[82]) |
| PID / PIDE | PID instructions | Many configuration and status members |
| AXIS_*, MOTION_GROUP | Motion control | Axis and group configuration/status |
| ALARM_DIGITAL / ALARM_ANALOG | Built-in alarms | Condition and acknowledgment members |

**TIMER status bits** are packed in a control word: `.EN` is bit 31, `.TT` is bit 30, and `.DN` is bit 29. **COUNTER** bits are `.CU` (31), `.CD` (30), `.DN` (29), `.OV` (28), and `.UN` (27).

**Example**



```
XIC(Start_PB)TON(Fill_Timer,?,?);
```

`Fill_Timer` is a TIMER tag. Its members are used directly in logic, for example `Fill_Timer.PRE := 5000;` in Structured Text for a 5-second preset, or `Fill_Timer.DN` as a rung condition.

### User-Defined Data Types

A **User-Defined Data Type (UDT)** is a custom structure composed of members of any permitted data type, including BOOL, integers, REAL, STRING, arrays, and other UDTs.

**Why use UDTs:**

- One tag instance represents a whole piece of equipment (motor, valve, drive, recipe).
- Changing the UDT definition updates every instance.
- Arrays of UDTs let loops and indirect addressing handle many identical devices.
- UDT instances map cleanly to HMI faceplates and Add-On Instruction parameters.

**Creating a UDT:**

1. In the Controller Organizer, expand **Assets > Data Types**, right-click **User-Defined**, and choose **New Data Type**.
2. Name the type and add members: name, data type, style, and description.
3. For array members, set the dimension (one-dimensional is the common restriction in UDT members; verify for your version).
4. Check the displayed size, then **Apply** or **OK**.
5. Create tags of that data type.

**Example**

Layered `Cmd`, `Sts`, and `Cfg` sub-structures keep data organized:



```
UDT_Motor_Cmd
    Start        BOOL
    Stop         BOOL
    Reset        BOOL
    AutoMode     BOOL

UDT_Motor_Sts
    Running      BOOL
    Faulted      BOOL
    Ready        BOOL
    RunHours     REAL

UDT_Motor_Cfg
    StartDelay_ms  DINT
    MaxCurrent_A   REAL

UDT_Motor
    Cmd   UDT_Motor_Cmd
    Sts   UDT_Motor_Sts
    Cfg   UDT_Motor_Cfg
```

Tag declaration and use:



```
Tag Name:  Motors     Data Type: UDT_Motor     Dimensions: 10
```

Ladder (neutral text), where `Idx` is a DINT tag:



```
XIC(Motors[Idx].Cmd.Start)XIO(Motors[Idx].Sts.Faulted)OTE(Motors[Idx].Sts.Running);
```

Structured Text:



```
FOR Idx := 0 TO 9 DO
    IF Motors[Idx].Cmd.Stop = 1 THEN
        Motors[Idx].Cmd.Start := 0;
    END_IF;
END_FOR;
```

**Hidden host members:** when a UDT contains BOOL members, Studio 5000 creates hidden host members (names such as `ZZZZZZZZZZUDT_Motor_Cmd0`) to store them. Do not reference or edit these directly. In an L5X export they appear with `Hidden="true"`. The following is illustrative, and attributes vary by schema revision:

```xml
<DataType Name="UDT_Motor_Cmd" Family="NoFamily" Class="User">
  <Members>
    <Member Name="ZZZZZZZZZZUDT_Motor_Cmd0" DataType="SINT" Dimension="0" Radix="Decimal" Hidden="true" ExternalAccess="Read/Write"/>
    <Member Name="Start" DataType="BIT" Dimension="0" Radix="Decimal" Hidden="false" Target="ZZZZZZZZZZUDT_Motor_Cmd0" BitNumber="0" ExternalAccess="Read/Write"/>
    <Member Name="Stop"  DataType="BIT" Dimension="0" Radix="Decimal" Hidden="false" Target="ZZZZZZZZZZUDT_Motor_Cmd0" BitNumber="1" ExternalAccess="Read/Write"/>
  </Members>
</DataType>
```

**Editing a UDT:**

- Changing a UDT alters the memory layout of all instances. Existing values may be reorganized or reset depending on the change.
- Many UDT edits are restricted or require special handling when online [version-dependent]. Plan structural changes offline.
- A UDT shared with a consumed tag, an HMI, or another controller must remain identical on both ends. Mismatched sizes or layouts typically produce connection or data-interpretation problems.
- Member order affects layout and total size. Group same-size members to minimize padding.

### Add-On-Defined and Module-Defined Data Types

**Add-On-Defined data types** are created automatically for each **Add-On Instruction (AOI)**. The AOI's name becomes the data type of its instance tags, and its Input, Output, InOut, and Local members form the structure. They are managed through the AOI definition, not the User-Defined folder.

**Module-defined data types** are generated when an I/O module is added to the I/O Configuration. They describe the module's input, output, and configuration data and are read-only. Typical names resemble `AB:1756_DI16:I:0` and `AB:1756_DO16:O:0`, though exact names vary by module and profile.

### Arrays

Arrays are contiguous collections of elements of the same data type, with up to three dimensions and zero-based indexing.



```
Tag: Temps      Data Type: REAL     Dimensions: 20           → Temps[0] … Temps[19]
Tag: Grid       Data Type: DINT     Dimensions: 4,5          → Grid[0,0] … Grid[3,4]
Tag: Lot        Data Type: UDT_Lot  Dimensions: 50
```

**Indirect addressing** uses a tag or expression as a subscript:



```
Temps[Idx]
Temps[Idx+1]
Grid[Row,Col]
```

**Array bounds:** an out-of-range subscript at run time triggers a major fault (Type 4, Code 20, "Array subscript too large") unless the fault is handled in the Controller Fault Handler. Always validate indices:



```
IF Idx >= 0 AND Idx < 20 THEN
    Avg := Avg + Temps[Idx];
END_IF;
```

[Fault code numbering is as documented for Logix 5000 controllers. Verify for your firmware.]

**Common array operations:**

| Task | Instruction / approach |
| --- | --- |
| Copy | COP (byte-based; length is the number of destination-type elements) or CPS (synchronous, protected from interruption by higher-priority tasks) |
| Fill | FLL |
| Search | FSC, or a loop in Structured Text |
| Array math | FAL (File Arithmetic and Logic) |
| Element count | SIZE instruction or a constant |
| Sorting/statistics | SRT, STD |

**Data integrity across tasks:** a single 32-bit element is read or written atomically. Arrays and structures are not. If a higher-priority task can modify a structure while a lower-priority task reads it, use CPS or a buffering design to avoid mixed old/new data.

### Bit-Level Addressing

Any SINT, INT, or DINT tag can be accessed bit by bit with `.n`:



```
Status_Word.0      ← bit 0
Status_Word.15     ← bit 15
```

**Dynamic bit addressing** uses a tag or expression inside `.[ ]`:



```
Status_Word.[BitIdx]
```

BOOL members of structures are bits of a hidden host and are accessed by name, for example `Motor1.Cmd.Start`.

### Strings

The predefined **STRING** type stores up to 82 characters (`.DATA` is SINT[82]) with a DINT length `.LEN`, for 88 bytes in total.

**Custom string types** can be created under **Assets > Data Types > Strings** with a different maximum length, for example `STRING_20` or `STRING_200`. They use the same `.LEN` and `.DATA` structure and generally work with string instructions.

| Instruction | Function |
| --- | --- |
| CONCAT | Join two strings |
| FIND | Locate a substring |
| MID | Extract a substring |
| INSERT / DELETE | Modify a string |
| DTOS / STOD / RTOS / STOR | Convert between numbers and strings |
| UPPER / LOWER | Change case |

Strings are best used for operator messages, barcodes, recipe names, and device communications. They consume more memory and CPU time than numeric data, so avoid them in high-speed logic.

### Data Type Conversion and Mixed-Type Math

Logix instructions generally accept mixed numeric types and convert automatically, but the details affect results:

- **Widening** (SINT → INT → DINT → REAL) preserves value, subject to REAL precision limits.
- **Narrowing** (for example DINT → SINT) can lose upper bits or clamp, depending on the instruction. Behavior varies by instruction, controller, and version, so test critical paths.
- **REAL → integer** conversion rounds to the nearest integer in documented behavior (with tie-handling defined by the platform). Use TRN to truncate toward zero when truncation is required.
- **Mixed operands** are evaluated per the instruction's documented rules, and a REAL operand generally makes the calculation floating-point.

**REAL precision:** a REAL has a 24-bit significand, so integers above $2^{24} = 16{,}777{,}216$ cannot all be represented exactly. A DINT counter converted to REAL can silently lose accuracy at large values. The IEEE 754 single-precision value is:

$$v = (-1)^{s} \times (1 + m) \times 2^{e-127}$$

where $s$ is the sign bit, $m$ the fractional mantissa, and $e$ the biased exponent.

Use DINT for counts and totals, and use LREAL (if supported) when more precision is required.

### Display Style (Radix)

**Style** controls only how a value is displayed in editors and monitors. It does not change stored data. Common styles are Decimal, Binary, Octal, Hex, ASCII, Float, Exponential, and Date/Time. Setting a DINT to **Hex** in the tag editor is a quick way to view packed status words.

### External Access, Constant, and Data Protection

**External Access** limits what external clients (HMI, OPC, MSG from other controllers) can do:

| Setting | External read | External write |
| --- | --- | --- |
| Read/Write | Yes | Yes |
| Read Only | Yes | No |
| None | No | No |

The **Constant** property prevents writes to the tag from logic and from the user in the monitor [version-dependent]. It suits configuration values that should never change at run time.

Other protections include source protection of routines, AOIs, and UDTs, and security through FactoryTalk Security. These are separate from tag-level properties.

### Module-Defined I/O Tags

When a module is added to the I/O Configuration, the controller creates tags with a naming pattern of `Name:Slot:Type`:



```
Local:1:I.Data         ← input data of the module in slot 1 (local chassis)
Local:2:O.Data         ← output data of the module in slot 2
Rack5_Adapter:3:I.Pt00.Data     ← remote I/O via an adapter (naming varies by module profile)
```

Key facts:

- I/O tags update **asynchronously** to the program scan, at the module's Requested Packet Interval (RPI). Logic reads the most recently received value.
- Controller-scoped I/O tags are good alias targets, so logic uses descriptive names.
- Module tags are read-only for input data and writable for output data from the logic's perspective.
- Fault and diagnostic members such as `.Fault` and `.Diag` often appear in the same structure. Members vary by module.

**Example**



```
Alias:  Tank1_HiLevel      →  Local:1:I.Data.3
Alias:  Pump1_Run          →  Local:2:O.Data.0

XIC(Tank1_HiLevel)OTE(Pump1_Run);
```

### Initial Values and Retention

- Tag values are stored in controller memory and are retained across Run/Program mode changes.
- Values on power cycle depend on hardware (battery, energy storage, or non-volatile memory) and on the **Load Image** setting. If the controller reloads the stored project at power-up, tag values revert to those saved in the image, overwriting any live changes.
- Initial values saved in the project are applied on download. "Upload" captures current values if requested during upload.
- Recipe or setpoint data that must survive reloads should be saved to non-volatile storage, backed up externally, or re-applied from a known source.

### Importing and Exporting the Tag Database

| Format | Use |
| --- | --- |
| L5X (XML) | Full or partial export of the project, routines, UDTs, AOIs, or tags; used for version control, generation, and migration |
| L5K (text) | Legacy format, largely superseded by L5X |
| CSV (tags) | Bulk tag editing in a spreadsheet through Tools > Import/Export Tags |
| ACD | Native project file |

Bulk workflows commonly generate CSV or L5X from a spreadsheet or code generator, and reimport it. [Importing can overwrite or merge existing definitions according to the import options. Always keep a backup.]

Illustrative L5X for an array of UDT instances (attribute sets vary by schema revision):

```xml
<Tag Name="Motors" TagType="Base" DataType="UDT_Motor" Dimensions="10" ExternalAccess="Read/Write"/>
```

### Online vs. Offline Editing

- Creating base and alias tags is generally permitted online, and it consumes controller memory.
- Changes to data type definitions (UDT, AOI) are the most sensitive. Many structural edits are limited online or force a re-download [version-dependent].
- Deleting a tag that is referenced by logic, an HMI, or another controller can break those references.
- Large online changes can have communication or scan-time effects. Perform risky edits in a maintenance window.

### Legacy Address Mapping

Logix controllers can exchange data with PLC-5/SLC 500 devices using **PLC/SLC mapping** (Tools > PLC-5/SLC Mapping):

- Legacy files such as `N7` are mapped to Logix tags, typically INT arrays (`N7[0]` ↔ `N7:0`).
- Float files (`F8`) map to REAL arrays, and timers/counters map to structures.
- Message instructions to legacy devices use the mapped tag names.

Prefer DINT/REAL tags in new logic, and keep INT mapping tags only as interface buffers.

### Best Practices

1. Default to **DINT** for integers and **REAL** for analog values.
2. Prefer **UDTs** for equipment-level data, with `Cmd`, `Sts`, and `Cfg` separation.
3. Use **program scope** by default. Use controller scope only where sharing is required.
4. Use **alias tags** for physical I/O and keep wiring details out of logic.
5. Document every tag with a description. Add engineering units for analog values.
6. Keep UDT definitions stable. Version them (`UDT_Motor_V2`) when structure changes break compatibility.
7. Use **External Access** (Read Only/None) and **Constant** to protect critical data.
8. Validate array indices, or keep them in range by construction.
9. Use CPS or buffering for multi-element data shared across tasks.
10. Avoid over-reliance on BOOL arrays and SINT/INT arrays except where packing or protocol needs justify them.
11. Export the project and UDTs (L5X) into version control.
12. Do not use hidden host members, and never depend on member offsets unless an external protocol requires it.

### Common Faults and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Major fault Type 4, Code 20 | Array index out of range | Validate subscripts; use the fault handler for diagnostics |
| Verify error on an operand | Data type not accepted by the instruction | Convert with MOV/CPT, or change the tag type |
| Consumed tag not updating | Producer/consumer UDT mismatch, connection fault, or network issue | Check type definitions, connection status, and RPI |
| HMI shows a stale or wrong value | Tag renamed, UDT changed, or scope path incorrect | Re-browse tags; check `Program:Name.Tag` paths |
| Values revert after power cycle | Image reload at power-up | Review Load Image options and nonvolatile strategy |
| Unexpected arithmetic result | Mixed-type conversion, truncation, or REAL precision | Use explicit types; check rounding and range |
| HMI cannot write | External Access set to Read Only/None, or Constant enabled | Adjust access properties as intended |
| Write blocked in logic | Tag marked Constant | Remove Constant or use a different tag |

### Worked Example: Motor Control Data Model

**Example**

Goal: control ten identical motors with one data structure and one routine.

1. Create `UDT_Motor_Cmd`, `UDT_Motor_Sts`, `UDT_Motor_Cfg`, and `UDT_Motor` as shown in the UDT section.
2. Create a program-scope tag `Motors` of type `UDT_Motor`, dimension 10.
3. Alias I/O: `Motors[0].Sts.Running` is driven by logic, and the contactor output is an alias such as `Mtr0_Contactor` → `Local:2:O.Data.0`.
4. Write logic (Structured Text):



```
FOR Idx := 0 TO 9 DO
    // Start/stop seal-in with fault lockout
    IF Motors[Idx].Cmd.Stop = 1 OR Motors[Idx].Sts.Faulted = 1 THEN
        Motors[Idx].Sts.Running := 0;
    ELSIF Motors[Idx].Cmd.Start = 1 AND Motors[Idx].Sts.Ready = 1 THEN
        Motors[Idx].Sts.Running := 1;
    END_IF;
END_FOR;

// Map one motor to a physical output through an alias
Mtr0_Contactor := Motors[0].Sts.Running;
```

**Output**

- Each motor's commands, status, and configuration are available as `Motors[n].Cmd.*`, `.Sts.*`, and `.Cfg.*` for the HMI and diagnostics.
- Adding a member to `UDT_Motor_Sts` makes it available on all ten instances, subject to the UDT editing restrictions for the controller's mode and version.

**Key Points**

- Logix 5000 uses symbolic, tag-based memory. The tag database holds names, data types, scope, and properties.
- Tag types are Base, Alias, Produced, and Consumed. Scope is controller, program, or AOI-local.
- DINT and REAL are the efficient native types. SINT/INT are mainly for compatibility and packing.
- Memory is allocated in 4-byte units, and structures and arrays follow alignment rules.
- UDTs, arrays, and strings model real equipment. Predefined structures such as TIMER and COUNTER expose status bits and values as members.
- Array subscripts must stay in range, or the controller can fault.
- External Access, Constant, and source protection safeguard data.
- Data type changes ripple through logic, HMIs, and produced/consumed tags, so plan and test them.

**Conclusion**

A well-designed tag database is the foundation of maintainable Logix 5000 projects. Choosing appropriate data types, structuring equipment data with UDTs and arrays, applying sound scoping and naming, and protecting data with access controls yields programs that are easier to read, scale, integrate with HMI/SCADA, and troubleshoot. Verify version-dependent behavior in the documentation for your controller and software revision before standardizing.

**Related Topics**

- Add-On Instructions (AOI) design and parameter passing
- Program Parameters and cross-program data exchange
- Produced/Consumed tags and EtherNet/IP connections (RPI, connection limits)
- I/O configuration, RPI tuning, and module fault handling
- Controller memory usage, tasks, and scan-time analysis
- Structured Text, Function Block Diagram, and Sequential Function Chart data handling
- String and ASCII communication instructions
- FactoryTalk View/Linx tag browsing, extended properties, and HMI tag mapping
- L5X/CSV tag generation and version control workflows
- Major/minor fault handling and the controller fault handler
- PackML and ISA-88 UDT-based state models
- Logix Designer security: source protection and FactoryTalk Security
## Tag Based and Address Based Memory Models


### Overview

A PLC must store inputs, outputs, intermediate values, timers, counters, and process data somewhere in its memory. How the programmer refers to those storage locations defines the controller's **memory model**. Two dominant models exist:

- **Address-based (absolute addressing, fixed memory map):** The programmer refers to data by its physical or logical location in a predefined memory layout, for example `I:0/3`, `%IX0.3`, `N7:10`, `M100`, `DB1.DBW4`, or `D200`.
- **Tag-based (symbolic addressing, name-based memory):** The programmer creates named, typed variables (tags), and the programming software and controller decide where those variables live in memory. Examples: `Motor1_Run`, `Tank.Level`, `Axis[2].Position`.

Many modern platforms combine both: the programmer works with symbolic names while the compiler assigns absolute addresses, which remain visible or accessible for communications and diagnostics.

**Key Points**

- Address-based models bind a program to specific memory locations; tag-based models bind a program to names and let the tool allocate storage.
- Address-based systems traditionally have fixed, typed memory regions (input image, output image, bit/integer/float files, data blocks).
- Tag-based systems support structured, array, and user-defined types with descriptive names and, usually, flexible memory allocation.
- Neither model is universally superior. Each involves trade-offs in readability, determinism, communication behavior, and migration effort.
- Naming, scope, and layout details differ greatly between vendors and software versions. Verify against the documentation for the specific controller.

---

### Memory Areas in a PLC

Regardless of the addressing model, PLC memory is generally divided into functional areas.

| Memory Area | Purpose | Typical Behavior |
| --- | --- | --- |
| Input image (process image input) | Snapshot of physical input states copied at scan start | Read-only to logic |
| Output image (process image output) | Values written by logic, copied to physical outputs at scan end | Written by logic |
| Internal / marker / bit memory | General-purpose working bits and words | Volatile or retentive depending on configuration |
| Data memory (data blocks, data files, tag database) | Larger or structured process data, recipes, setpoints | Volatile or retentive |
| Timer and counter memory | Preset, accumulated, and status data | Instruction-specific structure |
| System / status memory | Diagnostic flags, scan time, clock, faults | Largely read-only |
| Program (user) memory | Compiled logic | Non-volatile after download |
| Retentive memory | Values preserved across power cycles | Battery, flash, or NVRAM-backed |

---

### Address-Based Memory Model

#### Concept

In an address-based model, each data item is identified by a fixed location expressed through an **area identifier**, an optional **data size or type indicator**, and an **offset** (and often a **bit number**). The controller's memory map is defined by the vendor and the CPU model. The programmer works inside that map.

#### Common Address Formats

| Platform Family | Example Address | Meaning |
| --- | --- | --- |
| IEC 61131-3 direct representation | `%IX0.3` | Input, bit, byte 0, bit 3 |
| IEC 61131-3 direct representation | `%QW10` | Output, word, word offset 10 |
| IEC 61131-3 direct representation | `%MD20` | Memory, double word, offset 20 |
| Allen-Bradley PLC-5 / SLC 500 / MicroLogix | `I:1/4`, `O:2/0`, `B3:0/5`, `N7:12`, `F8:3`, `T4:0.ACC` | File-based addresses: file type, file number, element, and bit |
| Siemens S7-300/400 (absolute) | `I0.3`, `Q4.0`, `M10.1`, `MW20`, `DB5.DBD8` | Area, byte, bit, or data-block offset |
| Mitsubishi MELSEC | `X10`, `Y20`, `M100`, `D200`, `T5` | Device type plus number |
| Modicon legacy (Modbus-style) | `00001`, `10001`, `30001`, `40001` | Coils, discrete inputs, input registers, holding registers |
| Omron CJ/CP series | `0.01`, `W10.05`, `D1000`, `H5` | Area, word, bit; DM, work, holding areas |

#### IEC 61131-3 Direct Variable Representation

The standard defines a general structure for direct addresses:



```
%  <location prefix>  <size prefix>  <hierarchical address>
```

| Part | Symbol | Meaning |
| --- | --- | --- |
| Location prefix | `I` | Input |
|  | `Q` | Output |
|  | `M` | Memory |
| Size prefix | `X` (or none) | Single bit |
|  | `B` | Byte (8 bits) |
|  | `W` | Word (16 bits) |
|  | `D` | Double word (32 bits) |
|  | `L` | Long word (64 bits) |

Examples:

| Address | Interpretation |
| --- | --- |
| `%IX1.5` | Input bit 5 of byte 1 |
| `%IB4` | Input byte 4 |
| `%QW2` | Output word at word offset 2 |
| `%MD8` | Memory double word at double-word offset 8 |

Note that the numeric offset is interpreted in units of the size prefix. `%MW2` addresses the third 16-bit word, which overlaps `%MB4` and `%MB5`. This overlap is a frequent source of errors.

#### Memory Overlap

Because addresses refer to physical memory locations, different data sizes can overlap the same bytes.



```
(svg_diagram) Overlapping Address-Based Memory
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280" width="640" height="280" font-family="monospace" font-size="13">
<title>(svg_diagram) Overlapping Address-Based Memory</title>
<rect x="0" y="0" width="640" height="280" fill="#ffffff" stroke="#999999" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold">(svg_diagram) Overlapping Addresses in Marker Memory</text>

<text x="20" y="62" font-weight="bold">Bytes</text>

<rect x="120" y="44" width="100" height="30" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="145" y="64">MB0</text>

<rect x="220" y="44" width="100" height="30" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="245" y="64">MB1</text>

<rect x="320" y="44" width="100" height="30" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="345" y="64">MB2</text>

<rect x="420" y="44" width="100" height="30" fill="`#e8f0fe`" stroke="`#333333`" />

<text x="445" y="64">MB3</text>

<text x="20" y="112" font-weight="bold">Word</text>

<rect x="120" y="94" width="200" height="30" fill="`#e8fee8`" stroke="`#333333`" />

<text x="170" y="114">MW0 (MB0,MB1)</text>

<rect x="320" y="94" width="200" height="30" fill="`#e8fee8`" stroke="`#333333`" />

<text x="370" y="114">MW2 (MB2,MB3)</text>

<text x="20" y="162" font-weight="bold">DWord</text>

<rect x="120" y="144" width="400" height="30" fill="`#fff3e0`" stroke="`#333333`" />

<text x="250" y="164">MD0 (MB0 to MB3)</text>

<text x="20" y="212" font-weight="bold">Bit</text>

<rect x="120" y="194" width="100" height="30" fill="`#fde8e8`" stroke="`#333333`" />

<text x="130" y="214">M1.3 in MB1</text>

<text x="20" y="252">Writing MD0 changes MW0, MW2, MB0 to MB3, and every bit in them.</text>

</svg>

Offsets and byte ordering (endianness) depend on the platform. Siemens S7 controllers use big-endian ordering for multi-byte values, while many other platforms use little-endian ordering. Verify this when exchanging data between systems.

#### Allen-Bradley File-Based Addressing

Legacy Allen-Bradley platforms (PLC-5, SLC 500, MicroLogix) use a structured file system:



```
<File Type><File Number>:<Element>.<Sub-element>/<Bit>
```

| Address | Breakdown |
| --- | --- |
| `N7:5` | Integer file 7, element 5 |
| `B3:2/7` | Bit file 3, word 2, bit 7 |
| `F8:10` | Floating-point file 8, element 10 |
| `T4:3.ACC` | Timer file 4, timer 3, accumulated value |
| `C5:1.PRE` | Counter file 5, counter 1, preset |
| `I:1.0/4` | Input module slot 1, word 0, bit 4 (format varies by family) |

Default file numbers for each type are fixed by the platform (for example 7 for integers, 8 for floats), though user-created files are allowed within limits.

#### Advantages of Address-Based Models

- Memory layout is explicit and predictable.
- Direct mapping to I/O hardware and to legacy protocols (for example Modbus register numbers).
- Low overhead and deterministic access time on resource-constrained controllers.
- Simple to reason about when exchanging raw data with external devices.
- Well-suited to small programs and to maintaining existing installed systems.

#### Disadvantages of Address-Based Models

- Addresses carry no meaning. `N7:12` says nothing about the quantity it holds without documentation.
- Inserting, moving, or reorganizing data may require renumbering and updating every reference.
- Overlapping addresses create hidden dependencies.
- Reuse across projects is difficult because addresses must be rechecked for conflicts.
- Limited support for structures, arrays of structures, and object-oriented design.
- Documentation (symbol and description tables) must be maintained separately, and it can drift out of date.

---

### Tag-Based Memory Model

#### Concept

In a tag-based model, the programmer creates **tags**: named, typed data items. The programmer does not choose memory addresses. The development software allocates storage and maintains the mapping between names and memory locations.

A tag has these attributes:

| Attribute | Description |
| --- | --- |
| Name | Unique identifier within its scope (for example `Pump1_Speed`) |
| Data type | Basic (`BOOL`, `SINT`, `INT`, `DINT`, `REAL`), structured (user-defined type), array, or a predefined type (timer, counter, motion axis) |
| Scope | Where the tag is visible (global/controller scope or local/program scope) |
| Initial value | Value on download or first run |
| Description | Optional documentation text |
| Usage / class | Base tag, alias tag, produced/consumed tag, constant, retained |
| External access | Read/write, read-only, or none for HMI and SCADA clients |

#### Examples of Tag-Based Platforms

| Platform | Approach |
| --- | --- |
| Rockwell Studio 5000 Logix Designer (ControlLogix, CompactLogix) | Controller-scope and program-scope tags with user-defined types (UDTs) and Add-On Instructions |
| Beckhoff TwinCAT 3, CODESYS-based controllers | Named variables declared in POUs and global variable lists (GVLs), compiled to symbols |
| Siemens TIA Portal (S7-1200/1500) | Symbolic access to PLC tags and optimized data blocks |
| Omron Sysmac Studio (NJ/NX) | Global and local variables with names and data types |
| Mitsubishi iQ-R / GX Works3 | Labels (global and local) mapped to devices, either automatically or manually |

#### Tag Scope

| Scope | Visibility | Typical Use |
| --- | --- | --- |
| Controller / global | Entire project, all programs and tasks | Shared data, I/O, HMI-exposed values |
| Program / local | One program (or one POU) | Internal working data, reusable program templates |
| Instance (function block instance variables) | One instance of a function block | Encapsulated state of a reusable component |
| Temporary (function-local) | Duration of one call | Intermediate calculations |

Prefer the narrowest scope that satisfies the requirement. Narrow scope limits unintended modification and makes code reusable.

#### Structured Tags and User-Defined Types

A user-defined type groups related members under one name. Each instance becomes a single tag with members addressed by dot notation.

```iecst
TYPE ST_Motor :
STRUCT
    bRunCmd    : BOOL;
    bRunning   : BOOL;
    bFault     : BOOL;
    rSpeedSP   : REAL;
    rSpeedPV   : REAL;
    nRunHours  : DINT;
END_STRUCT
END_TYPE
```

```iecst
VAR_GLOBAL
    Pump1 : ST_Motor;
    Pump2 : ST_Motor;
    Fans  : ARRAY[1..4] OF ST_Motor;
END_VAR
```

Usage:

```iecst
IF Pump1.bRunCmd AND NOT Pump1.bFault THEN
    Pump1.rSpeedSP := 1450.0;
END_IF

Fans[3].bRunCmd := TRUE;
```

One definition, many instances. Adding a member to the type updates every instance. This is difficult to achieve in an address-based model.

#### Arrays and Indexing

Tag-based platforms generally allow arrays and index expressions:

```iecst
FOR i := 1 TO 4 DO
    IF Fans[i].bFault THEN
        nFaultCount := nFaultCount + 1;
    END_IF
END_FOR
```

Indirect addressing in address-based systems (for example `N7:[N7:0]` on legacy Allen-Bradley platforms, or pointer and indexed registers on others) exists but is less transparent and is more error-prone.

#### Alias Tags

An **alias tag** is a second name for an existing tag or for a physical I/O point. It allows hardware reassignment without changing logic.

| Without Alias | With Alias |
| --- | --- |
| Logic uses `Local:3:I.Data.5` directly | Alias `PB_Start` points to `Local:3:I.Data.5`; logic uses `PB_Start` |
| Moving a wire means editing every rung | Moving a wire means editing one alias |

Alias tags are specific to some platforms. Equivalent functionality may appear as I/O mapping tables, symbol tables, or variable-to-hardware assignments elsewhere.

#### Producer/Consumer and Network-Shared Tags

Some tag-based controllers can share tags between controllers over a network without the programmer writing messaging logic. One controller produces the tag, and others consume it. Timing, connection limits, and data-size limits depend on the platform and network. Verify before design.

#### Advantages of Tag-Based Models

- Self-documenting code. `Tank1.Level_PV` communicates intent.
- Flexible organization with structures, arrays, and reusable types.
- Memory allocation is automatic, which removes manual layout and address conflicts.
- Easier code reuse and standardization across machines.
- Stronger type checking at compile time.
- Straightforward browsing from HMI, SCADA, and OPC UA clients by name.

#### Disadvantages of Tag-Based Models

- Memory layout is less transparent, which complicates raw communications and low-level diagnostics.
- Large tag databases can increase memory consumption, download time, and online-edit complexity.
- Tag names can change addresses between downloads, which affects any external client using absolute offsets.
- Naming discipline is required. Poor naming produces unreadable code just as poor address documentation does.
- Controller-specific limits (tag count, UDT nesting, array dimensions) apply.

---

### Comparison

| Criterion | Address-Based | Tag-Based |
| --- | --- | --- |
| Identification | Memory location | Symbolic name |
| Allocation | Programmer (or fixed by vendor map) | Software and compiler |
| Readability | Low without documentation | High with good naming |
| Data structuring | Limited | Structures, arrays, nested types |
| Reuse | Difficult | Easy (UDTs, function blocks, templates) |
| Renumbering risk | High | Low |
| Overlap risk | High | Low (typically eliminated by the compiler) |
| External access | Offset-based (stable if map unchanged) | Name-based (symbolic) or offset-based if layout exposed |
| Memory efficiency | Predictable, manual packing | Compiler-dependent, with possible padding |
| Learning curve | Need to learn memory map | Need to learn type system and scope |
| Typical environment | Legacy and compact controllers | Modern mid-range and high-end controllers |

---

### Hybrid Approaches

Most modern platforms blend the two models.

#### Symbolic Names Mapped to Absolute Addresses

The programmer declares a name and optionally assigns an address with the `AT` keyword (IEC 61131-3):

```iecst
VAR
    bStartButton AT %IX0.0 : BOOL;
    bMotorContactor AT %QX0.0 : BOOL;
    rTankLevel AT %IW4 : INT;
END_VAR
```

Logic uses the names while the hardware mapping remains explicit. This is typical for I/O.

#### Symbol Tables and Tag Tables

Legacy and mid-range platforms (for example S7-300/400 symbol tables, Mitsubishi comment files) attach names to absolute addresses. The address stays the source of truth, and the name is a label.



```
(svg_diagram) Name to Address Resolution
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 270" width="700" height="270" font-family="monospace" font-size="13">
<title>(svg_diagram) Name to Address Resolution</title>
<rect x="0" y="0" width="700" height="270" fill="#ffffff" stroke="#999999" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">(svg_diagram) Name to Address Resolution</text>
<rect x="20" y="50" width="190" height="60" fill="#e8f0fe" stroke="#333333" />
<text x="115" y="75" text-anchor="middle">Program Logic</text>
<text x="115" y="95" text-anchor="middle">Pump1.bRunCmd</text>
<rect x="255" y="50" width="190" height="60" fill="#e8fee8" stroke="#333333" />
<text x="350" y="75" text-anchor="middle">Compiler / Symbol Table</text>
<text x="350" y="95" text-anchor="middle">name to offset</text>
<rect x="490" y="50" width="190" height="60" fill="#fff3e0" stroke="#333333" />
<text x="585" y="75" text-anchor="middle">Controller Memory</text>
<text x="585" y="95" text-anchor="middle">Data area, offset 0x0120</text>
<line x1="210" y1="80" x2="255" y2="80" stroke="#333333" stroke-width="2" />
<line x1="445" y1="80" x2="490" y2="80" stroke="#333333" stroke-width="2" />

<text x="20" y="160" font-weight="bold">Tag-based:</text>

<text x="130" y="160">compiler assigns the offset; programmer never sees it.</text>

<text x="20" y="190" font-weight="bold">Address-based:</text>

<text x="165" y="190">programmer assigns the offset; the name is a label.</text>

<text x="20" y="230">Behavior varies by vendor and software version.</text>

</svg>

#### Optimized vs Standard Access (Siemens S7-1200/1500)

Siemens data blocks can be created with **optimized block access**, in which the compiler arranges members for best memory use and the programmer accesses them symbolically only. In **standard (non-optimized)** blocks, absolute offsets are fixed and addressable. This is a clear example of one platform offering both models. Exact behavior depends on CPU family and TIA Portal version.

#### Labels Mapped to Devices (Mitsubishi)

On iQ-R and iQ-F platforms with GX Works3, programmers can use labels (symbolic) with automatic device assignment, or assign devices (such as `D100`) explicitly. Both models can coexist in one project.

---

### Practical Example: Same Logic in Both Models

**Example**

A level-control function starts a pump when tank level drops below a low setpoint and stops it above a high setpoint.

Address-based version (IEC direct representation):

```iecst
// %IW0  = tank level (raw, 0..27648)
// %MW10 = low setpoint, %MW11 = high setpoint
// %QX0.0 = pump contactor
// %MX0.0 = pump run latch

IF %IW0 < %MW10 THEN
    %MX0.0 := TRUE;
ELSIF %IW0 > %MW11 THEN
    %MX0.0 := FALSE;
END_IF

%QX0.0 := %MX0.0;
```

Tag-based version:

```iecst
TYPE ST_LevelCtrl :
STRUCT
    iLevelRaw  : INT;
    iLowSP     : INT;
    iHighSP    : INT;
    bPumpLatch : BOOL;
END_STRUCT
END_TYPE

VAR_GLOBAL
    Tank1 : ST_LevelCtrl;
    PumpContactor AT %QX0.0 : BOOL;
    Tank1_LevelIn AT %IW0 : INT;
END_VAR

// Logic
Tank1.iLevelRaw := Tank1_LevelIn;

IF Tank1.iLevelRaw < Tank1.iLowSP THEN
    Tank1.bPumpLatch := TRUE;
ELSIF Tank1.iLevelRaw > Tank1.iHighSP THEN
    Tank1.bPumpLatch := FALSE;
END_IF

PumpContactor := Tank1.bPumpLatch;
```

**Output**

| Condition | Level vs Setpoints | Pump Latch | Pump Contactor |
| --- | --- | --- | --- |
| Level falls below low setpoint | Level < Low | TRUE | ON |
| Level between setpoints (latched) | Low < Level < High | TRUE (held) | ON |
| Level rises above high setpoint | Level > High | FALSE | OFF |
| Level between setpoints (unlatched) | Low < Level < High | FALSE (held) | OFF |

The behavior is identical. The tag-based version describes the data and allows `Tank2`, `Tank3`, and so on to be created by declaring more instances, without choosing new addresses. Actual scan timing and I/O update behavior depend on the controller.

---

### Memory Layout and Allocation Considerations

#### Padding and Alignment in Tag-Based Memory

Compilers may insert padding bytes so that multi-byte members start at aligned offsets. This can change the size of a structure compared with the sum of its members.

```iecst
TYPE ST_Example :
STRUCT
    bFlag  : BOOL;    // 1 byte (or 1 bit, platform-dependent)
    dCount : DINT;    // 4 bytes, may require alignment to a 4-byte boundary
    iValue : INT;     // 2 bytes
END_STRUCT
END_TYPE
```

Possible layouts (illustrative, [Inference] actual layout depends on compiler and target):

| Member | Offset | Size |
| --- | --- | --- |
| `bFlag` | 0 | 1 |
| padding | 1 to 3 | 3 |
| `dCount` | 4 | 4 |
| `iValue` | 8 | 2 |
| padding | 10 to 11 | 2 |
| **Total** |  | **12 bytes** |

Ordering members from largest to smallest commonly reduces padding. Where a structure is sent as a raw block to another device, verify the actual layout.

#### Bit Packing

Boolean members of a structure may be packed individually (one bit each) or allocated one byte or one word each. This varies by platform. On some controllers a `BOOL` array uses a bit per element, while on others each `BOOL` occupies a larger unit.

#### Retentive Memory

Retention is configured differently in each model:

| Model | Typical Retention Mechanism |
| --- | --- |
| Address-based | A fixed range of the memory map is declared retentive (for example `MB0` to `MB99`) |
| Tag-based | Individual tags or structure members are flagged `RETAIN` or `PERSISTENT` |

A download or online edit can change which values survive. Validate critical retained data at startup.

---

### Communications and External Access

#### Address-Based Access

External devices read a controller by register or memory address, for example Modbus holding register `40001`, an S7 communication request to `DB1.DBW0`, or a Mitsubishi MC protocol request to `D100`. This is lightweight and fast, but any layout change breaks the client.

#### Tag-Based Access

External clients (HMI, SCADA, historians, OPC UA) read by name, for example `Pump1.rSpeedPV`. The controller or its communications driver resolves the name. This tolerates layout changes but may add resolution overhead and requires network-aware tag browsing or import.

#### OPC UA and Symbolic Data

OPC UA exposes controller data as nodes in an address space, using names and data types. Tag-based controllers with an OPC UA server can publish tags directly. Address-based controllers usually need a gateway or mapping layer to present symbolic names.

#### Design Recommendations

1. Treat any structure shared with an external system as a **published interface**. Do not change its layout without versioning.
2. For raw-block exchanges, use explicitly sized, fixed-layout structures and document the byte map.
3. Prefer symbolic access for HMI and SCADA to avoid dependence on offsets.
4. Verify byte order (endianness) and string encoding when linking different platforms.
5. Expose only what clients need. Use read-only external access where supported.

---

### Naming Conventions

Naming discipline matters in both models, as names are the only documentation visible in the code.

| Element | Convention Example |
| --- | --- |
| Type prefix (Hungarian style) | `b` BOOL, `i` INT, `d` DINT, `r` REAL, `s` STRING, `t` timer, `e` enumeration |
| Structure type | `ST_Motor`, `UDT_Valve` |
| Function block type | `FB_Conveyor` |
| Global variable | `g_` prefix or a dedicated global list name |
| Constants | `c_` prefix or upper case |
| Equipment hierarchy | `Area1_Line2_Conv3_Run` or structured `Line2.Conv3.Run` |

Rules of thumb:

- Name the physical or logical object, then the property (`Tank1.Level_PV`).
- Avoid abbreviations that only the author understands.
- Do not encode addresses in names. Names should survive hardware changes.
- Keep a consistent style across an entire project or company standard.
- Check vendor limits on name length and permitted characters.

For address-based projects, maintain a **cross-reference list** (address, symbol, description, data type, scope) and keep it synchronized with the program.

---

### Migration Between Models

Converting an address-based program to a tag-based platform is a common maintenance task.

#### Typical Steps

1. **Inventory addresses.** Export the symbol list or address usage report from the source project.
2. **Define data structures.** Group related addresses into user-defined types.
3. **Create tags and map I/O.** Declare tags and alias or assign hardware addresses for I/O.
4. **Translate logic.** Replace addresses with tag references, using any vendor conversion tool as a starting point.
5. **Handle indirect addressing.** Convert indexed or pointer-based accesses into array indexing.
6. **Re-map external clients.** Update HMI, SCADA, and third-party devices.
7. **Verify data types and scaling.** Legacy integer-based representations may need `REAL` conversion or scaling.
8. **Test thoroughly.** Compare behavior against the original under equivalent conditions.

#### Common Migration Issues

| Issue | Description |
| --- | --- |
| Overlapping addresses | Logic that depends on overlap (for example a word and its bits) must be rewritten explicitly |
| Implicit file or area behavior | Legacy timer/counter files with special status bits need equivalent tag members |
| Different data type widths | A 16-bit `INT` in the source may map to a 32-bit `DINT` for performance in the target |
| Scan and I/O update differences | Timing may change between platforms, which affects timers and edge logic |
| Endianness | Multi-byte values may need byte or word swapping |

Tool-assisted conversion exists for some vendor pairs. Review the output manually rather than assuming equivalence.

---

### Selecting a Model

```mermaid
flowchart TD
    A[Start: choose memory approach] --> B{Platform supports tags?}
    B -- No --> C[Use address-based model]
    B -- Yes --> D{Legacy protocol or fixed-map requirement?}
    D -- Yes --> E[Hybrid: tags with explicit address mapping]
    D -- No --> F{Need reusable structures and HMI browsing?}
    F -- Yes --> G[Use tag-based model with UDTs]
    F -- No --> H[Tag-based or hybrid, per team standard]
    C --> I[Maintain symbol and cross-reference table]
    E --> J[Document and version fixed-layout interfaces]
    G --> K[Apply naming standard and scope rules]
    H --> K
```

In practice the decision is driven by the controller platform, existing installed base, external communication requirements, and company standards.

---

### Best Practices

**For Address-Based Projects**

- Maintain a single authoritative address map with symbol and description for every used address.
- Allocate address ranges by function (for example `MW0` to `MW99` for setpoints) and record the allocation.
- Avoid overlapping uses of the same bytes unless deliberate and documented.
- Leave spare ranges for expansion.
- Use symbolic names or comments in the programming tool wherever available.

**For Tag-Based Projects**

- Define user-defined types for any repeated structure of data.
- Use the narrowest scope possible and reserve global scope for shared data.
- Group related members in structures, not as many unrelated top-level tags.
- Set sensible initial values and flag retention deliberately.
- Control external access flags for each tag exposed to HMI or SCADA.
- Keep descriptions up to date. Many tools show them in the editor and monitoring views.

**For Both**

- Adopt and enforce a written naming and layout standard.
- Treat data shared with other devices as a versioned interface.
- Test after any download that changes data layout.
- Validate values received from external sources before using them in control decisions.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Unintentional address overlap (`MW10` and `MD10`) | One write corrupts another variable | Allocate ranges and review cross-references |
| Reusing an address for a second purpose | Conflicting logic writes | Cross-reference check before use |
| Hard-coded absolute offsets in an HMI to a tag-based controller | Values wrong after layout change | Use symbolic access or fixed-layout interfaces |
| Changing a UDT in a project with existing instances and retained data | Data loss or reinterpretation | Plan upgrades; validate and reinitialize retained data |
| Over-broad global scope | Hidden coupling, unintended writes | Prefer local and instance scope |
| Poor naming (`Tag1`, `Temp2`) | Unreadable code | Enforce a naming convention |
| Assuming identical packing across platforms | Corrupted exchanged data blocks | Specify explicit layouts and verify byte maps |
| Mixing signed and unsigned interpretations of the same address | Wrong values at extremes | Use consistent, documented data types |
| Ignoring endianness in cross-platform exchange | Reversed values | Swap bytes or words as required |

---

### Testing and Diagnostics

- **Cross-reference tools:** Use the programming software's cross-reference feature to find every read and write of an address or tag.
- **Online monitoring:** Watch tags by name or addresses by location. Compare displayed values against expectations.
- **Memory browsers:** Some tools show raw memory by area and offset. Use them to verify layouts for raw-data exchanges.
- **Forcing and test writes:** Use carefully and only under proper safety procedures, because forced values override logic.
- **Download comparison:** Compare project versions to detect layout changes in types, data blocks, or address maps.
- **Interface tests:** Confirm external-client reads and writes against known values after any program change.

**Conclusion**

Address-based and tag-based memory models are two ways of answering the same question: how does a program identify its data? Address-based models name a location and keep the layout under direct, explicit control, which suits legacy systems and raw-register communications. Tag-based models name the data and delegate layout to the toolchain, which supports structured, reusable, readable designs. Modern controllers usually combine both through symbol tables, `AT` assignments, alias tags, and optimized or standard access modes. Sound engineering depends less on the model chosen than on consistent naming, controlled scope, documented interfaces, and awareness of the platform's memory behavior.

**Related Topics**

- IEC 61131-3 direct variable representation and the `AT` keyword
- Process image: input and output scanning and update timing
- Basic and derived data types: `BOOL`, `INT`, `DINT`, `REAL`, structures, arrays, enumerations
- User-defined types, function block instances, and Add-On Instructions
- Retentive and persistent memory configuration
- Endianness, byte ordering, and data alignment
- Indirect addressing, pointers, and indexed access
- Modbus register mapping and fieldbus data exchange
- OPC UA information modeling for PLC data
- Symbol tables, tag databases, and cross-reference tools
- Naming conventions and PLC coding standards
- Program migration and platform conversion strategies
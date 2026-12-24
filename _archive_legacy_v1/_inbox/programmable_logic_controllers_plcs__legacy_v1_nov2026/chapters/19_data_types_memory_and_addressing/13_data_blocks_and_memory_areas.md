## Data Blocks and Memory Areas


### Overview

A PLC divides its memory into distinct **memory areas**, each with a defined purpose, access rule, and lifetime. Some areas hold the compiled program, some hold the image of physical I/O, and some hold general-purpose working data. A **data block (DB)** is a user-defined, named or numbered container within the data memory that holds related variables, such as setpoints, recipes, equipment status, or the state of a function block instance.

The term "data block" is most closely associated with Siemens controllers (SIMATIC S7-300/400, S7-1200/1500). Other platforms provide equivalent constructs under different names: data files (legacy Allen-Bradley), user-defined data types and tag arrays (Logix), global variable lists (CODESYS, TwinCAT), data registers (Mitsubishi `D`), and data memory (Omron `DM`).

**Key Points**

- Memory areas separate program, I/O images, working memory, retentive data, and system data so that each can be managed according to its role.
- A data block groups related variables into a single addressable unit with a defined layout.
- Data blocks come in two main kinds: **global data blocks** (shared by all code) and **instance data blocks** (owned by one function block instance).
- Access can be symbolic, absolute, or both, depending on the block's configuration.
- Memory area names, sizes, address formats, and retention behavior vary between vendors, CPU models, and firmware versions. Verify against the target platform's documentation.

---

### PLC Memory Organization

#### Functional Memory Areas

| Memory Area | Purpose | Typical Access | Typical Retention |
| --- | --- | --- | --- |
| Load memory (program storage) | Holds the downloaded project: code, data block initial values, configuration | Loaded by engineering tool | Non-volatile (flash, memory card) |
| Work memory (execution memory) | Holds the running code and the data it uses | Read/write at runtime | Volatile, except retentive parts |
| Process image input (PII) | Snapshot of input states taken at the start of the scan | Read-only to logic | Rebuilt every scan |
| Process image output (PIQ) | Output values written by logic and transferred to modules at scan end | Written by logic | Rebuilt every scan |
| Bit memory / markers | General-purpose bit and word storage with absolute addresses | Read/write | Configurable |
| Data blocks / data memory | Structured or bulk data storage | Read/write (or read-only if configured) | Configurable per block or per variable |
| Timers and counters | Instruction-specific time and count data | Instruction access | Configurable |
| Local (temporary) memory | Stack-like storage for one block execution | Read/write inside the block | Not retained |
| System memory | Clock bits, diagnostic and status flags, scan statistics | Mostly read-only | Platform-defined |

#### Load Memory Versus Work Memory

On platforms that distinguish them (for example Siemens S7-1200/1500), the project is stored in **load memory** and portions are copied into **work memory** when the CPU starts or when blocks are loaded.

| Property | Load Memory | Work Memory |
| --- | --- | --- |
| Content | Complete project and initial (start) values | Code and runtime values of data |
| Volatility | Non-volatile | Volatile, with retentive portions |
| Size consideration | Limits total project size | Limits runtime code and data footprint |
| Typical hardware | Internal flash or memory card | RAM |

Initial values stored in load memory are copied to work memory at a cold start or a download, and the running values live in work memory. Whether the "current" values can be written back to load memory (for example, "snapshot" or "reinitialize" functions) depends on the platform.



```
(svg_diagram) PLC Memory Areas
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" width="720" height="380" font-family="monospace" font-size="12">
<title>(svg_diagram) PLC Memory Areas</title>
<rect x="0" y="0" width="720" height="380" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold">(svg_diagram) PLC Memory Areas</text>
<rect x="20" y="44" width="200" height="316" fill="#e8f0fe" stroke="#333333" />
<text x="120" y="64" text-anchor="middle" font-weight="bold">Load memory</text>
<text x="120" y="84" text-anchor="middle">(non-volatile)</text>
<text x="120" y="120" text-anchor="middle">Program blocks</text>
<text x="120" y="140" text-anchor="middle">DB initial values</text>
<text x="120" y="160" text-anchor="middle">Configuration</text>
<rect x="250" y="44" width="450" height="316" fill="#e8fee8" stroke="#333333" />
<text x="475" y="64" text-anchor="middle" font-weight="bold">Work memory (RAM)</text>
<rect x="265" y="76" width="200" height="50" fill="#fff3e0" stroke="#333333" />
<text x="365" y="98" text-anchor="middle">Code (executing)</text>
<text x="365" y="114" text-anchor="middle">Organization blocks, FCs, FBs</text>
<rect x="485" y="76" width="200" height="50" fill="#fff3e0" stroke="#333333" />
<text x="585" y="98" text-anchor="middle">Data blocks</text>
<text x="585" y="114" text-anchor="middle">Global DB, Instance DB</text>
<rect x="265" y="140" width="200" height="50" fill="#fde8e8" stroke="#333333" />
<text x="365" y="162" text-anchor="middle">Process image</text>
<text x="365" y="178" text-anchor="middle">Inputs (I) / Outputs (Q)</text>
<rect x="485" y="140" width="200" height="50" fill="#fde8e8" stroke="#333333" />
<text x="585" y="162" text-anchor="middle">Bit memory (M)</text>
<text x="585" y="178" text-anchor="middle">Markers, clock bits</text>
<rect x="265" y="204" width="200" height="50" fill="#f5f5f5" stroke="#333333" />
<text x="365" y="226" text-anchor="middle">Local / temp memory</text>
<text x="365" y="242" text-anchor="middle">Per block call</text>
<rect x="485" y="204" width="200" height="50" fill="#f5f5f5" stroke="#333333" />
<text x="585" y="226" text-anchor="middle">Timers / counters</text>
<text x="585" y="242" text-anchor="middle">Instance or system data</text>
<rect x="265" y="268" width="420" height="50" fill="#ffffff" stroke="#333333" stroke-dasharray="4" />
<text x="475" y="290" text-anchor="middle">Retentive area (subset, backed up for power loss)</text>
<text x="475" y="306" text-anchor="middle">Size and technology depend on the CPU</text>

<text x="20" y="372">Layout is conceptual. Exact organization varies by vendor and CPU.</text>

</svg>

---

### Data Blocks

#### Definition

A data block is a memory object containing variable declarations. It has:

| Property | Description |
| --- | --- |
| Identity | A number (for example `DB10`), a symbolic name (`Recipe_Data`), or both |
| Structure | A declaration of members with types, initial values, and retention flags |
| Scope | Global (accessible from any block) or instance (associated with one function block instance) |
| Access type | Optimized (symbolic only) or standard (absolute offsets available), on platforms that support both |
| Protection | Read-only, write-protected in the CPU, or know-how protected, depending on platform |

#### Global Data Blocks

A **global data block** is not tied to any code block. Any program block can read or write its members, subject to access settings.

Declaration example (Siemens-style structured declaration, shown in generic text form):



```
DATA_BLOCK "Recipe_DB"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
NON_RETAIN
   STRUCT
      sName       : String[20];
      rTemperature : Real := 75.0;
      rTime_s     : Real := 120.0;
      iRecipeNo   : Int  := 1;
   END_STRUCT;
BEGIN
END_DATA_BLOCK
```

Usage in Structured Text:

```iecst
IF "Recipe_DB".iRecipeNo = 1 THEN
    "Recipe_DB".rTemperature := 80.0;
END_IF;
```

Typical uses:

- Recipes and parameter sets
- Machine configuration and setpoints
- Shared status and diagnostic data
- Buffers and logs
- Communication exchange areas (data shared with an HMI or another controller)

#### Instance Data Blocks

An **instance data block** stores the data of a single function block instance: its inputs, outputs, in/out references, and static variables. The data block is created automatically (or declared as a multi-instance inside another block's static area).

```iecst
FUNCTION_BLOCK FB_Pump
VAR_INPUT
    bStart : BOOL;
END_VAR
VAR_OUTPUT
    bRunning : BOOL;
END_VAR
VAR
    tDelay : TON;       // stored in the instance data
    nStarts : DINT;     // retained between calls of this instance
END_VAR
```

Calling the block with a dedicated instance:

```iecst
fbPump1(bStart := bStartPump1);
fbPump2(bStart := bStartPump2);
```

Each call uses its own instance data, so `fbPump1.nStarts` and `fbPump2.nStarts` are independent.

| Instance Method | Description |
| --- | --- |
| Single instance | One instance data block per function block call; simple, but creates many separate DBs |
| Multi-instance | The instance is declared as a static variable in a calling function block; its data lives in the caller's instance DB, which reduces the number of DB objects and scales to many instances |
| Parameter instance | The caller passes the instance in as an `IN_OUT` parameter (platform-dependent) |

#### Array Data Blocks and Structured Content

Data blocks often contain arrays of structures:

```iecst
TYPE ST_Valve :
STRUCT
    bOpenCmd   : BOOL;
    bOpenFb    : BOOL;
    bClosedFb  : BOOL;
    tTravel    : TIME;
END_STRUCT
END_TYPE

VAR_GLOBAL
    Valves : ARRAY[1..20] OF ST_Valve;
END_VAR
```

Looping over the array is straightforward:

```iecst
FOR i := 1 TO 20 DO
    IF Valves[i].bOpenCmd AND NOT Valves[i].bOpenFb THEN
        nOpening := nOpening + 1;
    END_IF
END_FOR
```

#### Data Blocks Based on a User-Defined Type

Creating a DB from a user-defined type (UDT) ensures that every instance has the identical layout, and that changes to the type propagate to all blocks built from it.



```
(svg_diagram) UDT-Based Data Blocks
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" width="700" height="260" font-family="monospace" font-size="12">
<title>(svg_diagram) UDT-Based Data Blocks</title>
<rect x="0" y="0" width="700" height="260" fill="#ffffff" stroke="#999999" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">(svg_diagram) UDT-Based Data Blocks</text>
<rect x="20" y="60" width="200" height="120" fill="#e8f0fe" stroke="#333333" />
<text x="120" y="82" text-anchor="middle" font-weight="bold">UDT: ST_Recipe</text>
<text x="34" y="106">sName : String</text>
<text x="34" y="124">rTemp : Real</text>
<text x="34" y="142">rTime : Real</text>
<text x="34" y="160">iNo : Int</text>
<rect x="320" y="50" width="170" height="44" fill="#e8fee8" stroke="#333333" />
<text x="405" y="76" text-anchor="middle">DB: Recipe_A (ST_Recipe)</text>
<rect x="320" y="108" width="170" height="44" fill="#e8fee8" stroke="#333333" />
<text x="405" y="134" text-anchor="middle">DB: Recipe_B (ST_Recipe)</text>
<rect x="320" y="166" width="170" height="44" fill="#e8fee8" stroke="#333333" />
<text x="405" y="192" text-anchor="middle">DB: Recipe_C (ST_Recipe)</text>
<line x1="220" y1="120" x2="320" y2="72" stroke="#333333" stroke-width="2" />
<line x1="220" y1="120" x2="320" y2="130" stroke="#333333" stroke-width="2" />
<line x1="220" y1="120" x2="320" y2="188" stroke="#333333" stroke-width="2" />

<text x="510" y="106">One type definition,</text>

<text x="510" y="124">many identical blocks.</text>

<text x="510" y="148">Editing the UDT updates</text>

<text x="510" y="166">every block built from it.</text>

</svg>

---

### Optimized Versus Standard Access

Some platforms (notably Siemens S7-1200/1500) offer two access models for data blocks.

| Property | Optimized Access | Standard (Non-Optimized) Access |
| --- | --- | --- |
| Layout | Compiler arranges members for efficiency | Members stored in declared order with fixed offsets |
| Absolute addressing | Not available (symbolic only) | Available (`DB1.DBW4`) |
| Padding | Minimized by compiler | Alignment padding follows fixed rules |
| Per-variable retain | Supported | Retain applies to the block as a whole (in many versions) |
| Adding variables online | Typically supported without full reinitialization (version-dependent) | Changing layout reinitializes the block |
| Use with fixed-offset protocols | Awkward; requires an explicit interface | Natural fit |
| Typical choice | Internal program data | Data exchanged with external devices by offset |

**Design rule:** use optimized blocks for internal logic and non-optimized (fixed-layout) blocks for data exchanged by byte offset with third-party devices, drives, or legacy communication partners. Details depend on the CPU family and engineering software version.

---

### Addressing Data Block Content

#### Absolute Addressing

For platforms with absolute addressing in data blocks, an address combines the block, a size prefix, and a byte offset.

| Address | Meaning |
| --- | --- |
| `DB5.DBX2.3` | DB5, byte 2, bit 3 |
| `DB5.DBB4` | DB5, byte 4 |
| `DB5.DBW6` | DB5, word starting at byte 6 |
| `DB5.DBD8` | DB5, double word starting at byte 8 |

Offsets count bytes. A `DBW6` overlaps `DBB6` and `DBB7`, and a `DBD8` overlaps `DBW8`, `DBW10`, and four bytes. Overlapping access is a frequent source of errors.

#### Symbolic Addressing

```iecst
"Recipe_DB".rTemperature := 80.0;
"Motor_Data"[3].bRunning := TRUE;
```

Symbolic access is preferred for readability and maintainability. It remains valid when the compiler rearranges members.

#### Indirect and Indexed Access

| Technique | Description | Caution |
| --- | --- | --- |
| Array indexing | `Valves[i].bOpenCmd` | Check index bounds to avoid runtime errors |
| Pointer or `ANY` / `VARIANT` access | Pass a reference to a DB region to a generic block | Platform-specific; type safety is reduced |
| Slice (bit/byte) access | Access a member as bits or bytes (for example `.%X3`) | Syntax varies; verify support |

---

### Equivalent Constructs on Other Platforms

| Platform | Equivalent of Data Blocks | Notes |
| --- | --- | --- |
| Siemens S7-1200/1500 | Global and instance data blocks; optimized or standard access | As described above |
| Siemens S7-300/400 | Data blocks with fixed absolute layout | Shared DBs and instance DBs; `DB` addresses |
| Rockwell Studio 5000 Logix Designer | Controller-scope or program-scope tags, user-defined types, arrays | No DB object; memory is allocated by the tag database. Arrays of UDTs serve the role of a data block |
| Rockwell SLC 500 / PLC-5 | Data files (`N7`, `F8`, `B3`, `T4`, `C5`, `R6`, `S2`, `ST9`, and so on) | File type, number, and element addressing |
| CODESYS / TwinCAT | Global Variable Lists, structured variables, persistent lists | Symbolic; memory areas map to `%I`, `%Q`, `%M` regions and the application data area |
| Mitsubishi MELSEC | Data registers (`D`), file registers (`R`, `ZR`), link registers (`W`) | Device-based; large data uses file registers; labels can add symbolic names |
| Omron CJ/CP | DM area (`D`), EM banks (`E0_` to `En_`), holding (`H`), work (`W`) | Area-based word addressing |
| Omron NJ/NX Sysmac | Global variables, structures, and arrays | Symbolic |
| Schneider Modicon | `%M`, `%MW`, `%MD`, `%MF` memory objects and located variables | Address ranges configured in the project |

Where a platform has no data block object, grouping related data in a user-defined structure and instantiating it as one global tag provides the same organization.

---

### Memory Areas by Address Prefix

The following IEC 61131-3 direct representation prefixes correspond to common memory areas.

| Prefix | Area | Example |
| --- | --- | --- |
| `%I` | Input (process image) | `%IX0.0`, `%IW2` |
| `%Q` | Output (process image) | `%QX0.1`, `%QW4` |
| `%M` | Memory / marker | `%MX10.0`, `%MW20`, `%MD40` |

Size prefixes: `X` (bit), `B` (byte), `W` (word, 16 bit), `D` (double word, 32 bit), `L` (long word, 64 bit). Vendor addressing schemes (for example `I0.0`, `Q0.1`, `M10.0`, `MW20` on Siemens, or `X`, `Y`, `M`, `D` on Mitsubishi) use their own letters and numbering.

#### Process Image and Peripheral Access

| Access Type | Description | Typical Syntax |
| --- | --- | --- |
| Process image read | Value copied at the start of the scan; consistent during the scan | `%IX0.0`, `I0.0` |
| Direct peripheral read | Reads the module immediately, bypassing the image | `I0.0:P` (Siemens-style) |
| Process image write | Value transferred to modules at the end of the scan | `%QX0.0`, `Q0.0` |
| Direct peripheral write | Writes to the module immediately and also updates the image | `Q0.0:P` |

Direct access costs more time per access than image access and should be used only where a task requires faster response than the scan cycle provides. Update behavior may vary by platform, task configuration, and module type.

---

### Byte Order and Alignment

#### Endianness

Multi-byte values are stored in either **big-endian** (most significant byte first) or **little-endian** (least significant byte first) order. Siemens S7 controllers store multi-byte values in big-endian order. Many other platforms (and PC-based systems) are little-endian. When exchanging raw data between platforms, bytes (and sometimes words) must be swapped.

For the 32-bit value $0x12345678$ stored at byte offset 0:

| Byte Offset | Big-Endian | Little-Endian |
| --- | --- | --- |
| 0 | `12` | `78` |
| 1 | `34` | `56` |
| 2 | `56` | `34` |
| 3 | `78` | `12` |

#### Alignment and Padding

In fixed-layout structures, compilers may insert padding bytes so that multi-byte members start on aligned offsets. [Inference] On non-optimized layouts, Siemens platforms align `WORD` and larger members to even byte offsets, but rules differ by platform and version.

```iecst
TYPE ST_Packet :
STRUCT
    bFlag   : BOOL;     // offset 0
    // padding byte may be inserted here
    iValue  : INT;      // starts at an even offset
    dCount  : DINT;     // may start at a 4-byte aligned offset on some targets
END_STRUCT
END_TYPE
```

The total size of a structure is the sum of its members plus any padding:

$$S_{struct} = \sum_{i=1}^{n} s_i + S_{padding}$$

For raw-block exchange, always confirm the actual byte map using the vendor's tool (many show offsets in the DB declaration view) rather than assuming a layout.

---

### Retention in Data Blocks

| Approach | Description |
| --- | --- |
| Block-level retain | The entire DB is retentive or not |
| Per-variable retain | Individual members flagged retentive (optimized blocks on supported platforms) |
| Retentive area ranges | A configured range of markers or addresses is retentive (legacy platforms) |

Retention is stored in limited memory, so retain only what needs to survive a restart. Start values (initial values) come from the project, and a cold start or reinitialization restores them. After a download that changes a block's layout, retentive values may be lost or reinitialized. Validate retained data at startup.

---

### Practical Example: Recipe Data Block With Instance Data

**Example**

A mixing machine stores three recipes in a global data block and uses a function block for the mixer, whose state is held in its instance data.

Type and global data:

```iecst
TYPE ST_Recipe :
STRUCT
    sName      : STRING[20];
    rTemp_C    : REAL;
    rMixTime_s : REAL;
    rSpeed_rpm : REAL;
END_STRUCT
END_TYPE

VAR_GLOBAL CONSTANT
    c_NumRecipes : INT := 3;
END_VAR

VAR_GLOBAL RETAIN
    Recipes   : ARRAY[1..c_NumRecipes] OF ST_Recipe;
    nActiveNo : INT := 1;
END_VAR
```

Function block with instance data:

```iecst
FUNCTION_BLOCK FB_Mixer
VAR_INPUT
    bStart  : BOOL;
    rTemp   : REAL;       // measured temperature
END_VAR
VAR_IN_OUT
    stRecipe : ST_Recipe; // reference, no copy
END_VAR
VAR_OUTPUT
    bMotor   : BOOL;
    bHeater  : BOOL;
    bDone    : BOOL;
END_VAR
VAR
    tMix  : TON;
    nRuns : DINT;         // persists in the instance data
END_VAR

bHeater := bStart AND (rTemp < stRecipe.rTemp_C);
bMotor  := bStart AND (rTemp >= stRecipe.rTemp_C - 2.0);

tMix(IN := bMotor, PT := REAL_TO_TIME(stRecipe.rMixTime_s * 1000.0));
bDone := tMix.Q;

IF tMix.Q AND NOT bDoneLast THEN
    nRuns := nRuns + 1;
END_IF
END_FUNCTION_BLOCK
```

Call:

```iecst
fbMixer1(bStart := bRun, rTemp := rTankTemp, stRecipe := Recipes[nActiveNo]);
```

**Output**

| Event | Active Recipe | `bHeater` | `bMotor` | `bDone` |
| --- | --- | --- | --- | --- |
| Start, tank at 20 C, recipe target 75 C | 1 | TRUE | FALSE | FALSE |
| Tank reaches 73 C or higher | 1 | FALSE | TRUE | FALSE |
| Mix time elapsed | 1 | FALSE | TRUE | TRUE |
| Operator selects recipe 2 | 2 | per new target | per new target | FALSE |

The recipe data lives in a global retentive block. The mixer's timer and run counter live in the function block's instance data. The example is illustrative: `bDoneLast` would need declaring as a local variable in a full implementation, and scan timing and conversion function names depend on the platform.

---

### Memory Sizing and Planning

#### Estimating Data Block Size

Add the sizes of all members, plus padding and string overhead.

| Type | Typical Size |
| --- | --- |
| `BOOL` | 1 bit (packed) or 1 byte (platform-dependent) |
| `BYTE`, `SINT`, `USINT` | 1 byte |
| `INT`, `UINT`, `WORD` | 2 bytes |
| `DINT`, `UDINT`, `DWORD`, `REAL`, `TIME` | 4 bytes |
| `LINT`, `LREAL`, `LWORD`, `LTIME` | 8 bytes |
| `STRING[n]` | $n$ + 2 bytes header on Siemens-style platforms (varies elsewhere) |
| `WSTRING[n]` | $2n$ + 4 bytes on Siemens-style platforms (varies elsewhere) |

For an array of $N$ elements of a structure of size $s$:

$$S_{array} = N \cdot s$$

Example: 500 recipes of 60 bytes each need $500 \times 60 = 30{,}000$ bytes, about 30 KB. Compare against the work memory and retentive capacity of the CPU.

#### Planning Checklist

| Item | Question |
| --- | --- |
| Work memory | Do code plus data plus instance data fit with headroom? |
| Load memory | Is there room for the project, documentation, and recipes? |
| Retentive memory | Does the retained total fit the CPU limit? |
| Fragmentation | Do repeated online edits or block changes fragment memory on this platform? |
| Growth | Is there spare capacity for added equipment and features? |

Check the controller's memory diagnostic or resource report rather than relying on estimates alone.

---

### Design Guidance

```mermaid
flowchart TD
    A[Data to be stored] --> B{Belongs to one function block instance?}
    B -- Yes --> C[Instance data: VAR / VAR_OUTPUT in the block]
    B -- No --> D{Shared by several blocks?}
    D -- No --> E[Local or program-level data]
    D -- Yes --> F{Exchanged by fixed offset with an external device?}
    F -- Yes --> G[Global DB, fixed layout, documented byte map]
    F -- No --> H[Global DB or structure, optimized, symbolic access]
    G --> I{Must survive restart?}
    H --> I
    I -- Yes --> J[Flag retentive, validate at startup]
    I -- No --> K[Non-retentive]
```

**Organization**

- Group data by function or equipment (for example `Conveyor_Data`, `Recipe_Data`, `HMI_Interface`), not by data type.
- Use user-defined types for repeating structures.
- Keep a separate, small interface block for HMI and external exchange so that internal changes do not alter the published layout.
- Number blocks in documented ranges (for example 1-99 system, 100-199 equipment, 200-299 recipes) where numbering is manual.

**Performance and Safety**

- Prefer optimized access for internal data to save memory and allow flexible layout.
- Avoid copying large structures every scan. Pass them as `IN_OUT` references, or copy only on change.
- Check array indices before use to avoid out-of-range access faults.
- Keep write access to a data block limited to one owner, with other code reading it.
- Protect critical blocks against unintended external writes where the platform allows.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Overlapping absolute addresses (`DBW4` and `DBD4`) | One write corrupts another value | Use symbolic access; document the byte map |
| Using absolute offsets on an optimized block | Not permitted, or values wrong after layout change | Use non-optimized blocks where offsets are needed |
| Changing a data block layout after deployment | Retained values lost; HMI and external clients mismatched | Version the interface; plan a controlled migration |
| Ignoring endianness in cross-platform exchange | Reversed multi-byte values | Swap bytes or words as required |
| Assuming identical padding on all platforms | Corrupted exchange blocks | Define explicit fixed-layout structures and verify offsets |
| Array index out of range | Runtime error, CPU fault, or memory corruption | Clamp or validate indices before access |
| Exceeding work or retentive memory | Download error or lost retentive data | Monitor memory use; retain only essentials |
| Using one DB for everything | Hard to maintain; large online changes | Split by function and use types |
| Too many single-instance DBs | Cluttered project | Use multi-instance blocks for repeated equipment |
| Expecting initial values to apply on every restart | Retained values persist after warm start | Understand start values versus actual values |
| Writing to the process image output from several places | Last write wins; unexpected output state | Write each output in one place |
| Reading inputs mid-scan and assuming live values | Stale image values | Understand process image timing; use direct access only when justified |
| Forgetting that memory-card or download changes may reset DB values | Process data reset | Plan backup and restore of actual values |

---

### Testing and Diagnostics

- **Watch tables and monitoring:** observe DB members online by symbol. Compare actual values with start values.
- **Memory resource report:** review used and free work, load, and retentive memory after each significant change.
- **Cross-reference:** locate every read and write of a data block or address to detect unintended writers.
- **Layout verification:** confirm the byte offsets of fixed-layout blocks against the external device's documentation.
- **Restart tests:** exercise warm start, cold start, and download to confirm which values persist.
- **Boundary tests:** drive array indices to their limits and confirm that guards prevent out-of-range access.
- **Backup and restore:** verify that actual values can be saved and reloaded, where the platform supports it.

**Conclusion**

Memory areas give a PLC a structured place for code, I/O images, working data, and retained data, while data blocks provide organized, typed containers for related variables within that memory. Global data blocks share information across the program, instance data blocks hold the state of function block instances, and user-defined types keep layouts consistent. The main design decisions concern access mode (optimized versus fixed offset), retention, memory budget, and the stability of any layout shared with external systems. Because memory organization, address formats, alignment, and retention rules differ across vendors, CPU families, and software versions, confirm the details against the documentation of the target controller.

**Related Topics**

- Process image, scan cycle, and I/O update timing
- Function blocks, instances, and multi-instance design
- User-defined types, structures, and arrays
- Tag-based and address-based memory models
- Constants and retentive variables
- Global and local variables
- Endianness, byte ordering, and data alignment
- Communication data exchange: fixed-layout interface blocks and OPC UA symbolic access
- Memory cards, load memory, and backup of actual values
- Indirect addressing, pointers, and `VARIANT` / `ANY` parameters
- Startup validation of retained data
- Memory diagnostics and resource planning
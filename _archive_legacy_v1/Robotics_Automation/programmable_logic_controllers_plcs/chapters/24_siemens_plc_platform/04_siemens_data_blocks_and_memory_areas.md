## Siemens Data Blocks and Memory Areas


### Introduction

Siemens S7-1200 and S7-1500 controllers, engineered with the Totally Integrated Automation Portal (TIA Portal, Siemens' unified engineering environment), organize program data into distinct **memory areas** and **data blocks (DBs)**. Memory areas provide fixed, address-based storage such as the process image of inputs and outputs and bit memory. Data blocks provide structured, user-defined storage that can be global or tied to a function block instance. Understanding how these areas differ in scope, retentivity, addressing, and access is essential for reliable program design, HMI integration, and communication with external systems.

**Key Points**

- The CPU separates **load memory** (non-volatile storage of the project), **work memory** (volatile execution memory), and **retentive memory** (data preserved through power loss or STOP-to-RUN transitions).
- Address-based areas include **I** (inputs), **Q** (outputs), **M** (bit memory), **L** (temporary local data), and peripheral access (`:P`).
- **Global DBs** store shared data. **Instance DBs** store the static data of a function block (FB).
- S7-1200/1500 DBs default to **optimized block access**, which uses symbolic addressing with a compiler-managed layout. **Standard (non-optimized) access** keeps a fixed, offset-based layout.
- Retentivity is configured per variable in optimized DBs, and per byte range for bit memory.
- Memory sizes, retentive capacity, and some behaviors vary by CPU model and firmware version [Unverified for individual models], so consult the datasheet.

### CPU Memory Architecture

```mermaid
flowchart TD
    A[CPU Memory] --> B[Load Memory]
    A --> C[Work Memory]
    A --> D[Retentive Memory]

    B --> B1[Program blocks, DBs, configuration]
    B --> B2[Internal and memory card storage]

    C --> C1[Code work memory]
    C --> C2[Data work memory]
    C --> C3[Process image I and Q]
    C --> C4[Bit memory M]
    C --> C5[Local stack L]

    D --> D1[Retentive M bytes]
    D --> D2[Retentive DB variables]
    D --> D3[Technology object data]
```

| Memory | Volatility | Purpose |
| --- | --- | --- |
| **Load memory** | Non-volatile | Stores the downloaded project (blocks, data, hardware configuration). Can be extended with a SIMATIC memory card |
| **Work memory** | Volatile | Holds the code and data that the CPU actually executes. Content is copied from load memory at startup |
| **Retentive memory** | Non-volatile behavior for selected data | Keeps designated values through power cycles and restarts |
| **System memory** | Volatile | Process images, bit memory, timers, counters, and local stacks |

On S7-1200, the internal load memory is limited and is typically extended with a memory card. On S7-1500, a SIMATIC memory card is required for operation, because it holds the load memory. Details vary by model [Unverified].

**Data flow at power-up**

1. The CPU copies the program and data from load memory to work memory.
2. Retentive values are restored from retentive storage.
3. Non-retentive values are initialized with their start values.
4. Startup OBs (for example OB100) run once before cyclic execution begins.

### Address-Based Memory Areas

| Area | Prefix | Description | Typical use |
| --- | --- | --- | --- |
| **Process image input** | `%I` | Snapshot of input states taken at the start of the cycle | Sensor and pushbutton signals |
| **Process image output** | `%Q` | Output values written to the modules at the end of the cycle | Contactors, valves, lamps |
| **Bit memory** | `%M` | Global, address-based memory | Flags, small shared variables |
| **Local data (temp)** | `L` (symbolic `#`) | Block-local, valid only during one call | Intermediate calculation values |
| **Peripheral I/O** | `%I0.0:P`, `%Q0.0:P` | Direct access to the module, bypassing the process image | Fast reading or writing within a scan |
| **Timers and counters** | IEC objects | Instance data of `TON`, `CTU`, and similar | Stored in DBs, not in fixed areas |

#### Address Notation

Addresses combine an area, a size, and a location.

| Size letter | Width | Example | Meaning |
| --- | --- | --- | --- |
| `X` (or none for bits) | 1 bit | `%I0.3`, `%M10.0` | Bit 3 of input byte 0, bit 0 of memory byte 10 |
| `B` | 8 bits | `%MB10` | Byte 10 |
| `W` | 16 bits | `%MW10` | Word starting at byte 10 (bytes 10 and 11) |
| `D` | 32 bits | `%MD10` | Double word starting at byte 10 (bytes 10 to 13) |
| `L` | 64 bits | `%ML10` | Long word (support varies by family and version) |

Overlapping addresses share storage. For example, `%MW10` overlaps `%MB10` and `%MB11`, and `%MD10` overlaps both. Writing to one changes the others, a frequent source of bugs.

#### Process Image Behavior

The process image gives the program a consistent view of inputs during one scan. Inputs are read once at the start of the cycle, and outputs are written once at the end.

- **Peripheral access** (the `:P` suffix) reads or writes the module directly, which is useful for fast reaction but breaks scan consistency for that signal.
- Writing to an output with `:P` also updates the process image on many configurations, but confirm behavior for the module in use [Unverified].
- Process image partitions can be assigned to specific OBs (for example a cyclic interrupt OB) so that fast tasks get their own consistent snapshot.

#### Clock and System Memory Bytes

CPU properties can enable a **clock memory byte** (bits toggling at fixed frequencies such as 10 Hz, 5 Hz, 2.5 Hz, 2 Hz, 1.25 Hz, 1 Hz, 0.625 Hz, 0.5 Hz) and a **system memory byte** (for example a first-scan bit and an always-TRUE bit). The chosen byte in `M` memory is then reserved, so do not use it for other purposes.

### Data Blocks

#### Data Block Types

| Type | Scope | Created by | Typical use |
| --- | --- | --- | --- |
| **Global DB** | Accessible from any block | The engineer | Shared recipes, machine settings, interfaces to HMI and other systems |
| **Instance DB** | Tied to one FB instance | Automatically, when an FB is called | Static data of an FB call |
| **Multi-instance** | Stored within the calling FB's instance DB | Declared as a static variable of the calling FB | Reusing FBs (for example timers and motor blocks) without creating many separate DBs |
| **Array DB** | A global DB built from an array of a data type | The engineer | Data with indexed access such as recipes |
| **Type-based DB** | A global DB based on a PLC data type (UDT) | The engineer | Consistent structured data |

```mermaid
flowchart LR
    OB1[OB1] -->|calls with instance| FB1[FB_Motor]
    OB1 -->|calls with instance| FB2[FB_Motor]
    FB1 --- IDB1[Instance DB 1]
    FB2 --- IDB2[Instance DB 2]
    OB1 -.->|reads and writes| GDB[Global DB: MachineData]
    FB1 -.-> GDB
    HMI[HMI or SCADA] -.->|symbolic access| GDB
```

#### Global Data Blocks

Global DBs hold variables that can be read and written by any block. Each variable has a name, data type, optional start value, optional retain flag, and (in standard access) a fixed offset.

Design guidelines:

- Group related values in structures rather than scattering loose variables.
- Prefer PLC data types (UDTs) so a structure is defined once and reused.
- Restrict write access by convention: designate one block as the owner that writes each variable.

#### Instance Data Blocks

When an FB is called, an instance DB holds:

- `Input`, `Output`, and `InOut` parameters (InOut stored as references, depending on type)
- `Static` variables (persist between calls)

`Temp` variables are not stored in an instance DB. They live on the local stack and exist only during the call.

**Multi-instance advantage:** calling a timer or another FB inside a parent FB as a static multi-instance avoids extra DB objects and keeps the parent self-contained.

### Optimized vs. Standard Block Access

| Aspect | Optimized access | Standard (non-optimized) access |
| --- | --- | --- |
| Addressing | Symbolic only | Symbolic and absolute (offset-based) |
| Memory layout | Chosen by the compiler | Fixed, defined by declaration order |
| Memory usage | Efficient, with alignment handled by the compiler | May include padding |
| Performance | Generally better [Inference; depends on CPU and access pattern] | Comparable for simple access |
| Retentivity | Set per variable | Set for the whole DB (all-or-nothing on many CPUs) |
| Reload without reinitialization | Supported for many changes (block interface changes can be applied while retaining values, depending on version) | Interface changes generally reinitialize the DB |
| External access by offset | Not possible | Possible (for example `DB1.DBX0.0`) |
| PUT/GET compatibility | Not accessible | Accessible |

**Switching access mode:** changing the access setting on an existing DB typically forces recompilation and can reset the stored values. Plan the change and back up current values first.

**Example: standard access layout**

In a standard-access DB, offsets are assigned in declaration order with alignment rules.

| Variable | Type | Offset |
| --- | --- | --- |
| `Enable` | `Bool` | 0.0 |
| `Mode` | `Byte` | 1.0 |
| `Setpoint` | `Real` | 2.0 |
| `Counter` | `Int` | 6.0 |

Booleans pack into a byte. Words and larger types align to even byte boundaries in the classic S7 layout. Exact alignment rules can vary by data type and family, so confirm in the online layout view.

### Symbolic and Absolute Addressing

**Symbolic address format**



```
"MachineData".Recipe.Temperature
```

The quoted name is the DB, followed by the path into the structure.

**Absolute address format (standard access only)**



```
DB1.DBD2
```

This addresses double word 2 of DB1. The symbolic form is preferred because it survives layout changes.

**Slice access**

Bits, bytes, and words can be extracted from larger types with slice syntax in SCL, for example `"Data".Status.%X3` for bit 3, `"Data".Status.%B1` for byte 1, and `"Data".Status.%W0` for word 0. Supported slices depend on the data type and the CPU family.

### Data Types in Data Blocks

| Category | Types | Approximate size |
| --- | --- | --- |
| Bit | `Bool` | 1 bit (packed in a byte) |
| Bit strings | `Byte`, `Word`, `DWord`, `LWord` | 8, 16, 32, 64 bits |
| Integers | `SInt`, `Int`, `DInt`, `LInt` and unsigned counterparts | 8 to 64 bits |
| Floating point | `Real`, `LReal` | 32, 64 bits |
| Time | `Time`, `LTime`, `Date`, `Time_Of_Day`, `DTL` | 32 to 96 bits |
| Strings | `String[n]`, `WString[n]` | n + 2 bytes for `String`, with a default maximum of 254 characters |
| Composite | `Array[lo..hi] of type`, `Struct`, UDT | Sum of elements plus alignment |

Availability of 64-bit types and other newer types varies between S7-1200 and S7-1500 and between firmware versions [Unverified].

**Arrays**



```
Values : Array[0..9] of Real;
Grid   : Array[1..4, 1..4] of Int;
```

Multi-dimensional arrays are supported. Indexing outside the declared bounds causes a runtime programming error, which can trigger an error OB or a STOP depending on configuration.

### PLC Data Types (UDTs)

A **PLC data type** is a reusable structure defined once in the project and used in DBs, block interfaces, and other UDTs.



```
TYPE "UDT_Motor"
VERSION : 0.1
   STRUCT
      Cmd_Start : Bool;
      Cmd_Stop  : Bool;
      Sts_Run   : Bool;
      Sts_Fault : Bool;
      Speed_SP  : Real;
      Speed_PV  : Real;
   END_STRUCT;
END_TYPE
```

Benefits:

- Changing the UDT updates every use, keeping structures consistent.
- HMI tags can be generated for a whole structure.
- Nested UDTs allow hierarchical models such as machine, station, and device.

Editing a UDT that is already in use can require updating the dependent blocks and can affect stored values, so review the update dialog carefully.

### Retentive Memory

Retentivity determines which values survive a power cycle or a STOP-to-RUN transition.

| Item | How retentivity is set |
| --- | --- |
| **Bit memory (`M`)** | A number of retentive bytes starting at `MB0`, set in the CPU properties |
| **Optimized DB variables** | A **Retain** checkbox on each variable |
| **Standard-access DB** | A single Retain setting for the entire DB on many CPUs |
| **Instance DB** | Retain flag per static variable; for multi-instances, the flag is set in the parent block interface |
| **Timers and counters** | Follow the instance data retain setting (for example `TONR` needs a retentive instance) |
| **Technology objects** | Some data (for example PID tuning results) is stored retentively by design |

**Guidelines**

- Retain only what is needed. The retentive area is limited, and CPU-specific limits apply [Unverified for individual models].
- Keep configuration and counters (running totals, recipes) retentive, and keep transient state (commands, sequence steps, alarms) non-retentive to avoid restarting into an undefined condition.
- Retentive data does not survive a **memory reset** or **factory reset**.

**Start values vs. actual values**

Each DB variable has a **start value**, which is loaded when the DB is initialized, and an **actual value**, which is the current runtime content. Downloads can either keep the actual values (for retained or unchanged variables) or overwrite them with start values, depending on the download options and the type of change.

**Snapshot and reload**

TIA Portal can take a **snapshot** of actual values and copy them to start values, allowing runtime-tuned parameters to be preserved as defaults. Use this deliberately, because it changes the initial state of the DB.

### Local Data and the Stack

| Section | Storage | Lifetime |
| --- | --- | --- |
| `Temp` | Local stack (`L` memory) | One block call |
| `Input` / `Output` | Instance DB (FB) or local stack (FC) | FB: persistent; FC: one call |
| `Static` | Instance DB | Persistent between calls |
| `Constant` | Compile-time | Not stored as runtime data |

Each OB has a limited local data area, and nested calls consume it. Excessive temp variables or deep call nesting can exhaust local memory, which the CPU reports as a fault. Local memory sizes differ by CPU and OB priority [Unverified].

**Key rule:** `Temp` variables are not initialized automatically on every CPU and version. Always assign a value before reading it.

### Working with Data Blocks in SCL

**Example**

```pascal
FUNCTION_BLOCK "FB_RecipeHandler"
VERSION : 0.1
   VAR_INPUT
      LoadCmd   : Bool;
      RecipeNo  : Int;
   END_VAR
   VAR_OUTPUT
      Valid     : Bool;
   END_VAR
   VAR
      LoadTrig  : R_TRIG;
   END_VAR
   VAR_TEMP
      Idx : Int;
   END_VAR

BEGIN
   #LoadTrig(CLK := #LoadCmd);
   #Valid := FALSE;

   IF #LoadTrig.Q THEN
      // Validate the index before using it
      IF (#RecipeNo >= 1) AND (#RecipeNo <= 10) THEN
         #Idx := #RecipeNo;
         "MachineData".Active.Temperature := "RecipeDB".Recipes[#Idx].Temperature;
         "MachineData".Active.Duration    := "RecipeDB".Recipes[#Idx].Duration;
         #Valid := TRUE;
      END_IF;
   END_IF;
END_FUNCTION_BLOCK
```

**Output**

| RecipeNo | LoadCmd | Result |
| --- | --- | --- |
| 3 | Rising edge | Recipe 3 values copied to `MachineData.Active`; `Valid` TRUE for that scan |
| 0 | Rising edge | Index rejected; no copy; `Valid` remains FALSE |
| 11 | Rising edge | Index rejected; no copy; `Valid` remains FALSE |

The example assumes `"RecipeDB"` is a global DB containing `Recipes : Array[1..10] of "UDT_Recipe"` and that `"MachineData"` contains an `Active` structure with matching members. Validate array indices before use, because out-of-range access causes a programming error. Exact syntax can vary by TIA Portal version.

### Dynamic Access with Variant and References

| Mechanism | Description | Notes |
| --- | --- | --- |
| `Variant` | Pointer to a variable of any type, passed as a block parameter | Used with instructions such as `TypeOf`, `MOVE_BLK_VARIANT`, `VariantGet`, and `VariantPut` |
| `REF_TO` / `REF()` | Typed references (on newer families and versions) | Available on S7-1500 and newer firmware [Unverified] |
| `ARRAY[*]` | Variable-length array parameter | For generic array handling in block interfaces |
| `PEEK` / `POKE` | Read or write memory by area and offset | Works with standard-access DBs and memory areas; not with optimized DBs |
| Indirect indexing | Array element chosen by a variable | Requires bounds checking |

Variant-based processing enables generic blocks such as "copy any array" or "serialize any structure," at the cost of runtime checks and some performance overhead.

### Interaction with HMI, OPC UA, and External Systems

| Interface | Access to optimized DBs | Access to standard DBs |
| --- | --- | --- |
| HMI (WinCC in TIA Portal, symbolic connection) | Yes, symbolic | Yes |
| OPC UA server | Yes, based on the configured server interface or enabled variables (version and license dependent) | Yes |
| S7 communication (PUT/GET) from third parties | Not possible | Possible when PUT/GET is enabled |
| Absolute addressing by offset | Not possible | Possible |
| Open User Communication (`TSEND_C`, `TRCV_C`) | Send and receive buffers can be any DB structure, and standard access is often chosen so the byte layout is predictable | Predictable byte layout |

When exchanging data with third-party systems that need a defined byte layout (for example a custom TCP protocol), use a **standard-access DB** for the exchange buffer, or serialize data explicitly into a byte array.

Enabling PUT/GET reduces access protection, so enable it only when required and restrict network access accordingly.

### Memory Management Considerations

- **Work memory usage:** shown per block in TIA Portal and in the online memory usage view. Check headroom before adding large arrays.
- **Load memory:** typically much larger than work memory, and it stores the project including comments and symbol information.
- **Large arrays and strings:** a `String[254]` consumes 256 bytes per element, so arrays of strings grow quickly.
- **Memory reserve:** reserve space in DBs for future extension if the design requires reloading without reinitialization (a reserve can be configured for some DB types).
- **Fragmentation:** on some CPUs, repeated downloads and deletions can fragment work memory, and a compact memory operation may be needed [Unverified for current firmware].
- **Memory card:** wear and capacity limits apply. Use industrial-rated cards and follow the vendor's handling guidance.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Values reset after power cycle | Variable not marked retentive, or the retentive area exceeded | Retain flags, CPU retentive settings |
| Values reset after download | Interface change forced reinitialization | Download preview, access mode, reinitialization settings |
| CPU goes to STOP with a programming error | Array index out of range or invalid pointer | Diagnostic buffer, error OB (OB121) |
| HMI shows "invalid address" | DB layout changed or HMI not recompiled | Recompile HMI, refresh tag connection |
| External system reads wrong values | Optimized access enabled or offset mismatch | Access mode, byte layout |
| Unexpected changes in `M` values | Overlapping addresses, or clock and system memory bytes reused | Cross-reference list, CPU properties |
| Memory full at download | Work or load memory exceeded | Memory usage view, block sizes |

**Useful tools:** cross-reference list, assignment list (address map), watch tables, block comparison, diagnostic buffer, and the online **memory usage** view.

### Design Best Practices

1. Use **optimized access** by default, and standard access only for interfaces that require fixed offsets.
2. Define structures as **UDTs** and instantiate them in global DBs or FB interfaces.
3. Keep **temporary intermediate values** in `Temp`, and use `Static` for state that must persist.
4. Mark **retentive** only what genuinely needs to survive power loss.
5. **Validate array indices** and Variant types before use.
6. Avoid **overlapping** `M` addresses, or eliminate bit memory in favor of DB variables entirely.
7. Use **multi-instances** to keep FB hierarchies compact.
8. Document each DB's **owner** (the block responsible for writing) to avoid write conflicts.
9. Use **naming conventions** for prefixes such as command (`Cmd_`), status (`Sts_`), and setpoint (`SP_`).
10. **Back up** actual values before changing block interfaces or access modes.

### Common Pitfalls

- Assuming optimized DBs can be read by absolute offset from external devices.
- Forgetting that changing the interface of a standard-access instance DB reinitializes values.
- Overlapping `MW`, `MD`, and `MB` addresses unintentionally.
- Marking everything as retentive, exhausting the retentive area.
- Using `Temp` variables before assigning them a value.
- Confusing **start values** with **actual values** after a download.
- Writing the same DB variable from several blocks with no clear ownership.
- Ignoring the process image and mixing `:P` peripheral access with regular I/O reads.
- Storing large string arrays that consume more memory than expected.
- Skipping bounds checks on array indices.

**Conclusion**

Siemens controllers separate address-based memory areas, temporary local data, and structured data blocks, each with defined scope, lifetime, and retentivity. Global and instance DBs, especially when built on PLC data types and accessed through optimized symbolic addressing, give a robust foundation for scalable programs. Standard-access DBs remain useful where a fixed byte layout is required for external interfaces. Reliable designs depend on deliberate retentivity choices, disciplined ownership of data, bounds-checked access, and careful handling of downloads and interface changes. Memory sizes, retentive capacities, and some behaviors differ by CPU model and firmware version, so confirm specifics against the manuals for the target device.

**Related Topics**

- Optimized versus non-optimized block access in depth
- PLC data types (UDTs) and structured data modeling
- Retentive data strategies and power-fail handling
- Process image partitions and peripheral access
- Variant, references, and generic block programming
- Function block instances and multi-instances
- OPC UA server interface and variable exposure
- Data exchange with third-party systems using Open User Communication
- Recipe management and data logging
- Diagnostic buffer, error OBs, and programming error handling
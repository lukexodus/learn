## Optimized Versus Standard Block Access

### Overview

In the S7-1200 and S7-1500 controller families, every data block (DB) and most code blocks (organization blocks, functions, and function blocks) carry a property called **Optimized block access**. It decides how the CPU arranges the block's variables in memory and whether a variable can be reached by an absolute address.

- **Optimized access** means the compiler chooses the memory layout. Variables are reached *only by symbolic name*, and the byte offsets are not exposed or guaranteed.
- **Standard access** (also called *non-optimized*) means variables are laid out in declaration order with fixed, documented offsets. Variables can be reached both symbolically and by absolute address (for example `%DB10.DBW2`), which is how S7-300/400 controllers always worked.

Three terms are used throughout:

- A **data block (DB)** is a named memory container holding user variables. A *global DB* is shared by all blocks, and an *instance DB* belongs to one function block call.
- **TIA Portal** (Totally Integrated Automation Portal) is Siemens' engineering framework in which STEP 7 programs are created, compiled, and downloaded.
- **Symbolic addressing** refers to data by name (for example `"DB_Motors".Motor[1].Speed_SP`), while **absolute addressing** refers to it by memory location (for example `%DB5.DBD4`).

Optimized access is the default and the recommendation for new projects. Standard access remains available for compatibility with partners that depend on fixed offsets. Availability of specific features varies by CPU family, firmware version, and TIA Portal version.

### Platform Support

| Platform | Optimized access | Standard access | Notes |
| --- | --- | --- | --- |
| S7-300 / S7-400 | Not available | Always | Absolute addressing is the native model. |
| S7-1200 | Available from firmware V4.0 onward | Available | Earlier firmware offers standard access only. [Unverified: confirm the exact firmware boundary in the CPU manual.] |
| S7-1500 | Available | Available | New blocks default to optimized. Migrated S7-300/400 blocks are typically standard. |
| S7-1500 Software Controller, ET 200SP CPUs | Available | Available | Same block model as S7-1500. |

### How Each Mode Stores Data

#### Standard Layout Rules

In a standard-access DB, variables are placed in **declaration order**, and each variable's offset follows alignment rules:

- `Bool` variables fill the bits of a byte in sequence.
- `Byte`, `Char`, and `SInt` start at the next byte boundary.
- `Int`, `UInt`, `Word`, `DInt`, `UDInt`, `DWord`, `Real`, `Time`, and similar types start at an **even byte address**.
- Structures, arrays of non-`Bool` types, and strings start at an even byte address.
- The total block length is padded to an even number of bytes.

The padding added before a word-aligned variable whose natural offset is $o$ is:

$$pad = 2\left\lceil \frac{o}{2} \right\rceil - o$$

Alignment details vary by CPU family and data type, so confirm them in the CPU manual before depending on specific offsets.

#### Optimized Layout

In an optimized block, the compiler places variables to **minimize padding and speed up access** on the target CPU. Consequences:

- The order of declaration does not determine the order in memory.
- Offsets can change after a recompile or a firmware or TIA Portal version change.
- No absolute address exists for a variable in an optimized block. The editor does not show an offset column, and absolute accessors such as `%DB10.DBW2` cannot refer to it.
- Each variable can be marked **retentive** individually (CPU and firmware dependent). Standard blocks can only be retentive as a whole.
- The CPU can offer a **memory reserve** for the block, so that variables can be added later without reinitializing existing data (see the download section).

#### Layout Comparison

Consider this declaration order: `a : Bool; b : Int; c : Bool; d : Real; e : Byte;`

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 400" width="860" height="400" role="img" aria-label="Standard versus optimized memory layout of five variables">
<title>(svg_diagram) Standard Versus Optimized Memory Layout</title>
<rect width="860" height="400" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">(svg_diagram) Standard Versus Optimized Memory Layout</text>
<text x="20" y="75" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Standard (declaration order, alignment padding)</text>
<text x="127" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0</text>
<text x="182" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">1</text>
<text x="237" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">2</text>
<text x="292" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">3</text>
<text x="347" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">4</text>
<text x="402" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">5</text>
<text x="457" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">6</text>
<text x="512" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">7</text>
<text x="567" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">8</text>
<text x="622" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">9</text>
<text x="677" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">10</text>
<text x="732" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">11</text>
<rect x="100" y="112" width="55" height="50" fill="#fff4d6" stroke="#444444" stroke-width="2" />
<text x="127" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">a</text>
<rect x="155" y="112" width="55" height="50" fill="#cfd8dc" stroke="#444444" stroke-width="2" />
<text x="182" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">pad</text>
<rect x="210" y="112" width="110" height="50" fill="#e3f1fb" stroke="#444444" stroke-width="2" />
<text x="265" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">b (Int)</text>
<rect x="320" y="112" width="55" height="50" fill="#fff4d6" stroke="#444444" stroke-width="2" />
<text x="347" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">c</text>
<rect x="375" y="112" width="55" height="50" fill="#cfd8dc" stroke="#444444" stroke-width="2" />
<text x="402" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">pad</text>
<rect x="430" y="112" width="220" height="50" fill="#e6f6e6" stroke="#444444" stroke-width="2" />
<text x="540" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">d (Real)</text>
<rect x="650" y="112" width="55" height="50" fill="#f3e5f5" stroke="#444444" stroke-width="2" />
<text x="677" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">e</text>
<rect x="705" y="112" width="55" height="50" fill="#cfd8dc" stroke="#444444" stroke-width="2" />
<text x="732" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">pad</text>
<text x="100" y="188" font-family="Arial, sans-serif" font-size="12" fill="#111111">12 bytes total, 3 padding bytes. Offsets fixed by declaration order, e.g. d = %DBD6.</text>
<text x="20" y="225" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Optimized (compiler-chosen order, illustrative)</text>
<text x="127" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">0</text>
<text x="182" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">1</text>
<text x="237" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">2</text>
<text x="292" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">3</text>
<text x="347" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">4</text>
<text x="402" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">5</text>
<text x="457" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">6</text>
<text x="512" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">7</text>
<rect x="100" y="262" width="220" height="50" fill="#e6f6e6" stroke="#444444" stroke-width="2" />
<text x="210" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">d (Real)</text>
<rect x="320" y="262" width="110" height="50" fill="#e3f1fb" stroke="#444444" stroke-width="2" />
<text x="375" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">b (Int)</text>
<rect x="430" y="262" width="55" height="50" fill="#f3e5f5" stroke="#444444" stroke-width="2" />
<text x="457" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">e</text>
<rect x="485" y="262" width="55" height="50" fill="#fff4d6" stroke="#444444" stroke-width="2" />
<text x="512" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">a, c</text>
<text x="100" y="338" font-family="Arial, sans-serif" font-size="12" fill="#111111">About 8 bytes (illustrative). The real layout is internal and not exposed as absolute addresses.</text>
<rect x="100" y="360" width="16" height="16" fill="#cfd8dc" stroke="#444444" stroke-width="1" />
<text x="124" y="373" font-family="Arial, sans-serif" font-size="12" fill="#111111">= padding byte (unused)</text>
</svg>

**Example**

Using the layout above, the memory saving of the optimized arrangement over the standard one is:

$$saving = \frac{size_{std} - size_{opt}}{size_{std}} = \frac{12 - 8}{12} \approx 33\%$$

The real optimized footprint depends on the CPU, firmware, and the compiler's internal choices, so the block's reported size in TIA Portal is the reference. Savings are larger for structures that mix many `Bool`, `Byte`, and word-sized variables, and negligible for blocks made of uniform arrays of `Real` or `DInt`.

### Feature Comparison

| Aspect | Optimized access | Standard (non-optimized) access |
| --- | --- | --- |
| Addressing | Symbolic only | Symbolic and absolute (`%DBn.DBXm.n`, `%DBn.DBWm`, ...) |
| Memory layout | Compiler decides. Offsets are internal and may change. | Declaration order, documented alignment, fixed offsets |
| Memory use | Typically lower (less padding) | Typically higher (alignment padding) |
| Access performance | Generally better, especially on S7-1500 | Generally lower. [Unverified: relative speed depends on CPU, data types, and access pattern.] |
| Retentive setting | Per variable (CPU and firmware dependent) | Whole block |
| Download after adding variables | Can keep actual values with memory reserve and "download without reinitialization" (CPU and version dependent) | Structure changes require reinitialization of the block |
| S7 PUT/GET from a remote partner by absolute address | Not possible | Possible (with the CPU's PUT/GET permission enabled) |
| BSEND/BRCV and S7-300/400 interoperability by absolute address | Not possible | Possible |
| Legacy absolute-address HMI or third-party drivers | Not possible | Possible |
| Pointer and `ANY` parameters | Restricted. Use `Variant`. [Unverified: confirm per CPU and block type.] | Supported on CPUs that offer them |
| Dynamic arrays `Array[*]` in block interfaces | Supported on suitable CPUs | Not supported |
| Array data blocks (S7-1500) | Supported | Not applicable |
| Slice access (`.%X`, `.%B`, `.%W`) | Supported | Supported |
| `PEEK` / `POKE` and `AT` overlays | Restricted or not available. [Unverified.] | Supported |
| Symbolic access by OPC UA, HMI, and web | Supported | Supported |

### Where the Property Is Set

- **Data blocks**: right-click the block, choose **Properties**, open **Attributes**, and tick or clear **Optimized block access**. In external SCL source files this appears as the attribute `{ S7_Optimized_Access := 'TRUE' }` or `{ S7_Optimized_Access := 'FALSE' }`.
- **Function blocks**: the same property exists on the FB. The FB's instance DBs follow the FB's setting, and the interface (Input, Output, InOut, Static) is stored accordingly.
- **Functions and organization blocks**: the property affects how the block interface and Temp data are handled.
- **Default for new blocks**: optimized on S7-1200 (firmware V4.0 and later) and S7-1500.

Changing the property on an existing block makes the block and its callers inconsistent. Compile the project and review the messages. The change usually requires a **download with reinitialization**, which resets actual values to start values.

### Effects on Downloading and Online Changes

#### Start Values and Actual Values

- The **start value** is stored in load memory with the project.
- The **actual value** (monitor value) lives in work memory and changes at runtime.
- A normal download that changes a block's structure reinitializes the block, so actual values become start values.

#### Download Without Reinitialization (Optimized Blocks)

For suitable CPUs and firmware, **download without reinitialization** lets a changed optimized block be loaded while the CPU keeps the existing actual values. Typical conditions:

- The block uses optimized access.
- The change is of a supported kind (for example, adding variables, within the **memory reserve** configured for the block). Renaming existing variables, changing their data types, or restructuring them may still force reinitialization.
- The CPU is in RUN, and the project was compiled consistently.

Details (supported changes, reserve size defaults, and firmware boundaries) differ by CPU and version. [Unverified: confirm in the system manual for your CPU and TIA Portal version.]

Standard blocks do not benefit from this mechanism. Any structural change reinitializes them.

```mermaid
flowchart TD
    A["Change a DB or FB interface"] --> B{"Access mode?"}
    B -->|"Standard"| C["Structure change requires reinitialization"]
    C --> D["Download: actual values reset to start values"]
    B -->|"Optimized"| E{"Supported change within memory reserve?"}
    E -->|"Yes"| F["Download without reinitialization"]
    F --> G["Existing actual values are kept"]
    E -->|"No"| H["Reinitialization required"]
    H --> D
```

#### Practical Consequence

If a block contains values that must survive program updates (setpoints, counters, calibration data, recipes in use), plan for it:

1. Prefer optimized access with a memory reserve, so that additions do not reset data.
2. Use **Snapshot** in the DB editor to capture actual values before a risky change, and copy them to start values if needed.
3. Keep an **online backup** of the CPU before major downloads.

### Communication and Interface Implications

| Partner or function | Optimized DB | Standard DB | Guidance |
| --- | --- | --- | --- |
| TIA Portal HMI over an integrated (symbolic) connection | Works | Works | Mark variables accessible and writable as needed. Symbolic names follow structure changes automatically. |
| OPC UA server | Works | Works | Uses symbolic names. Enable the accessibility flags on the variables. |
| S7 PUT/GET (S7-1200/1500 to S7-300/400 or other S7 partners) | Not possible | Possible | Requires a standard DB and the CPU setting that permits PUT/GET access from remote partners. |
| Third-party or legacy drivers using S7 absolute addressing | Not possible | Possible | Same requirements as PUT/GET. |
| Open User Communication (TSEND/TRCV, TCON) with a non-Siemens partner | Layout is internal | Layout is fixed | Do not rely on any block's internal layout for a protocol. Serialize to a defined byte array (see the example below). |
| Modbus TCP and RTU holding-register areas | Instruction dependent | Instruction dependent | The instruction help states which DB access type and data types are accepted for the register areas. [Unverified: requirements differ by instruction and CPU.] |
| Data logging, recipes, and `MOVE_BLK_VARIANT` | Works | Works | Operate on typed variables, independent of access mode. |
| Technology objects and instruction DBs (for example PID, IEC timers) | Optimized by default | Not applicable | These are managed by the system. |

#### Security Note on PUT/GET

PUT/GET lets a remote partner read or write CPU memory by address, and the S7 protocol used for it does not provide authentication on its own. Current S7-1200/1500 firmware generally has PUT/GET permission **disabled by default**, and enabling it widens the attack surface. [Unverified: defaults depend on firmware version.] Use it only when needed, limit network access (segmentation, firewalls, protection levels), and prefer symbolic, secured alternatives (such as OPC UA with security enabled) for new interfaces.

### Working With Each Mode in Code

**Example**

A standard-access interface DB for an external partner that reads fixed offsets (the DB number is set manually to 10):

```scl
DATA_BLOCK "DB_Exchange"
{ S7_Optimized_Access := 'FALSE' }
VERSION : 0.1
NON_RETAIN
   VAR
      Cmd_Word    : Word;    // %DB10.DBW0
      Setpoint    : Real;    // %DB10.DBD2
      Status_Word : Word;    // %DB10.DBW6
      ActualValue : Real;    // %DB10.DBD8
   END_VAR
BEGIN
END_DATA_BLOCK
```

The layout is fixed: 12 bytes with `Cmd_Word` at offset 0, `Setpoint` at 2, `Status_Word` at 6, and `ActualValue` at 8. A partner using absolute addressing can read all 12 bytes of DB10, subject to the CPU's PUT/GET permission. For instance, with a Python client library (shown only as an illustration of absolute access, and requiring a network-reachable CPU with PUT/GET permission enabled):

```python
# python-snap7 style, illustrative only
data = client.db_read(10, 0, 12)   # DB number, start byte, number of bytes
```

The partner is responsible for interpreting bytes as big-endian words and IEEE 754 single-precision numbers. Siemens CPUs store multi-byte values with the most significant byte at the lowest address.

An optimized DB with symbolic access only:

```scl
DATA_BLOCK "DB_Machine"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
NON_RETAIN
   VAR
      Mode        : Int;
      Running     : Bool;
      Speed_SP    : Real;
      Setpoints   : Array[1..8] of Real;
      Recipe_Name : String[20];
   END_VAR
BEGIN
END_DATA_BLOCK
```

Program access is symbolic:

```scl
"DB_Machine".Speed_SP := 1450.0;
"DB_Machine".Setpoints[3] := 12.5;
```

Slice access works in both modes and is the way to address bits of an elementary variable in an optimized block:

```scl
"DB_Machine".Mode.%X0 := TRUE;     // bit 0 of an Int variable
```

Because the layout of an optimized block is not guaranteed, a protocol payload should be built explicitly. The `Serialize` and `Deserialize` instructions convert structured data to and from a byte array in a defined (big-endian) order:

```scl
// "DB_Tx".Buffer is Array[0..63] of Byte; #pos is an InOut DInt starting at 1
#pos := 1;
#err := Serialize(SRC_VARIABLE := "DB_Machine".Speed_SP,
                  DEST_ARRAY   := "DB_Tx".Buffer,
                  POS          := #pos);
// #pos now points past the serialized data and can be reused for the next field
```

[Unverified: confirm parameter names, supported data types, and treatment of `Bool` members in the instruction help for your CPU.]

An FB with the property set in its source (instance DBs follow it):

```scl
FUNCTION_BLOCK "FB_Pump"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
   VAR_INPUT
      Start : Bool;
   END_VAR
   VAR_OUTPUT
      Run : Bool;
   END_VAR
   VAR
      latch : Bool;
   END_VAR
BEGIN
   #latch := #Start OR #latch;
   #Run := #latch;
END_FUNCTION_BLOCK
```

### Retentive Data in Each Mode

| Mode | How retention is set |
| --- | --- |
| Standard DB | One setting for the whole block: all variables retentive, or none |
| Optimized DB | Per variable (a **Retain** checkbox in the DB editor) |
| FB instance (optimized FB) | Per static variable: **Non-retain**, **Retain**, or **Set in IDB** (the instance DB decides) |
| FB instance (standard FB) | Whole-block retention, set on the instance DB |

Retentive memory is limited and CPU dependent. Per-variable retention in optimized blocks makes it practical to retain only setpoints, counters, and operating hours rather than whole structures.

### Migration Between Modes

#### Standard to Optimized

Typical reasons: reducing memory, performance, per-variable retention, dynamic arrays, and download without reinitialization. Checklist before switching a block:

1. **Cross-reference** the block's variables and DB number to find absolute accesses (`%DBx.DBy`), `PEEK`, `POKE`, `AT` overlays, pointers, and `ANY` parameters. Replace them with symbolic access, slice access, or `Variant` handling.
2. **List external partners** that read or write the block by absolute address (PUT/GET, third-party drivers, legacy HMI, S7-300/400 stations). They will break after the switch, and each one needs a replacement interface.
3. **Check communication payloads** that currently send the block's raw memory. Replace them with explicit serialization into a defined byte array.
4. **Plan the download**: switching reinitializes the block, so capture and restore important actual values.
5. **Recompile** the project, fix inconsistencies in callers, and test with simulation (PLCSIM or PLCSIM Advanced) before commissioning.

#### Optimized to Standard

Needed rarely, typically to give an external partner stable absolute offsets. Move only the **interface data** into a dedicated standard DB, and keep the rest of the program optimized. Copy data between the two with structured assignment or `MOVE_BLK_VARIANT`. This isolates the compatibility requirement without giving up the benefits elsewhere.

#### Mixing Modes

A project can contain both modes. Some call relationships have restrictions, for example around multi-instances of FBs and passing structured data between blocks of different modes. [Unverified: the exact restrictions depend on CPU and TIA Portal version. Check the compile messages and the information system.]

### Choosing a Mode

```mermaid
flowchart TD
    A["New or existing data block"] --> B{"External partner needs fixed absolute offsets?"}
    B -->|"Yes (PUT/GET, S7-300/400, legacy driver)"| C["Standard access, interface DB only"]
    C --> D["Enable PUT/GET only if required, restrict network access"]
    B -->|"No"| E{"Needs Array[*], per-variable retain, or download without reinit?"}
    E -->|"Yes"| F["Optimized access"]
    E -->|"No"| G["Optimized access (default recommendation)"]
    F --> H["Use symbolic access, OPC UA, or Serialize for external data"]
    G --> H
```

| Situation | Recommended mode |
| --- | --- |
| New S7-1200/1500 project, program-internal data | Optimized |
| Equipment data in UDTs and arrays (motors, valves, loops) | Optimized |
| Function block instance data | Optimized |
| Recipes, parameters, and values that must survive program updates | Optimized with memory reserve, retain set per variable |
| Exchange area for an S7-300/400 station using PUT/GET or BSEND/BRCV | Standard (dedicated interface DB) |
| Legacy third-party driver reading by absolute address | Standard (dedicated interface DB), or replace the driver or interface |
| Modern interface to SCADA, MES, or cloud gateway | Optimized with OPC UA (symbolic) |
| Raw byte-level telegram for a custom protocol | Optimized or standard, but build the telegram with explicit serialization into a byte array |

### Common Pitfalls

- **Expecting absolute addresses in optimized blocks**: they do not exist. Code that builds addresses with pointers or `PEEK`/`POKE` fails to compile or does not work after switching.
- **Switching modes and losing data**: toggling the property and downloading normally reinitializes the block, so actual values and retained data return to start values.
- **Sending an optimized structure as a raw telegram**: the internal layout is not guaranteed. A recompile or version change can reorder the bytes. Serialize to a defined layout instead.
- **Enabling PUT/GET broadly**: this weakens the CPU's security posture. Restrict the permission to the cases that need it, and protect the network path.
- **Assuming all instruction parameters accept both modes**: some instructions and external access functions state specific requirements for the block type. Read the instruction help.
- **Mixed-mode multi-instance problems**: if a call relationship fails to compile, check whether the caller and the called FB use different access modes.
- **Forgetting the memory reserve**: without a reserve (or with a changed variable type), a block change can reinitialize data that you expected to keep.
- **Wrong assumptions about performance**: optimized access is generally more efficient, but the difference depends on the CPU, data types, and access pattern. Measure with the Trace or cycle-time tools where it matters. [Unverified: general claim.]
- **Mismatched offsets after editing a standard DB**: inserting a variable in the middle of a standard DB shifts every later offset, silently breaking partners that use absolute addresses. Add new variables at the end and update the interface documentation.
- **Relying on default behavior across CPUs**: defaults, available features, and limits differ between S7-1200 and S7-1500 and between firmware versions.

### Best Practices

| Area | Recommendation |
| --- | --- |
| Default | Use optimized access for all new blocks, including instance DBs. |
| Interfaces | Isolate every fixed-offset interface in one small standard DB, with a documented layout and a version field. |
| External data | Prefer symbolic, secured interfaces (OPC UA) over absolute-address protocols. |
| Payloads | Build telegrams with `Serialize` into explicit byte arrays, and document the byte order. |
| Retention | Mark only the necessary variables as retentive. |
| Updates | Use memory reserve and download without reinitialization where supported, and always snapshot and back up before structural changes. |
| Documentation | Record which DBs are standard and why, and keep the partner offset list under version control. |
| Security | Disable PUT/GET unless required, and review the CPU protection and connection settings after every change. |
| Testing | Verify behavior with PLCSIM or PLCSIM Advanced before changing the access mode of a deployed block. |

**Key Points**

- Optimized access lets the compiler choose the layout and allows symbolic access only. Standard access fixes the layout in declaration order and allows absolute addressing.
- Optimized blocks usually need less memory, support per-variable retention, dynamic arrays, and can benefit from download without reinitialization (CPU and version dependent).
- Standard blocks are needed only when a partner depends on absolute offsets, such as S7 PUT/GET communication, S7-300/400 stations, or legacy drivers.
- Use optimized access by default, and isolate unavoidable fixed-offset interfaces in dedicated standard DBs.
- Changing the property or the structure of a standard block reinitializes it, so actual values return to start values.
- Never rely on the internal layout of an optimized block for external communication. Serialize to a defined byte array.
- PUT/GET access widens the attack surface and should be enabled and exposed deliberately.
- Check CPU, firmware, and TIA Portal version limits in the manual before relying on a specific feature.

**Conclusion**

Optimized block access trades fixed memory offsets for compiler-managed efficiency, flexibility, and safer online changes, and it is the right default for S7-1200 and S7-1500 programs. Standard access remains the tool for the specific cases where an external partner needs absolute addresses. A project that uses optimized blocks throughout, with a small number of clearly documented standard interface DBs, is easier to maintain, update, and secure.

**Related Topics**

- PLC tags and data blocks
- Organization blocks, functions, and function blocks
- Start values, actual values, snapshots, and download without reinitialization
- Retentive memory configuration
- S7 communication (PUT/GET, BSEND/BRCV) and CPU protection settings
- OPC UA server configuration and symbolic data access
- `Serialize`, `Deserialize`, and `MOVE_BLK_VARIANT`
- Variant, dynamic arrays, and generic block interfaces
- Open User Communication and byte-order handling
- Migrating S7-300/400 projects to S7-1500
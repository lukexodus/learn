## Arrays, Structures, and User-Defined Data Types


### Overview

Elementary data types such as `BOOL`, `INT`, `DINT`, `REAL`, and `STRING` each hold a single value. Real PLC applications, however, manage groups of related data: a bank of 20 temperature readings, the parameters of a motor drive, the recipe for a product. **Derived data types** let a programmer compose elementary types into larger, named, reusable constructs. IEC 61131-3 defines the following derived types:

| Derived type | Keyword | Purpose |
| --- | --- | --- |
| Array | `ARRAY [lo..hi] OF type` | An indexed collection of elements of the **same** type |
| Structure | `STRUCT ... END_STRUCT` | A named collection of members of **different** types |
| Enumeration | `(name1, name2, ...)` | A type limited to a named set of values |
| Subrange | `INT (lo..hi)` | An integer type restricted to a value range |
| Alias (direct derivation) | `TYPE name : basetype` | A new name for an existing type, optionally with an initial value |
| Union (vendor extension) | `UNION ... END_UNION` | Several views over the same memory |

A **user-defined data type** (UDT, called a **DUT** in CODESYS, a **PLC data type** in TIA Portal, and a **user-defined data type** in Studio 5000) is a derived type declared once in a central location and then used to declare any number of variables. Terminology, syntax, and available features vary by manufacturer, model, and firmware.

**Key Points**

- Arrays hold many values of one type, accessed by an index.
- Structures group related values of mixed types under one name, accessed by member name.
- User-defined types make a structure, array, or enumeration reusable across programs.
- Combining these constructs (arrays of structures, structures containing arrays) models real equipment cleanly.
- Good type design improves readability, reduces tag clutter, supports HMI and communication mapping, and lowers maintenance cost.

---

### Arrays

#### Definition

An **array** is a fixed-size, ordered collection of elements that all share the same data type. Each element is identified by an **index** (subscript). Array size is fixed at compile time in IEC 61131-3.

#### Declaration Syntax (IEC 61131-3 Structured Text)

```pascal
VAR
    aiRawInputs   : ARRAY[0..7] OF INT;           // 8 elements, indices 0 to 7
    arTemps       : ARRAY[1..20] OF REAL;         // 20 elements, indices 1 to 20
    abAlarms      : ARRAY[0..15] OF BOOL;         // 16 alarm flags
    asMessages    : ARRAY[1..5] OF STRING[40];    // 5 text messages
END_VAR
```

The index bounds are written `[lower..upper]`. The number of elements is:

$$N = \text{upper} - \text{lower} + 1$$

For example, `ARRAY[1..20]` has $20 - 1 + 1 = 20$ elements.

**Indexing bases differ by platform.** IEC 61131-3 allows any integer lower bound, but many programmers use 0 for consistency with protocols and other languages. Some legacy platforms fix the base at 0.

#### Initialization

```pascal
VAR
    aiLimits : ARRAY[0..3] OF INT := [100, 200, 300, 400];
    arGains  : ARRAY[1..3] OF REAL := [1.0, 0.5, 0.25];
    aiZeros  : ARRAY[0..9] OF INT := [10(0)];         // Repeat count: ten zeros
END_VAR
```

The repeat-count form `[n(value)]` is defined by IEC 61131-3, but the exact initializer syntax accepted varies among compilers.

#### Accessing Elements

```pascal
arTemps[3] := 72.5;                 // Write to element 3
rAverage   := arTemps[1] + arTemps[2];
iIndex     := 5;
arTemps[iIndex] := 68.0;            // Variable index
```

#### Memory Layout

Array elements are stored in **contiguous memory** in index order. The address of an element is:

$$\text{Address}(i) = \text{Base} + (i - \text{lower}) \times \text{ElementSize}$$

**Example:** `ARRAY[0..4] OF INT` (2 bytes per element) starting at byte offset 100:

| Index | Byte offset |
| --- | --- |
| 0 | 100 |
| 1 | 102 |
| 2 | 104 |
| 3 | 106 |
| 4 | 108 |

Total size = 5 × 2 = 10 bytes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 150" width="640" height="150" font-family="monospace" font-size="13">
<text x="320" y="22" text-anchor="middle" font-weight="bold">ARRAY[0..4] OF INT Memory Layout (svg_diagram)</text>
<rect x="40" y="45" width="100" height="40" fill="#b6d4f4" stroke="#333" />
<rect x="140" y="45" width="100" height="40" fill="#b6f4c6" stroke="#333" />
<rect x="240" y="45" width="100" height="40" fill="#b6d4f4" stroke="#333" />
<rect x="340" y="45" width="100" height="40" fill="#b6f4c6" stroke="#333" />
<rect x="440" y="45" width="100" height="40" fill="#b6d4f4" stroke="#333" />
<text x="90" y="70" text-anchor="middle">a[0]</text>
<text x="190" y="70" text-anchor="middle">a[1]</text>
<text x="290" y="70" text-anchor="middle">a[2]</text>
<text x="390" y="70" text-anchor="middle">a[3]</text>
<text x="490" y="70" text-anchor="middle">a[4]</text>
<text x="90" y="105" text-anchor="middle">+0</text>
<text x="190" y="105" text-anchor="middle">+2</text>
<text x="290" y="105" text-anchor="middle">+4</text>
<text x="390" y="105" text-anchor="middle">+6</text>
<text x="490" y="105" text-anchor="middle">+8</text>
<text x="320" y="135" text-anchor="middle">2 bytes per element, contiguous, total 10 bytes</text>
</svg>

#### Iterating with FOR Loops

Loops are the standard way to process arrays.

```pascal
VAR
    arTemps : ARRAY[1..8] OF REAL;
    rSum    : REAL;
    rAvg    : REAL;
    i       : INT;
END_VAR

rSum := 0.0;
FOR i := 1 TO 8 DO
    rSum := rSum + arTemps[i];
END_FOR;
rAvg := rSum / 8.0;
```

**Output:** If the array holds `[70.0, 71.0, 72.0, 73.0, 74.0, 75.0, 76.0, 77.0]`, then `rSum` = 588.0 and `rAvg` = 73.5.

Use `LOWER_BOUND` and `UPPER_BOUND` (available in some environments as extensions, for example CODESYS) to avoid hard-coding sizes:

```pascal
FOR i := LOWER_BOUND(arTemps, 1) TO UPPER_BOUND(arTemps, 1) DO
    // process arTemps[i]
END_FOR;
```

#### Multidimensional Arrays

Arrays can have two or more dimensions, useful for tables, matrices, and grids.

```pascal
VAR
    aiRecipe : ARRAY[1..4, 1..3] OF INT;    // 4 recipes x 3 ingredients
END_VAR

aiRecipe[2, 3] := 250;                       // Recipe 2, ingredient 3
```

The total element count is the product of the dimension sizes: $4 \times 3 = 12$.

**Storage order:** IEC 61131-3 environments generally store multidimensional arrays in **row-major** order (last index varies fastest) [Inference: verify per platform, since some legacy systems may differ]. For `aiRecipe[1..4, 1..3]`:

| Memory position | Element |
| --- | --- |
| 0 | `[1,1]` |
| 1 | `[1,2]` |
| 2 | `[1,3]` |
| 3 | `[2,1]` |
| 4 | `[2,2]` |
| ... | ... |

The number of dimensions supported is limited (commonly 3 in many environments, up to 6 or more in others).

#### Array Bounds Checking

Accessing an index outside the declared bounds is a serious hazard. Behavior varies by platform:

- Some runtimes raise a **major fault** and stop the CPU.
- Some silently read or write **adjacent memory**, corrupting unrelated variables.
- Some provide optional runtime bounds checking (often disabled by default for performance).

Always validate indices derived from external data (HMI entries, recipe selectors, protocol values) before using them.

```pascal
IF (iIndex >= 1) AND (iIndex <= 20) THEN
    rValue := arTemps[iIndex];
ELSE
    bIndexFault := TRUE;
    rValue := 0.0;
END_IF;
```

#### Common Array Patterns in PLC Programming

**1. Shift register / FIFO buffer:**

```pascal
VAR
    arBuffer : ARRAY[1..10] OF REAL;
    i        : INT;
END_VAR

// Shift older samples up, insert new sample at index 1
FOR i := 10 TO 2 BY -1 DO
    arBuffer[i] := arBuffer[i - 1];
END_FOR;
arBuffer[1] := rNewSample;
```

**2. Moving average:**

```pascal
rSum := 0.0;
FOR i := 1 TO 10 DO
    rSum := rSum + arBuffer[i];
END_FOR;
rMovingAvg := rSum / 10.0;
```

**3. Finding the maximum value:**

```pascal
rMax := arTemps[1];
FOR i := 2 TO 20 DO
    IF arTemps[i] > rMax THEN
        rMax := arTemps[i];
    END_IF;
END_FOR;
```

**4. Lookup table with linear interpolation** (mapping a nonlinear sensor):

```pascal
VAR
    arX : ARRAY[0..4] OF REAL := [0.0, 25.0, 50.0, 75.0, 100.0];   // Input breakpoints
    arY : ARRAY[0..4] OF REAL := [0.0, 10.0, 30.0, 65.0, 100.0];   // Output values
    rIn, rOut : REAL;
    i : INT;
END_VAR

FOR i := 0 TO 3 DO
    IF (rIn >= arX[i]) AND (rIn <= arX[i + 1]) THEN
        rOut := arY[i] + (rIn - arX[i]) * (arY[i + 1] - arY[i]) / (arX[i + 1] - arX[i]);
        EXIT;
    END_IF;
END_FOR;
```

The interpolation formula is:

$$y = y_i + (x - x_i)\,\frac{y_{i+1} - y_i}{x_{i+1} - x_i}$$

For `rIn = 60.0`, the segment is $[50, 75]$, so $y = 30 + (10)(35/25) = 44.0$.

**5. Bit-array from a word (unpacking status bits):**

```pascal
VAR
    wStatus  : WORD := 16#0025;
    abFlags  : ARRAY[0..15] OF BOOL;
    i        : INT;
END_VAR

FOR i := 0 TO 15 DO
    abFlags[i] := (SHR(wStatus, i) AND 16#0001) <> 0;
END_FOR;
```

With `wStatus = 16#0025` (binary `0000 0000 0010 0101`), `abFlags[0]`, `abFlags[2]`, and `abFlags[5]` become TRUE.

#### Array Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Compact declaration of many similar values | Fixed size (no dynamic resizing) |
| Loop-friendly processing | All elements must share one type |
| Indirect (indexed) addressing | Out-of-bounds indexing hazards |
| Straightforward mapping to protocol register blocks | Large arrays increase memory and scan time when processed every cycle |

---

### Structures

#### Definition

A **structure** (`STRUCT`) is a composite type whose **members** (fields) can be of different data types. Each member is accessed by name using dot notation. Structures model real-world entities: a motor, a valve, a PID loop, a recipe.

#### Declaring a Structure as a Type

```pascal
TYPE ST_Motor :
STRUCT
    bRunCmd      : BOOL;              // Run command
    bRunFbk      : BOOL;              // Run feedback (contactor aux)
    bFault       : BOOL;              // Fault active
    iSpeedSP     : INT;               // Speed setpoint (rpm)
    rCurrentAmps : REAL;              // Measured current
    dRunHours    : DINT;              // Accumulated run time (hours)
    sTagName     : STRING[20];        // Equipment tag
END_STRUCT
END_TYPE
```

#### Declaring and Using Structure Variables

```pascal
VAR
    Motor1 : ST_Motor;
    Motor2 : ST_Motor;
END_VAR

Motor1.bRunCmd  := TRUE;
Motor1.iSpeedSP := 1750;
Motor2.sTagName := 'M-102';

IF Motor1.bRunCmd AND NOT Motor1.bRunFbk THEN
    Motor1.bFault := TRUE;             // Simple feedback-mismatch fault
END_IF;
```

Each variable of type `ST_Motor` has its own independent copy of all members.

#### Initializing a Structure

```pascal
VAR
    Motor3 : ST_Motor := (iSpeedSP := 1200, sTagName := 'M-103');
END_VAR
```

Members not listed take the default value for their type (or the default declared inside the `TYPE` definition). Initializer syntax varies between environments.

#### Structure Assignment

A whole structure may be copied to another variable of the **same type** in one statement.

```pascal
Motor2 := Motor1;      // Copies every member
```

This is convenient for saving and restoring parameter sets, but it also copies feedback and status members, so copy only parameter sub-structures when that is the intent.

#### Memory Layout and Alignment

Members are stored in declaration order, and the compiler may insert **padding bytes** to align multi-byte members on 2- or 4-byte boundaries.

**Example:**

```pascal
TYPE ST_Sample :
STRUCT
    bFlag  : BOOL;     // 1 byte (or 1 bit) - see notes
    iValue : INT;      // 2 bytes
    rValue : REAL;     // 4 bytes
END_STRUCT
END_TYPE
```

A possible layout on a platform with 4-byte alignment for `REAL` and byte-sized `BOOL`:

| Offset | Size | Member | Notes |
| --- | --- | --- | --- |
| 0 | 1 | `bFlag` |  |
| 1 | 1 | (padding) | Aligns `iValue` to a 2-byte boundary |
| 2 | 2 | `iValue` |  |
| 4 | 4 | `rValue` | Already 4-byte aligned |

Total size: 8 bytes rather than the naive sum of 7 bytes. Actual padding rules vary by platform; some controllers pack `BOOL` members into bits, and some allow attributes to disable padding.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 190" width="660" height="190" font-family="monospace" font-size="12">
<text x="330" y="22" text-anchor="middle" font-weight="bold">STRUCT Memory Layout with Padding (svg_diagram)</text>
<rect x="40" y="45" width="60" height="40" fill="#f4b6b6" stroke="#333" />
<rect x="100" y="45" width="60" height="40" fill="#dddddd" stroke="#333" />
<rect x="160" y="45" width="120" height="40" fill="#b6d4f4" stroke="#333" />
<rect x="280" y="45" width="240" height="40" fill="#b6f4c6" stroke="#333" />
<text x="70" y="70" text-anchor="middle">bFlag</text>
<text x="130" y="70" text-anchor="middle">pad</text>
<text x="220" y="70" text-anchor="middle">iValue</text>
<text x="400" y="70" text-anchor="middle">rValue</text>
<text x="70" y="105" text-anchor="middle">+0</text>
<text x="130" y="105" text-anchor="middle">+1</text>
<text x="220" y="105" text-anchor="middle">+2</text>
<text x="400" y="105" text-anchor="middle">+4</text>
<text x="330" y="145" text-anchor="middle">Total: 8 bytes (illustrative; padding rules are platform-specific)</text>
</svg>

#### Nested Structures

A structure can contain other structures, building a hierarchy that mirrors the equipment.

```pascal
TYPE ST_Limits :
STRUCT
    rLow  : REAL;
    rHigh : REAL;
END_STRUCT
END_TYPE

TYPE ST_AnalogIn :
STRUCT
    iRaw      : INT;
    rValue    : REAL;
    Limits    : ST_Limits;
    bAlarmLow : BOOL;
    bAlarmHi  : BOOL;
END_STRUCT
END_TYPE
```

```pascal
VAR
    TankLevel : ST_AnalogIn;
END_VAR

TankLevel.Limits.rHigh := 90.0;
TankLevel.bAlarmHi := TankLevel.rValue >= TankLevel.Limits.rHigh;
```

**Key Points**

- Dot notation chains through nesting levels: `TankLevel.Limits.rHigh`.
- Deep nesting increases readability of the data model but can lengthen expressions; limit depth to what the equipment model needs.

#### Structures Containing Arrays

```pascal
TYPE ST_Batch :
STRUCT
    sBatchID      : STRING[20];
    arIngredients : ARRAY[1..5] OF REAL;    // Ingredient quantities
    iStepNumber   : INT;
END_STRUCT
END_TYPE
```

```pascal
Batch1.arIngredients[3] := 12.5;
```

#### Arrays of Structures

An array whose elements are structures gives a **table of records**, ideal for multiple identical devices.

```pascal
VAR
    Motors : ARRAY[1..10] OF ST_Motor;
    i      : INT;
END_VAR

// Reset all faults on all motors
FOR i := 1 TO 10 DO
    Motors[i].bFault := FALSE;
END_FOR;

// Access one member of one element
Motors[4].iSpeedSP := 1500;
```

This pattern replaces 10 separately named sets of tags with one indexed collection and enables generic code (loops, reusable function blocks) over all devices.

#### Passing Structures to Functions and Function Blocks

Structures can be passed as parameters. Passing by reference (`VAR_IN_OUT`) avoids copying large data and lets the routine modify the caller's data.

```pascal
FUNCTION_BLOCK FB_MotorControl
VAR_IN_OUT
    Motor : ST_Motor;
END_VAR

IF Motor.bRunCmd AND NOT Motor.bFault THEN
    // Motor control logic using Motor.<member>
END_IF;
END_FUNCTION_BLOCK
```

```pascal
VAR
    MotorCtrl : ARRAY[1..10] OF FB_MotorControl;
    Motors    : ARRAY[1..10] OF ST_Motor;
END_VAR

FOR i := 1 TO 10 DO
    MotorCtrl[i](Motor := Motors[i]);
END_FOR;
```

Calling syntax for arrays of function block instances varies among vendors.

---

### User-Defined Data Types (UDTs)

#### Concept

A **user-defined data type** is a named type created by the programmer and stored in a shared location (a data-type folder, library, or project tree) so that any program can declare variables of that type. Modifying the type definition updates every variable that uses it (usually requiring a re-download and, for retained data, careful handling).

Benefits:

1. **Consistency:** Every motor, valve, or analog input has an identical data layout.
2. **Reuse:** One definition supports hundreds of instances.
3. **Maintainability:** Adding a member in one place updates all instances.
4. **HMI and SCADA efficiency:** Faceplates and templates bind to one type.
5. **Communication clarity:** A well-defined structure maps predictably to block transfers.
6. **Reduced errors:** Fewer individually named tags to mistype.

#### Vendor Terminology

| Environment | Name for user-defined types | Typical creation location |
| --- | --- | --- |
| CODESYS / IEC 61131-3 systems | DUT (Data Unit Type), `TYPE ... END_TYPE` | Project tree → Add DUT |
| Beckhoff TwinCAT 3 | DUT | PLC project → DUTs folder |
| Siemens TIA Portal | PLC data type (UDT) | PLC data types folder |
| Rockwell Studio 5000 (Logix) | User-Defined Data Type | Controller Organizer → Data Types → User-Defined |
| Rockwell legacy (SLC/PLC-5) | Not available in the same form; integer/float files and fixed structure elements | Data files |
| Mitsubishi GX Works3 | Structure | Global/Local labels (Structure definition) |

The table summarizes common conventions; confirm specifics in the platform manual.

#### Naming Conventions

Consistent naming makes types recognizable. A common convention (not required by the standard):

| Prefix | Meaning | Example |
| --- | --- | --- |
| `ST_` or `UDT_` | Structure / user-defined type | `ST_Motor`, `UDT_Valve` |
| `E_` or `en` | Enumeration | `E_MachineState` |
| `FB_` | Function block | `FB_MotorControl` |
| `ARR_` (optional) | Named array type | `ARR_Temps` |

#### Enumerations

An **enumeration** defines a type whose value is one of a fixed list of names. It replaces "magic numbers" with self-documenting identifiers and lets the compiler detect invalid assignments.

```pascal
TYPE E_MachineState :
(
    Idle     := 0,
    Starting := 1,
    Running  := 2,
    Stopping := 3,
    Faulted  := 4
);
END_TYPE
```

```pascal
VAR
    eState : E_MachineState := E_MachineState.Idle;
END_VAR

CASE eState OF
    E_MachineState.Idle:
        IF bStartCmd THEN
            eState := E_MachineState.Starting;
        END_IF;
    E_MachineState.Starting:
        IF bAtSpeed THEN
            eState := E_MachineState.Running;
        END_IF;
    E_MachineState.Running:
        IF bStopCmd THEN
            eState := E_MachineState.Stopping;
        END_IF;
    E_MachineState.Stopping:
        IF bStopped THEN
            eState := E_MachineState.Idle;
        END_IF;
    E_MachineState.Faulted:
        IF bResetCmd THEN
            eState := E_MachineState.Idle;
        END_IF;
END_CASE;
```

**Output:** The `CASE` statement implements a readable state machine. Substituting a bare integer `2` for `Running` would hide intent and invite errors.

**Notes:**

- Qualified names (`E_MachineState.Running`) are standard in newer IEC 61131-3 editions; older syntax allows the bare name (`Running`).
- Enumerations are typically stored as an `INT` (16 bits), but some platforms allow selecting the base type (for example, `BYTE` or `DINT`) to control size. Verify the storage size, which matters for communication mapping.
- Some platforms (such as Logix) do not offer a native enumeration and use constants or integer values with comments instead [Inference: verify against the specific product version].

#### Subrange Types

A **subrange** restricts an integer type to specific limits, letting the compiler or runtime reject out-of-range values.

```pascal
TYPE T_Percent : INT (0..100); END_TYPE

VAR
    Speed : T_Percent := 50;
END_VAR
```

Runtime enforcement of subrange checks varies; many environments only check literal assignments at compile time.

#### Aliases (Simple Derived Types)

```pascal
TYPE T_Temperature : REAL := 20.0; END_TYPE
```

This creates a meaningful alias with a default initial value, improving readability (`T_Temperature` communicates the intent better than `REAL`).

#### Unions (Vendor Extension)

A `UNION` overlays several members on the **same memory location**. It is used for multiple interpretations of one piece of data, such as viewing a `REAL` as a `DWORD`.

```pascal
TYPE U_RealBits :
UNION
    rValue  : REAL;
    dwValue : DWORD;
END_UNION
END_TYPE
```

```pascal
VAR
    uConv : U_RealBits;
END_VAR

uConv.rValue := 20.5;
// uConv.dwValue now reads 16#41A40000
```

Union support is not part of the core IEC 61131-3 elementary set in every environment. Availability and syntax are vendor-specific.

---

### Designing a Complete User-Defined Type: Worked Example

**Requirement:** Standardize a discrete valve with open/close commands, position feedback, timing, and fault reporting, used for many valves.

**Step 1 — Define the enumeration for valve status.**

```pascal
TYPE E_ValveStatus :
(
    Unknown  := 0,
    Closed   := 1,
    Opening  := 2,
    Open     := 3,
    Closing  := 4,
    Faulted  := 5
);
END_TYPE
```

**Step 2 — Group configuration data.**

```pascal
TYPE ST_ValveConfig :
STRUCT
    tTravelTimeout : TIME := T#10S;    // Max time to reach position
    bFailOpen      : BOOL := FALSE;    // Fail-safe position preference
END_STRUCT
END_TYPE
```

**Step 3 — Define the main valve structure.**

```pascal
TYPE ST_Valve :
STRUCT
    // Commands
    bOpenCmd   : BOOL;
    bCloseCmd  : BOOL;

    // Feedback
    bLimitOpen   : BOOL;
    bLimitClosed : BOOL;

    // Status
    eStatus    : E_ValveStatus := E_ValveStatus.Unknown;
    bFault     : BOOL;
    dCycleCount: DINT;

    // Configuration
    Config     : ST_ValveConfig;

    // Identification
    sTag       : STRING[20];
END_STRUCT
END_TYPE
```

**Step 4 — Instantiate many valves.**

```pascal
VAR
    Valves : ARRAY[1..12] OF ST_Valve;
END_VAR
```

**Step 5 — Write generic logic over the collection.**

```pascal
VAR
    i : INT;
END_VAR

FOR i := 1 TO 12 DO
    IF Valves[i].bLimitOpen AND NOT Valves[i].bLimitClosed THEN
        Valves[i].eStatus := E_ValveStatus.Open;
    ELSIF Valves[i].bLimitClosed AND NOT Valves[i].bLimitOpen THEN
        Valves[i].eStatus := E_ValveStatus.Closed;
    ELSIF Valves[i].bLimitOpen AND Valves[i].bLimitClosed THEN
        Valves[i].eStatus := E_ValveStatus.Faulted;      // Both limits active: sensor fault
        Valves[i].bFault := TRUE;
    END_IF;
END_FOR;
```

**Output:** Twelve valves share one data model and one block of logic. Adding a member (for example, a torque alarm bit) to `ST_Valve` extends all twelve instances at once.

---

### Communication and Data Mapping

Structures and arrays are frequently exchanged with HMIs, SCADA systems, other PLCs, and fieldbuses. Predictable layout is essential.

**Recommended practices:**

1. **Group members by type and size** when the structure will be block-transferred, placing larger types first to minimize padding.
2. **Add explicit spare/reserved members** to keep future expansion within the same structure size.
3. **Keep `BOOL` members together** (or use `WORD` bit-strings) so that packing behavior is predictable.
4. **Document the byte offset** of each member in an interface specification.
5. **Confirm endianness and word order** with a known test value when exchanging 32-bit and 64-bit members with third-party devices.

**Example:** a Modbus-style holding-register block for a motor:

| Register | Member | Type | Notes |
| --- | --- | --- | --- |
| 40001 | Status word | `WORD` | Packed bits |
| 40002 | Speed setpoint | `INT` | rpm |
| 40003–40004 | Current | `REAL` | Two registers; word order device-specific |
| 40005–40006 | Run hours | `DINT` | Two registers |

Compare with the structure declaration to ensure that the mapping remains aligned when the type is modified.

---

### Memory and Performance Considerations

| Consideration | Guidance |
| --- | --- |
| Total memory | Multiply the size of one structure by the array count; large arrays of large structures consume significant data memory |
| Scan time | Loops over large arrays each scan add to execution time; spread work across scans or run in a slower task when possible |
| Copy cost | Whole-structure or whole-array assignment copies every byte; avoid needless copies of large data |
| Retentive memory | Retaining large structures consumes limited battery-backed or non-volatile memory; retain only what is needed |
| Online edits | Changing a type definition may require a full download or reinitialize existing variables, depending on the platform |

[Inference: exact costs depend on the CPU, memory architecture, and compiler; they are not benchmarked here.]

---

### Best Practices

1. **Define one type per kind of equipment** (motor, valve, PID loop, analog input) and reuse it.
2. **Use meaningful, consistent names** with type prefixes and units in comments (`rTempDegC`).
3. **Group commands, feedback, status, and configuration** in clearly labeled sections of the structure.
4. **Prefer arrays of structures** over parallel arrays (one array per attribute), which are easy to desynchronize.
5. **Validate every index** derived from outside data before array access.
6. **Use enumerations for states and modes** instead of raw integers.
7. **Avoid deep nesting** beyond what the equipment model requires.
8. **Version your types.** Record changes, especially when they alter size or member order used in communication.
9. **Reserve spare members** for future additions where communication layouts must stay stable.
10. **Pass large structures by reference** (`VAR_IN_OUT`) to avoid copies.
11. **Limit retentive data** to values that truly need to survive power cycles.
12. **Test with boundary indices** (first, last, just outside) during commissioning.

---

### Common Mistakes

| Mistake | Consequence | Fix |
| --- | --- | --- |
| Index outside array bounds | Fault or memory corruption | Range-check indices |
| Off-by-one error in loop limits | Missed or overflowing element | Use `LOWER_BOUND`/`UPPER_BOUND` or named constants |
| Parallel arrays out of sync | Inconsistent data | Use an array of structures |
| Reordering structure members after deployment | HMI/protocol mapping breaks | Append new members; never reorder shipped types |
| Assuming no padding in structures | Wrong offsets in communication | Inspect actual layout; arrange members deliberately |
| Copying an entire structure over live data | Overwrites status/feedback unintentionally | Copy only the parameter sub-structure |
| Hard-coded array sizes repeated throughout code | Errors when resizing | Use constants (`cMaxMotors : INT := 10;`) |
| Using magic numbers for states | Unreadable, error-prone logic | Use enumerations |
| Oversized retentive structures | Exhausts retentive memory | Retain selectively |

**Using constants for sizes:**

```pascal
VAR CONSTANT
    cMaxMotors : INT := 10;
END_VAR

VAR
    Motors : ARRAY[1..cMaxMotors] OF ST_Motor;
END_VAR

FOR i := 1 TO cMaxMotors DO
    // ...
END_FOR;
```

---

### Design Workflow

```mermaid
flowchart TD
    A[Identify repeated equipment or data groups] --> B[List members: commands, feedback, status, config]
    B --> C{All members same type?}
    C -- Yes --> D[Use ARRAY]
    C -- No --> E[Use STRUCT]
    E --> F[Add ENUM for states and modes]
    F --> G[Define as named user-defined type]
    D --> G
    G --> H[Instantiate variables or ARRAY OF the type]
    H --> I[Write generic logic with loops and function blocks]
    I --> J[Map to HMI and communications]
    J --> K[Document layout and version]
```

---

### Comparison Summary

| Feature | Array | Structure | Enumeration | UDT (named structure) |
| --- | --- | --- | --- | --- |
| Element types | One type | Mixed | Named constants | Mixed |
| Access | Index `a[i]` | Member `s.m` | Name | Member `s.m` |
| Size | Fixed at compile time | Sum of members plus padding | Base integer size | Sum of members plus padding |
| Best for | Repeated similar values, buffers, tables | One entity with varied attributes | States, modes, categories | Reusable entity models |
| Loop-friendly | Yes | Only as array of structures | Not applicable | Yes, as array of UDT |
| Typical example | `ARRAY[1..8] OF REAL` | `ST_Motor` | `E_MachineState` | `ST_Valve` |

---

**Conclusion**

Arrays, structures, and user-defined data types turn isolated elementary variables into organized, reusable models of real equipment. Arrays provide indexed collections of homogeneous data; structures bundle heterogeneous members under one name; enumerations replace magic numbers with readable identifiers; and user-defined types make these constructs consistent across an entire project. Careful attention to bounds checking, memory layout and padding, type versioning, and communication mapping prevents the most common defects. Exact syntax, alignment, size limits, and feature availability differ among manufacturers, models, and firmware versions, so consult the documentation for the target platform.

**Related Topics**

- Elementary data types: `BOOL`, `INT`, `DINT`, `REAL`, `STRING`
- Bit-string types: `BYTE`, `WORD`, `DWORD`, `LWORD`
- Function blocks and instances (data + behavior encapsulation)
- IEC 61131-3 object-oriented extensions (methods, interfaces, inheritance)
- Pointers and references in Structured Text
- `FOR`, `WHILE`, and `CASE` statements for array processing
- Variable scope: `VAR`, `VAR_GLOBAL`, `VAR_IN_OUT`, `VAR_CONSTANT`
- Retentive vs. non-retentive memory
- Data exchange with HMI/SCADA (tag structures, faceplates)
- Endianness, alignment, and Modbus register mapping
- Recipe management and data logging with arrays of structures
- Library design and reusable code standardization
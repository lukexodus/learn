## Arrays and Structures


Arrays and structures are the two **composite (derived) data types** that IEC 61131-3 Structured Text (ST) uses to group data:

- An **array** (`ARRAY`) is an ordered collection of elements that all share **one data type** and are selected by one or more integer **indexes**.
- A **structure** (`STRUCT`) is a collection of **named members** that can have **different data types** and are selected by name with dot notation (`variable.member`).

The two can be combined. An array of structures models a table of records (motors, alarms, recipes), and a structure can contain arrays and other structures. Together they replace large sets of loose variables with organized data that can be processed in loops, passed to function blocks, and exchanged with HMI, SCADA, and other controllers.

### Purpose and Role

Typical PLC uses include:

- Analog sample buffers, moving-average windows, and trend data (arrays).
- Lookup tables, linearization curves, and zone setpoints (arrays, including multi-dimensional).
- Equipment data records such as motor, valve, and drive parameters and status (structures).
- Recipe management (structures containing arrays, collected in an array).
- Alarm tables and event logs (arrays of structures, often used as ring buffers).
- Communication frames and register maps (structures and arrays of `BYTE` or `WORD`).
- Passing groups of related values between function blocks through a single parameter.

```mermaid
flowchart TD
    A["Need to store related data"] --> B{"Same type, accessed by index or in a loop?"}
    B -- "Yes" --> C{"Each element needs several fields of different types?"}
    B -- "No" --> D{"Different-typed fields describing ONE entity?"}
    C -- "Yes" --> E["ARRAY OF STRUCT"]
    C -- "No" --> F["ARRAY"]
    D -- "Yes" --> G["STRUCT"]
    D -- "No" --> H["Separate variables"]
```

**Key Points**

- Array indexes are integers, and every array has fixed bounds determined at compile time.
- A structure groups members of mixed types under one name and is accessed with `.`.
- Whole-variable assignment (`arrB := arrA;`, `stB := stA;`) copies all contents, but both sides must have exactly the same type.
- IEC 61131-3 does not define whole-array or whole-structure comparison with `=`. Compare element by element or member by member.
- Out-of-range array access is a defect with platform-dependent consequences (see Common Pitfalls).
- Syntax details, size limits, dimension limits, and memory layout vary by vendor and version. Verify them against your platform's documentation.

### Arrays

#### Declaration Syntax

```iecst
<name> : ARRAY[<lo1>..<hi1> {, <lo2>..<hi2>}] OF <element_type> [:= <initial_values>];
```

| Element | Description |
| --- | --- |
| Bounds `lo..hi` | Inclusive integer lower and upper index. Both must be constant expressions (literals or declared constants). |
| Multiple dimensions | Comma-separated ranges, for example `ARRAY[1..3, 1..4]`. The maximum number of dimensions is platform-dependent (commonly 3 or more). |
| Element type | Any elementary type, enumeration, structure, string, function block type, or another array type (platform-dependent) |
| Initial values | Optional list in square brackets. Without it, elements take the type's default (zero, `FALSE`, empty string). |

**Example**

```iecst
VAR CONSTANT
    C_N : INT := 8;
END_VAR

VAR
    arrTemp   : ARRAY[1..C_N] OF REAL;               (* 1-based, size from constant *)
    arrFlags  : ARRAY[0..15] OF BOOL;                (* 0-based, 16 elements *)
    arrOffset : ARRAY[-5..5] OF INT;                 (* negative lower bound, 11 elements *)
    arrNames  : ARRAY[1..4] OF STRING[20];           (* array of strings *)
    matGrid   : ARRAY[1..3, 1..4] OF INT;            (* 2-D: 3 rows, 4 columns *)
END_VAR
```

Negative or non-zero lower bounds are legal in the IEC standard and in CODESYS-based and Siemens environments. Rockwell Logix arrays are always zero-based. Define array sizes with named constants so that the declaration and every loop that uses it stay consistent.

#### Initialization

```iecst
VAR
    arrA : ARRAY[1..5]   OF INT := [10, 20, 30, 40, 50];   (* explicit list *)
    arrB : ARRAY[1..100] OF INT := [100(0)];                (* repetition: 100 zeros *)
    arrC : ARRAY[1..6]   OF INT := [3(1), 3(2)];            (* 1,1,1,2,2,2 *)
END_VAR
```

| Form | Meaning |
| --- | --- |
| `[a, b, c]` | Assigns elements in index order |
| `[n(v)]` | Repeats value `v` `n` times |
| `[n(v), m(w)]` | Mixes repeated groups |

For multi-dimensional arrays, the fill order and the accepted syntax (flat list or nested brackets such as `[[1,2,3],[4,5,6]]`) differ between platforms. The common convention is that the last index varies fastest. Initialize by assignment in code when portability matters.

#### Element Access and Dynamic Indexing

An element is selected with square brackets. The index can be a literal, a constant, a variable, or an expression of integer type.

```iecst
rValue := arrTemp[3];            (* constant index *)
arrTemp[i] := 21.5;              (* variable index *)
arrTemp[i + 1] := arrTemp[i];    (* computed index *)
matGrid[2, 3] := 42;             (* 2-D access: row 2, column 3 *)
```

When an index comes from outside the program (an HMI field, a recipe selector, a communication register), validate it before using it:

```iecst
xIdxValid := (iSel >= 1) AND (iSel <= C_N);   (* simple comparisons, no array access *)

IF xIdxValid THEN
    rValue := arrTemp[iSel];                  (* access only inside the guarded branch *)
ELSE
    xIndexError := TRUE;
END_IF;
```

The validity check is computed first and the array access sits inside the `IF`. This avoids relying on short-circuit evaluation of `AND`, which varies between compilers.

#### Size and Memory Layout

The storage required for an array is the number of elements multiplied by the element size:

$$S_{array} = s_{elem} \cdot \prod_{k=1}^{d} \left(hi_k - lo_k + 1\right)$$

where $d$ is the number of dimensions and $s_{elem}$ is the size of one element in bytes.

| Declaration | Elements | Element size | Total |
| --- | --- | --- | --- |
| `ARRAY[1..8] OF REAL` | 8 | 4 bytes | 32 bytes |
| `ARRAY[0..9, 0..4] OF INT` | 50 | 2 bytes | 100 bytes |
| `ARRAY[1..100] OF DINT` | 100 | 4 bytes | 400 bytes |

For a two-dimensional array stored in row-major order, the byte offset of element `[i, j]` from the start of the array is:

$$offset = \left((i - lo_1) \cdot n_2 + (j - lo_2)\right) \cdot s_{elem}, \qquad n_2 = hi_2 - lo_2 + 1$$

[Inference] Most IEC-based platforms store multi-dimensional arrays with the last index varying fastest, but this is an implementation choice. Do not depend on it unless you handle raw memory (pointers, `MEMCPY`, communications) and have confirmed it on your platform.

`BOOL` storage is platform-dependent. Some runtimes use one byte per `BOOL` element, and others pack bits. Do not assume a packed layout when mapping arrays to communication buffers.

#### Array Assignment and Copying

```iecst
VAR
    arrSrc : ARRAY[1..8] OF REAL;
    arrDst : ARRAY[1..8] OF REAL;
END_VAR

arrDst := arrSrc;      (* copies all 8 elements; types must match exactly *)
```

Both arrays must have identical element type and identical bounds. An `ARRAY[1..8]` and an `ARRAY[0..7]` are different types even though they hold the same number of elements. Large copies take measurable scan time. Platforms provide block-copy facilities (for example `MEMCPY` in CODESYS, `COP` in Rockwell Logix, and block-move instructions in Siemens) for efficient bulk transfers.

#### Querying Bounds

Code that must work with arrays of different sizes can query the bounds instead of hard-coding them:

```iecst
FOR i := LOWER_BOUND(arrTemp, 1) TO UPPER_BOUND(arrTemp, 1) DO
    rSum := rSum + arrTemp[i];
END_FOR;
```

`LOWER_BOUND` and `UPPER_BOUND` take the array and the dimension number. Their availability and parameter names depend on the platform (CODESYS and Siemens provide them). Some platforms also support **variable-length arrays** in interfaces (for example `ARRAY[*] OF REAL` as a `VAR_IN_OUT` parameter), which let one function block process arrays of any size. Support and syntax vary by vendor.

#### Example: Two-Dimensional Array

**Example**

```iecst
PROGRAM PRG_Production
VAR CONSTANT
    C_LINES  : INT := 3;
    C_SHIFTS : INT := 3;
END_VAR
VAR
    (* Rows = production lines, columns = shifts; flat initializer, last index fastest *)
    matProd   : ARRAY[1..C_LINES, 1..C_SHIFTS] OF DINT :=
                    [120, 135, 110,
                      98, 102,  99,
                     140, 150, 145];
    arrLineTotal  : ARRAY[1..C_LINES]  OF DINT;
    arrShiftTotal : ARRAY[1..C_SHIFTS] OF DINT;
    diGrand       : DINT;
    r, c          : INT;
END_VAR

diGrand := 0;
FOR c := 1 TO C_SHIFTS DO
    arrShiftTotal[c] := 0;
END_FOR;

FOR r := 1 TO C_LINES DO
    arrLineTotal[r] := 0;
    FOR c := 1 TO C_SHIFTS DO
        arrLineTotal[r]  := arrLineTotal[r]  + matProd[r, c];
        arrShiftTotal[c] := arrShiftTotal[c] + matProd[r, c];
        diGrand          := diGrand + matProd[r, c];
    END_FOR;
END_FOR;
```

**Output**

|  | Shift 1 | Shift 2 | Shift 3 | Line total |
| --- | --- | --- | --- | --- |
| Line 1 | 120 | 135 | 110 | 365 |
| Line 2 | 98 | 102 | 99 | 299 |
| Line 3 | 140 | 150 | 145 | 435 |
| **Shift total** | 358 | 387 | 354 | **1099** |

### Structures

#### Declaration Syntax

A structure is defined as a named **data type** and then used to declare variables.

```iecst
TYPE <TypeName> :
STRUCT
    <member1> : <type> [:= <default>];
    <member2> : <type> [:= <default>];
    ...
END_STRUCT
END_TYPE
```

The same concept appears under different names in each vendor's tools:

| Platform | Name for a user-defined structure |
| --- | --- |
| IEC 61131-3 | Structured data type (`STRUCT`) |
| CODESYS / TwinCAT | DUT (Data Unit Type) |
| Siemens TIA Portal | PLC data type (UDT) |
| Rockwell Studio 5000 | User-Defined Data Type (UDT) |

**Example**

```iecst
TYPE ST_Motor :
STRUCT
    sName      : STRING[20];
    xEnable    : BOOL;
    xRunning   : BOOL;
    xFault     : BOOL;
    rSpeedSP   : REAL := 0.0;       (* speed setpoint, % *)
    rSpeedPV   : REAL;              (* measured speed, % *)
    iStartCnt  : DINT;              (* number of starts *)
    tRunTime   : TIME;
END_STRUCT
END_TYPE
```

#### Declaring and Using Structure Variables

```iecst
VAR
    stPump1 : ST_Motor;
    stPump2 : ST_Motor := (sName := 'Pump 2', xEnable := TRUE, rSpeedSP := 60.0);
END_VAR

stPump1.sName    := 'Pump 1';
stPump1.rSpeedSP := 45.0;
IF stPump1.xEnable AND NOT stPump1.xFault THEN
    stPump1.xRunning := TRUE;
END_IF;

stPump2 := stPump1;        (* copies every member; types must match *)
```

| Operation | Syntax | Notes |
| --- | --- | --- |
| Member read or write | `stPump1.rSpeedSP` | Dot notation |
| Initializer | `(member := value, ...)` | Unlisted members take their declared defaults or the type default |
| Whole assignment | `stB := stA;` | Both sides must be the same structure type |
| Whole comparison | Not defined by the standard | Compare member by member |
| Pass to a POU | `VAR_INPUT` (copy) or `VAR_IN_OUT` (reference) | Prefer `VAR_IN_OUT` for large structures |

#### Nested Structures and Arrays within Structures

Structures can contain other structures and arrays, which allows hierarchical data models.

**Example**

```iecst
TYPE ST_Limits :
STRUCT
    rMin : REAL;
    rMax : REAL;
END_STRUCT
END_TYPE

TYPE ST_Recipe :
STRUCT
    sName    : STRING[20];
    arrQty   : ARRAY[1..4] OF REAL;     (* ingredient quantities, kg *)
    stTemp   : ST_Limits;               (* nested structure *)
    tMixTime : TIME;
END_STRUCT
END_TYPE
```

```iecst
PROGRAM PRG_Recipe
VAR CONSTANT
    C_RECIPES : INT := 2;
END_VAR
VAR
    arrRecipe : ARRAY[1..C_RECIPES] OF ST_Recipe := [
        (sName := 'Light', arrQty := [10.0, 5.0, 0.0, 2.5],
         stTemp := (rMin := 20.0, rMax := 25.0), tMixTime := T#30S),
        (sName := 'Dark',  arrQty := [12.0, 4.0, 3.0, 1.0],
         stTemp := (rMin := 60.0, rMax := 70.0), tMixTime := T#45S)
    ];
    stActive  : ST_Recipe;
    iSel      : INT := 2;           (* selected by HMI *)
    xSelValid : BOOL;
    xSelError : BOOL;
END_VAR

xSelValid := (iSel >= 1) AND (iSel <= C_RECIPES);

IF xSelValid THEN
    stActive  := arrRecipe[iSel];   (* copy the whole record, including nested data *)
    xSelError := FALSE;
ELSE
    xSelError := TRUE;              (* keep the previously loaded recipe *)
END_IF;
```

**Output**

With `iSel = 2`:

| Expression | Value |
| --- | --- |
| `stActive.sName` | `'Dark'` |
| `stActive.arrQty[2]` | 4.0 |
| `stActive.stTemp.rMax` | 70.0 |
| `stActive.tMixTime` | `T#45S` |
| `xSelError` | `FALSE` |

With `iSel = 5`, `xSelError` becomes `TRUE` and `stActive` keeps its previous contents. Chained access reads left to right: `stActive.stTemp.rMax` selects the member `stTemp`, then its member `rMax`. Copying a working record (`stActive`) from a stored table is a common pattern, because the running process then holds a stable snapshot even if the stored recipe is edited.

#### Member Order, Alignment, and Padding

Many platforms align each member to a natural boundary (for example, a 4-byte `REAL` or `DINT` starts at an offset divisible by 4) and insert **padding** bytes. As a result, a structure can be larger than the sum of its members.

Assuming natural 4-byte alignment (illustrative, platform-dependent):

| Member order | Layout | Size |
| --- | --- | --- |
| `BOOL, REAL, BOOL, DINT` | `BOOL`(1) + pad(3) + `REAL`(4) + `BOOL`(1) + pad(3) + `DINT`(4) | 16 bytes |
| `REAL, DINT, BOOL, BOOL` | `REAL`(4) + `DINT`(4) + `BOOL`(1) + `BOOL`(1) + pad(2) | 12 bytes |

Ordering members from largest to smallest usually reduces padding. Alignment and packing rules vary widely. CODESYS offers pack-mode attributes, Siemens optimized blocks have no fixed, accessible layout, and Rockwell packs `BOOL` members into hidden host words. Whenever a structure is mapped to an external memory layout, such as a communication frame, a register map, or a file format, confirm the layout on the target platform and document it.

### Arrays of Structures

An array of structures is a table. Each row is one record, and the loop index selects the row.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 350" width="700" height="350" font-family="Arial, sans-serif" font-size="12">
<rect x="0" y="0" width="700" height="350" fill="#ffffff" />
<text x="350" y="22" text-anchor="middle" font-weight="bold" font-size="14" fill="#111111">ARRAY OF STRUCT Memory Layout (svg_diagram)</text>
<text x="40" y="48" fill="#111111">arrMotor : ARRAY[1..C_N] OF ST_Motor (elements stored contiguously)</text>
<rect x="40" y="60" width="150" height="40" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="115" y="85" text-anchor="middle" fill="#111111">arrMotor[1]</text>
<rect x="190" y="60" width="150" height="40" fill="#f3f4f6" stroke="#555555" />
<text x="265" y="85" text-anchor="middle" fill="#111111">arrMotor[2]</text>
<rect x="340" y="60" width="150" height="40" fill="#f3f4f6" stroke="#555555" />
<text x="415" y="85" text-anchor="middle" fill="#111111">arrMotor[3]</text>
<rect x="490" y="60" width="150" height="40" fill="#f3f4f6" stroke="#555555" />
<text x="565" y="85" text-anchor="middle" fill="#111111">arrMotor[C_N]</text>
<line x1="115" y1="100" x2="115" y2="125" stroke="#333333" stroke-dasharray="4,3" />
<rect x="40" y="125" width="300" height="182" fill="#fefce8" stroke="#b45309" />
<text x="190" y="142" text-anchor="middle" font-weight="bold" fill="#111111">ST_Motor (one element)</text>
<rect x="50" y="150" width="280" height="22" fill="#fde68a" stroke="#b45309" />
<text x="60" y="165" fill="#111111">sName</text>
<text x="230" y="165" fill="#111111">STRING[20]</text>
<rect x="50" y="172" width="280" height="22" fill="#fef3c7" stroke="#b45309" />
<text x="60" y="187" fill="#111111">xEnable</text>
<text x="230" y="187" fill="#111111">BOOL</text>
<rect x="50" y="194" width="280" height="22" fill="#fde68a" stroke="#b45309" />
<text x="60" y="209" fill="#111111">xRunning</text>
<text x="230" y="209" fill="#111111">BOOL</text>
<rect x="50" y="216" width="280" height="22" fill="#fef3c7" stroke="#b45309" />
<text x="60" y="231" fill="#111111">xFault</text>
<text x="230" y="231" fill="#111111">BOOL</text>
<rect x="50" y="238" width="280" height="22" fill="#fde68a" stroke="#b45309" />
<text x="60" y="253" fill="#111111">rSpeedSP</text>
<text x="230" y="253" fill="#111111">REAL</text>
<rect x="50" y="260" width="280" height="22" fill="#fef3c7" stroke="#b45309" />
<text x="60" y="275" fill="#111111">rSpeedPV</text>
<text x="230" y="275" fill="#111111">REAL</text>
<rect x="50" y="282" width="280" height="22" fill="#fde68a" stroke="#b45309" />
<text x="60" y="297" fill="#111111">iStartCnt</text>
<text x="230" y="297" fill="#111111">DINT</text>
<text x="380" y="170" fill="#111111">Offset of element k:</text>
<text x="380" y="190" fill="#111111">(k - lo) x sizeof(ST_Motor)</text>
<text x="380" y="222" fill="#111111">Member access: arrMotor[2].xFault</text>
<text x="380" y="244" fill="#111111">Whole-element copy: stX := arrMotor[3]</text>
<text x="380" y="266" fill="#111111">Loop access: arrMotor[i].rSpeedPV</text>
<text x="350" y="335" text-anchor="middle" fill="#111111">Padding between members can add bytes; layout varies by platform</text>
</svg>

#### Example: Equipment Summary

**Example**

```iecst
PROGRAM PRG_MotorSummary
VAR CONSTANT
    C_MOTORS : INT := 4;
END_VAR
VAR
    arrMotor : ARRAY[1..C_MOTORS] OF ST_Motor := [
        (sName := 'Pump 1', xRunning := TRUE,  xFault := FALSE, iStartCnt := 120),
        (sName := 'Pump 2', xRunning := FALSE, xFault := TRUE,  iStartCnt :=  85),
        (sName := 'Fan 1',  xRunning := TRUE,  xFault := FALSE, iStartCnt := 300),
        (sName := 'Fan 2',  xRunning := FALSE, xFault := FALSE, iStartCnt :=  42)
    ];
    i             : INT;
    iRunning      : INT;
    iFaulted      : INT;
    iFirstFault   : INT;
    diTotalStarts : DINT;
END_VAR

iRunning      := 0;
iFaulted      := 0;
iFirstFault   := 0;                 (* 0 means "no fault found" *)
diTotalStarts := 0;

FOR i := 1 TO C_MOTORS DO
    IF arrMotor[i].xRunning THEN
        iRunning := iRunning + 1;
    END_IF;
    IF arrMotor[i].xFault THEN
        iFaulted := iFaulted + 1;
        IF iFirstFault = 0 THEN
            iFirstFault := i;
        END_IF;
    END_IF;
    diTotalStarts := diTotalStarts + arrMotor[i].iStartCnt;
END_FOR;
```

**Output**

| Variable | Value |
| --- | --- |
| `iRunning` | 2 |
| `iFaulted` | 1 |
| `iFirstFault` | 2 |
| `diTotalStarts` | 547 |

#### Example: Processing a Table with Function Block Instances

An array of structures pairs naturally with an array of function block instances. Each instance receives its record through a `VAR_IN_OUT` parameter, which passes a reference so the block reads and writes the caller's data without copying it.

**Example**

```iecst
FUNCTION_BLOCK FB_MotorLogic
VAR_IN_OUT
    stMotor : ST_Motor;                 (* referenced, not copied *)
END_VAR
VAR
    trigRun : R_TRIG;                   (* rising-edge detector *)
END_VAR

stMotor.xRunning := stMotor.xEnable AND NOT stMotor.xFault;

trigRun(CLK := stMotor.xRunning);       (* one-scan pulse on each start *)
IF trigRun.Q THEN
    stMotor.iStartCnt := stMotor.iStartCnt + 1;
END_IF;
END_FUNCTION_BLOCK
```

```iecst
VAR
    arrMotor : ARRAY[1..C_MOTORS] OF ST_Motor;
    arrLogic : ARRAY[1..C_MOTORS] OF FB_MotorLogic;
    i        : INT;
END_VAR

FOR i := 1 TO C_MOTORS DO
    arrLogic[i](stMotor := arrMotor[i]);    (* every instance called once per scan *)
END_FOR;
```

**Output**

When `arrMotor[3].xEnable` goes `TRUE` and `xFault` is `FALSE`, `arrMotor[3].xRunning` becomes `TRUE` and `arrMotor[3].iStartCnt` increases by exactly 1. The other motors are unaffected, because each record has its own data and each instance has its own edge detector.

Adding a fifth motor requires only a larger `C_MOTORS` constant. The logic is not duplicated.

#### Example: Alarm Table with First-Free-Slot Search

**Example**

```iecst
TYPE ST_Alarm :
STRUCT
    diCode       : DINT;
    xActive      : BOOL;
    xAcked       : BOOL;
    udiRaiseTick : UDINT;       (* system tick when raised *)
END_STRUCT
END_TYPE
```

```iecst
VAR CONSTANT
    C_ALARMS : INT := 16;
END_VAR
VAR
    arrAlarm    : ARRAY[1..C_ALARMS] OF ST_Alarm;
    xRaiseReq   : BOOL;         (* must be a one-scan pulse from the caller *)
    diRaiseCode : DINT;
    udiTick     : UDINT;
    iSlot       : INT;
    xTableFull  : BOOL;
    i           : INT;
END_VAR

IF xRaiseReq THEN
    iSlot := 0;
    FOR i := 1 TO C_ALARMS DO
        IF NOT arrAlarm[i].xActive THEN
            iSlot := i;
            EXIT;                               (* stop at the first free slot *)
        END_IF;
    END_FOR;

    IF iSlot > 0 THEN
        arrAlarm[iSlot].diCode       := diRaiseCode;
        arrAlarm[iSlot].xActive      := TRUE;
        arrAlarm[iSlot].xAcked       := FALSE;
        arrAlarm[iSlot].udiRaiseTick := udiTick;
    ELSE
        xTableFull := TRUE;                     (* report overflow; do not write out of range *)
    END_IF;
END_IF;
```

If an alarm code can be raised repeatedly while it is still active, add a duplicate check before inserting. Otherwise the same condition occupies one slot per request.

#### Example: Ring Buffer Event Log

A **ring buffer** (circular buffer) is a fixed-size array in which a write index wraps around to the start, so the newest entries overwrite the oldest. It keeps memory use constant and bounded.

**Example**

```iecst
TYPE ST_Event :
STRUCT
    diCode  : DINT;
    rValue  : REAL;
    udiTick : UDINT;
END_STRUCT
END_TYPE
```

```iecst
VAR CONSTANT
    C_LOG : INT := 4;                   (* small size for illustration *)
END_VAR
VAR
    arrLog   : ARRAY[1..C_LOG] OF ST_Event;
    iHead    : INT := 1;                (* next slot to write *)
    iCount   : INT := 0;                (* valid entries, up to C_LOG *)
    stNew    : ST_Event;
    xLogReq  : BOOL;                    (* one-scan pulse *)
    iNewest  : INT;
END_VAR

IF xLogReq THEN
    arrLog[iHead] := stNew;                     (* write one whole record *)
    iHead := (iHead MOD C_LOG) + 1;             (* wrap: C_LOG -> 1 *)
    IF iCount < C_LOG THEN
        iCount := iCount + 1;
    END_IF;
END_IF;

(* Index of the most recently written entry (valid when iCount > 0) *)
iNewest := ((iHead - 2 + C_LOG) MOD C_LOG) + 1;
```

**Output**

Six events with codes 101 to 106 are written in sequence:

| Write | Code | Slot written | `iHead` afterwards | `iCount` |
| --- | --- | --- | --- | --- |
| 1 | 101 | 1 | 2 | 1 |
| 2 | 102 | 2 | 3 | 2 |
| 3 | 103 | 3 | 4 | 3 |
| 4 | 104 | 4 | 1 | 4 |
| 5 | 105 | 1 (overwrites 101) | 2 | 4 |
| 6 | 106 | 2 (overwrites 102) | 3 | 4 |

Final contents: slot 1 = 105, slot 2 = 106, slot 3 = 103, slot 4 = 104. The newest-entry formula gives `iNewest = ((3 - 2 + 4) MOD 4) + 1 = 2`, which is the slot holding 106.

### Arrays of Structures versus Parallel Arrays

A common beginner design stores each attribute of an entity in its own array (**parallel arrays**):

```iecst
(* Parallel arrays: related data is split across four arrays *)
arrName     : ARRAY[1..C_MOTORS] OF STRING[20];
arrRunning  : ARRAY[1..C_MOTORS] OF BOOL;
arrFault    : ARRAY[1..C_MOTORS] OF BOOL;
arrStartCnt : ARRAY[1..C_MOTORS] OF DINT;
```

| Criterion | Array of structures | Parallel arrays |
| --- | --- | --- |
| Related data kept together | Yes, one record per entity | No, correlated only by index |
| Passing one entity to a POU | One parameter | One parameter per attribute |
| Adding an attribute | Edit the type in one place | Declare and maintain another array |
| Copying or swapping entities | One assignment | One assignment per array |
| Risk of index misalignment | Low | Higher |
| Handling a single attribute for all entities | Strided access across records | Contiguous, which can suit bulk operations |

Prefer an array of structures unless a specific need (such as a bulk transfer of a single attribute) justifies parallel arrays.

### Passing Arrays and Structures to POUs

| Mechanism | Behavior | When to use |
| --- | --- | --- |
| `VAR_INPUT` | Value is copied into the callee | Small structures, read-only data |
| `VAR_IN_OUT` | Reference to the caller's variable. The callee can read and modify it. | Large arrays and structures, data the callee must update |
| `VAR_OUTPUT` | Value is copied out to the caller | Returning a record from a function block |
| Function return value | A function returns one value, which can be a structure on many platforms | Small records. Support varies. |

**Key Points**

- The argument for a `VAR_IN_OUT` parameter must be a variable of exactly the declared type. Literals and expressions are not accepted, and array bounds must match unless the platform supports variable-length arrays.
- Passing a large structure or array by value copies it on every call, which costs scan time.
- Copy-in/copy-out versus true-reference behavior for `VAR_IN_OUT` can differ between platforms. [Inference] Avoid designs that depend on two `VAR_IN_OUT` parameters aliasing the same variable.

### Platform Notes

| Platform / Environment | Notes (verify against your version's documentation) |
| --- | --- |
| CODESYS and CODESYS-based runtimes | Arbitrary lower and upper bounds, multi-dimensional arrays (commonly up to 3 dimensions), DUTs with `STRUCT`, `UNION` support, `LOWER_BOUND`/`UPPER_BOUND`, `SIZEOF`, pack-mode attributes, and optional implicit bounds checking through a user-implemented check function. |
| Beckhoff TwinCAT 3 | CODESYS-compatible syntax. Supports arrays of function block instances and structures with attributes controlling packing. Runtime bounds checking is available through an optional check function. |
| Siemens TIA Portal (SCL) | `ARRAY[lo..hi]` with multiple dimensions and PLC data types (UDTs). Variable-length `ARRAY[*]` is allowed in block interfaces. Local variables are prefixed with `#`. Optimized-access blocks do not expose a fixed memory layout, and an out-of-range index raises a programming error handled by the CPU. |
| Rockwell Studio 5000 (Logix) | Arrays are zero-based and limited to three dimensions. Structures are UDTs, and members are accessed with the same dot notation. `BOOL` members are packed into hidden host words, and the strings themselves are structures. Bulk copies use `COP`/`CPS`. An out-of-range subscript typically causes a major fault. |
| Other vendors (Omron, Mitsubishi, Schneider, etc.) | Core `ARRAY` and `STRUCT` syntax is usually supported. Dimension limits, initializer syntax, and nesting depth differ. |

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Array index outside the declared bounds | Memory corruption, wrong data, a controller fault, or a silent error, depending on platform | Validate externally supplied indexes before use, and base loop limits on named constants or bound queries |
| Off-by-one in a loop limit (`TO C_N + 1`) | Access one element past the end | Use `TO C_N` for 1-based arrays and `TO C_N - 1` for 0-based arrays |
| Mixing 0-based and 1-based conventions | Wrong element read or written | Use one convention per project and document it |
| Computing an index after the access | Stale or invalid index used | Compute and validate the index first, then access the array |
| Assigning arrays of different bounds (`ARRAY[1..8]` to `ARRAY[0..7]`) | Compile error | Declare a shared array type with `TYPE` and use it everywhere |
| Comparing structures or arrays with `=` | Compile error or platform-specific behavior | Compare member by member in a loop or helper function |
| Expecting uninitialized members to hold meaningful values | Zero or default values are used | Declare explicit defaults and initialize records before use |
| Passing large structures or arrays by value | Extra copying and scan-time cost | Use `VAR_IN_OUT` |
| Assuming a memory layout (padding, `BOOL` packing, row order) | Misaligned communication frames, wrong register mapping | Verify the layout on the target, and use explicit packing attributes or byte-level frames when exchanging data externally |
| Oversized arrays in one task | Memory exhaustion or long copy and loop times | Size arrays to real requirements and process them in chunks |
| Looping a large array every scan | Long scan time that approaches the watchdog limit | Process a fixed number of elements per scan with a persistent index |
| One huge structure with hundreds of members | Hard to maintain, and every change affects every consumer | Split into nested structures with a clear responsibility each |
| Changing a structure type after deployment | Retained data, HMI tags, and external interfaces may become invalid | Version types, and plan retained-data migration for field changes |
| Ring-buffer index not wrapped | Write past the end of the array | Wrap with `MOD` (or an explicit reset) and keep head and count consistent |
| Raising an alarm without checking for a full table | Lost alarms or out-of-range writes | Detect the full condition and report it |

### Best Practices

1. Define array sizes once as named constants and use them in declarations, loops, and range checks.
2. Define reusable array and structure types with `TYPE ... END_TYPE` so that every user of the data shares one definition.
3. Use an array of structures instead of parallel arrays for records that belong together.
4. Use a consistent naming convention, for example prefix `arr` for arrays, `st` for structure variables, `ST_` for structure type names, and `mat` for matrices.
5. Initialize arrays and structures explicitly and give structure members meaningful defaults.
6. Validate every index that originates outside the program (HMI, recipes, communications) before using it.
7. Pass large arrays and structures with `VAR_IN_OUT`, and pass small read-only values with `VAR_INPUT`.
8. Order structure members from largest to smallest where layout efficiency matters, and document the layout when it is shared with external systems.
9. Group related members into nested structures (for example `stCfg`, `stStatus`, `stCmd`) so each part has a clear owner and direction of data flow.
10. Keep one writer per member. Separate command members (written by the HMI) from status members (written by the PLC).
11. Process large tables in fixed-size chunks per scan to keep scan time predictable.
12. Use ring buffers for logs and trends so that memory use is constant.
13. Use arrays and structures for ordinary process data only. Emergency stop and other safety functions belong in safety-rated hardware or certified safety programs.

### Testing and Debugging

- **Boundary tests:** Exercise the first element, the last element, one past each end (in simulation), and a single-element or empty-table case.
- **Index validation tests:** Drive the selector with negative, zero, maximum, and out-of-range values and confirm that the error path executes.
- **Table-full and wrap tests:** Fill alarm tables completely and run a ring buffer past its capacity to confirm correct overwrite behavior.
- **Online monitoring:** Watch array and structure members in the IDE watch window or data view, and expand nested structures to confirm member values.
- **Copy verification:** After a whole-structure or whole-array assignment, spot-check members at both ends of the data.
- **External-interface checks:** Compare the raw bytes of structures sent over communications with the documented frame layout, including padding and byte order.
- **Behavior caveat:** Out-of-range access can corrupt adjacent memory, and breakpoints on a running controller can affect timing or trigger watchdog faults. Perform destructive tests only in simulation or on an offline test controller, as behavior varies by platform.

**Conclusion**

Arrays and structures turn scattered variables into organized, scalable data models. Arrays provide indexed, loop-friendly storage for same-typed values, including multi-dimensional tables. Structures bundle differently typed members into named records, and nesting lets them describe a whole machine hierarchy. Combined as arrays of structures, they support equipment tables, recipes, alarm lists, and event logs. Reliable use depends on a few habits: define bounds with constants, validate indexes from external sources, pass large data by reference, keep type definitions shared and versioned, and confirm memory layout wherever data leaves the controller.

**Related Topics**

- FOR, WHILE, and REPEAT loops for traversing arrays and structure tables
- Calling functions and function blocks, including `VAR_IN_OUT` parameters
- Arrays of function block instances and equipment-module design
- Enumerated types and subrange types as array indexes and structure members
- `STRING` and `WSTRING` handling and arrays of strings
- Pointers, references, and `MEMCPY`/block-move operations for bulk data handling
- `UNION` types and bit-level access to words and bytes
- Variable-length arrays and generic (`ANY`-style) interfaces
- Retentive and persistent data for recipes and counters
- Communication data mapping (Modbus registers, OPC UA structures, HMI tags) and byte alignment
- Sorting and searching algorithms on arrays of structures
- Scan-time budgeting and chunked processing of large tables
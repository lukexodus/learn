## Table Driven Logic with Arrays of Structures


### Overview

**Table driven logic** is a design technique in which the *behavior* of a control program is described by **data** (rows in a table) rather than by **code** (repeated, hand-written logic blocks). A single, generic routine reads the table and performs the actions each row describes.

In IEC 61131-3 PLC programming, the natural container for such a table is an **array of structures**:

- **Structure (`STRUCT`):** a user-defined data type (UDT) that groups related members of different types into one named record, for example a valve's command, feedback, timeout, and fault code.
- **Array (`ARRAY[lo..hi] OF <type>`):** an indexed, fixed-size collection of elements of one type. An array of structures is therefore a table where each element is a **row** and each structure member is a **column**.
- **Index:** a runtime value that selects the row to process.

The practical motivations are:

- **Eliminate copy-paste logic:** one loop replaces dozens of near-identical rungs or code blocks.
- **Scalability:** adding the 13th valve means adding a table row, not writing new logic.
- **Data-driven configuration:** recipes, alarm lists, device parameters, and sequence steps can be edited as data, often without changing logic.
- **Consistency:** every row is processed by exactly the same code path, which reduces drift between copies.
- **Testability:** a generic routine can be verified once and exercised with many rows.
- **Diagnostics and HMI integration:** tables map naturally to HMI grids, alarm lists, and recipe screens.

**Key Points**

- Separate **configuration** (rarely changes, often retentive) from **runtime state** (changes every scan) inside each row, or in parallel tables.
- Always range-check an index before using it. An out-of-range index is a common cause of controller faults.
- Syntax and runtime behavior vary by vendor. Code here follows CODESYS/TwinCAT-style Structured Text (ST) unless stated. Verify details against the target engineering tool.

---

### Vendor and Standard Support

Arrays and structures are part of IEC 61131-3 and are available on essentially all modern platforms.

| Platform | Structures | Arrays of Structures | Initialization Syntax | Notes |
| --- | --- | --- | --- | --- |
| CODESYS V3.5 and derived tools | `STRUCT` in `TYPE` | Yes | `:= [(m := v, ...), ...]` | Variable-length arrays only as `VAR_IN_OUT` |
| Beckhoff TwinCAT 3 | `STRUCT` in `TYPE` | Yes | Same style as CODESYS | Supports attributes such as `{attribute 'pack_mode'}` |
| Siemens TIA Portal (S7-1200/1500) | PLC data types (UDT) | Yes | Start values in editor or SCL literals | Optimized blocks can be addressed by index |
| Rockwell Studio 5000 Logix | User-defined data types (UDT) | Yes (tag arrays, up to 3 dimensions) | Tag editor or data initialization | Indirect indexing in ladder and ST |
| Mitsubishi / Omron | Structures on IEC-capable series | Series-dependent | Series-dependent | Classic ladder models use index registers on word devices |

Keywords are case-insensitive in IEC 61131-3. Where a platform lacks full structure support, parallel arrays (one array per column) provide the same effect, as described later.

---

### Core Concepts

#### Table Anatomy

| Table Concept | PLC Construct | Example |
| --- | --- | --- |
| Table | `ARRAY[1..N] OF ST_Row` | `aValves : ARRAY[1..12] OF ST_Valve` |
| Row | One array element | `aValves[3]` |
| Column | One structure member | `aValves[3].tTimeout` |
| Row index | Integer variable or constant | `nIdx` |
| Row count | Named constant or counter | `VALVE_COUNT` |
| Generic processor | Loop plus a method/function | `FOR nIdx := 1 TO VALVE_COUNT DO ...` |

#### Data Versus Logic

| Aspect | Hard-Coded Logic | Table Driven Logic |
| --- | --- | --- |
| Adding an item | Copy and edit logic, new variable names | Add a row and update the count |
| Changing a parameter | Edit code, recompile, download | Edit data (sometimes online) |
| Consistency | Copies may diverge | One code path for every row |
| Code size | Grows with item count | Constant |
| Readability | Repetitive | Compact, with data separated from behavior |
| Debugging | Per-instance code is easy to trace | Requires watching the index and row |

#### Row Categories

A well-designed row usually combines distinct member groups:

| Group | Purpose | Typical Retention | Written By |
| --- | --- | --- | --- |
| **Configuration** | Setpoints, timeouts, enables, addresses | Retentive or loaded from storage | Engineer, recipe system, HMI |
| **Command** | Requests from sequences or HMI | Non-retentive | Sequence logic, operators |
| **Status** | Feedback, state, fault codes | Non-retentive | The generic processor |
| **Working data** | Timers, edge detectors, counters | Non-retentive | The generic processor |

---

### Defining Structures and Tables

#### Structure Definition

```pascal
TYPE E_ValveState :
(
    Closed  := 0,
    Opening := 1,
    Open    := 2,
    Closing := 3,
    Faulted := 4
);
END_TYPE
```

```pascal
TYPE ST_ValveConfig :
STRUCT
    bEnabled     : BOOL := TRUE;       // include this valve in processing
    tTravelTime  : TIME := T#5S;       // allowed travel time before fault
    bHasFeedback : BOOL := TRUE;       // false for valves without limit switches
END_STRUCT
END_TYPE
```

```pascal
TYPE ST_ValveIO :
STRUCT
    bCmdOpen    : BOOL;                // command from logic or HMI
    bFbOpen     : BOOL;                // open limit switch input
    bFbClosed   : BOOL;                // closed limit switch input
    bCoil       : BOOL;                // solenoid output
END_STRUCT
END_TYPE
```

```pascal
TYPE ST_Valve :
STRUCT
    stCfg       : ST_ValveConfig;      // configuration group
    stIO        : ST_ValveIO;          // command and I/O group
    eState      : E_ValveState;        // status group
    nFaultCode  : UINT;                // status group
    tonTravel   : TON;                 // working data
    rtReset     : R_TRIG;              // working data
END_STRUCT
END_TYPE
```

Nesting structures (`stCfg`, `stIO`) groups members by purpose, which keeps rows readable and lets whole groups be copied or reset with one assignment.

#### Table Declaration

```pascal
VAR CONSTANT
    VALVE_COUNT : UINT := 12;
END_VAR
VAR
    aValves : ARRAY[1..12] OF ST_Valve;
END_VAR
```

Use a constant for the row count. Array bounds in a declaration must be constant expressions in most tools, so some tools require the same literal value in the bound (`ARRAY[1..12]`) and in the constant. Declaring the constant in a Global Variable List and using it in the bound (`ARRAY[1..GVL.VALVE_COUNT]`) avoids duplication where the tool allows it [verify per tool].

#### Initializing Table Data

```pascal
VAR
    aValves : ARRAY[1..3] OF ST_Valve :=
    [
        (stCfg := (tTravelTime := T#4S)),
        (stCfg := (tTravelTime := T#6S, bHasFeedback := FALSE)),
        (stCfg := (bEnabled := FALSE))
    ];
END_VAR
```

Members not named in an initializer keep their declared defaults. Initializer syntax varies by tool, so confirm the exact form (parentheses versus brackets, repetition syntax such as `3(...)`) in the engineering environment.

#### Lookup Tables of Constants

A read-only table can be declared as a constant:

```pascal
TYPE ST_ScalePoint :
STRUCT
    rInput  : REAL;
    rOutput : REAL;
END_STRUCT
END_TYPE
```

```pascal
VAR CONSTANT
    aCalibration : ARRAY[0..4] OF ST_ScalePoint :=
    [
        (rInput :=   0.0, rOutput :=   0.0),
        (rInput :=  25.0, rOutput :=  30.0),
        (rInput :=  50.0, rOutput :=  55.0),
        (rInput :=  75.0, rOutput :=  82.0),
        (rInput := 100.0, rOutput := 100.0)
    ];
END_VAR
```

---

### Generic Processing Patterns

#### Pattern 1: Loop Over Every Row

```pascal
FOR nIdx := 1 TO VALVE_COUNT DO
    IF aValves[nIdx].stCfg.bEnabled THEN
        // generic per-row logic using aValves[nIdx]
    END_IF
END_FOR
```

The loop runs entirely within one scan, so its cost is proportional to the row count (see Execution Model Considerations).

#### Pattern 2: Row Processing in a Function Block Method

Placing per-row logic in a method keeps the loop short and makes the row logic reusable and testable. The row is passed by reference with `VAR_IN_OUT`, which is the standard pass-by-reference mechanism and avoids copying the whole structure.

```pascal
FUNCTION_BLOCK FB_ValveTable
VAR_INPUT
    bReset : BOOL;
END_VAR
VAR_OUTPUT
    nFaultCount : UINT;
END_VAR
VAR
    aValves : ARRAY[1..12] OF ST_Valve;
    nIdx    : UINT;
END_VAR
```

```pascal
// FB body: executes once per scan
nFaultCount := 0;
FOR nIdx := 1 TO 12 DO
    THIS^.ProcessRow(stRow := aValves[nIdx], bReset := bReset);
    IF aValves[nIdx].eState = E_ValveState.Faulted THEN
        nFaultCount := nFaultCount + 1;
    END_IF
END_FOR
```

```pascal
// METHOD PRIVATE ProcessRow
// VAR_IN_OUT: stRow : ST_Valve;   VAR_INPUT: bReset : BOOL;

stRow.rtReset(CLK := bReset);
IF stRow.rtReset.Q AND stRow.eState = E_ValveState.Faulted THEN
    stRow.eState := E_ValveState.Closed;
    stRow.nFaultCode := 0;
END_IF

IF NOT stRow.stCfg.bEnabled THEN
    stRow.stIO.bCoil := FALSE;
    stRow.tonTravel(IN := FALSE);
    RETURN;
END_IF

CASE stRow.eState OF
    E_ValveState.Closed:
        stRow.stIO.bCoil := FALSE;
        stRow.tonTravel(IN := FALSE);
        IF stRow.stIO.bCmdOpen THEN
            stRow.eState := E_ValveState.Opening;
        END_IF

    E_ValveState.Opening:
        stRow.stIO.bCoil := TRUE;
        stRow.tonTravel(IN := TRUE, PT := stRow.stCfg.tTravelTime);
        IF NOT stRow.stCfg.bHasFeedback THEN
            IF stRow.tonTravel.Q THEN
                stRow.eState := E_ValveState.Open;
            END_IF
        ELSIF stRow.stIO.bFbOpen THEN
            stRow.eState := E_ValveState.Open;
        ELSIF stRow.tonTravel.Q THEN
            stRow.eState := E_ValveState.Faulted;
            stRow.nFaultCode := 16#0101;      // failed to open in time
        END_IF

    E_ValveState.Open:
        stRow.stIO.bCoil := TRUE;
        stRow.tonTravel(IN := FALSE);
        IF NOT stRow.stIO.bCmdOpen THEN
            stRow.eState := E_ValveState.Closing;
        END_IF

    E_ValveState.Closing:
        stRow.stIO.bCoil := FALSE;
        stRow.tonTravel(IN := TRUE, PT := stRow.stCfg.tTravelTime);
        IF NOT stRow.stCfg.bHasFeedback THEN
            IF stRow.tonTravel.Q THEN
                stRow.eState := E_ValveState.Closed;
            END_IF
        ELSIF stRow.stIO.bFbClosed THEN
            stRow.eState := E_ValveState.Closed;
        ELSIF stRow.tonTravel.Q THEN
            stRow.eState := E_ValveState.Faulted;
            stRow.nFaultCode := 16#0102;      // failed to close in time
        END_IF

    E_ValveState.Faulted:
        stRow.stIO.bCoil := FALSE;
        stRow.tonTravel(IN := FALSE);
END_CASE
```

Because each row carries its own timer (`tonTravel`) and edge detector (`rtReset`) as **struct members**, those instances retain state between scans. A timer declared as a *local* variable of a method or function would be re-initialized on every call and would never time out.

#### Pattern 3: Selected-Row Access

Process or modify one row based on a runtime index, for example an HMI selection:

```pascal
IF nSelected >= 1 AND nSelected <= VALVE_COUNT THEN
    aValves[nSelected].stIO.bCmdOpen := bHmiOpenRequest;
ELSE
    nErrorCode := 16#8001;         // selection out of range
END_IF
```

#### Pattern 4: Search a Table

```pascal
// FUNCTION F_FindValveByTag : INT   (returns row index, or 0 if not found)
// VAR_INPUT: sTag : STRING(20);   VAR_IN_OUT: aTable : ARRAY[*] OF ST_ValveNamed;
VAR
    i : DINT;
END_VAR

F_FindValveByTag := 0;
FOR i := LOWER_BOUND(aTable, 1) TO UPPER_BOUND(aTable, 1) DO
    IF aTable[i].sTag = sTag THEN
        F_FindValveByTag := DINT_TO_INT(i);
        RETURN;
    END_IF
END_FOR
```

A linear search is simple and adequate for small tables. For large tables, a sorted array with a binary search, or a fixed hash index, reduces the cost [Inference; benchmark on the target].

#### Pattern 5: Aggregate and Summary Operations

```pascal
nOpenCount := 0;
nFaultedCount := 0;
FOR nIdx := 1 TO VALVE_COUNT DO
    IF aValves[nIdx].eState = E_ValveState.Open    THEN nOpenCount    := nOpenCount + 1;    END_IF
    IF aValves[nIdx].eState = E_ValveState.Faulted THEN nFaultedCount := nFaultedCount + 1; END_IF
END_FOR
```

#### Pattern 6: Bulk Operations

Whole structures can be assigned or cleared in one statement:

```pascal
aValves[5] := aValves[1];           // copy an entire row (including timers: use with care)
aValves[7].stCfg := stDefaultCfg;   // reset only the configuration group
```

Copying a row that includes working data such as a timer also copies the timer's internal state, which may not be desirable. Copy only the configuration group when that is the intent.

#### Generic Processing Flow

```mermaid
flowchart TD
    A[Start of scan] --> B[Set nIdx to 1]
    B --> C{nIdx <= row count?}
    C -- No --> H[Summarize results]
    C -- Yes --> D{Row enabled?}
    D -- No --> G[Increment nIdx]
    D -- Yes --> E[Process row: read inputs, run logic]
    E --> F[Write outputs and status into row]
    F --> G
    G --> C
    H --> I[End of scan]
```

---

### Table Structure Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="820" height="330" role="img" aria-labelledby="svgTitleTable">
<title id="svgTitleTable">Array of Structures as a Table (svg_diagram)</title>
<rect x="0" y="0" width="820" height="330" fill="#ffffff" />
<text x="20" y="30" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Array of Structures as a Table (svg_diagram)</text>

<text x="20" y="62" font-family="Consolas, monospace" font-size="12" fill="`#475569`">aValves : ARRAY[1..4] OF ST_Valve</text>

<rect x="20" y="75" width="90" height="34" fill="#e0f2fe" stroke="#334155" stroke-width="1.5" />
<text x="65" y="97" text-anchor="middle" font-family="Consolas, monospace" font-size="12" font-weight="bold" fill="#0f172a">Index</text>
<rect x="110" y="75" width="170" height="34" fill="#e0f2fe" stroke="#334155" stroke-width="1.5" />
<text x="195" y="97" text-anchor="middle" font-family="Consolas, monospace" font-size="12" font-weight="bold" fill="#0f172a">stCfg.tTravelTime</text>
<rect x="280" y="75" width="150" height="34" fill="#e0f2fe" stroke="#334155" stroke-width="1.5" />
<text x="355" y="97" text-anchor="middle" font-family="Consolas, monospace" font-size="12" font-weight="bold" fill="#0f172a">stCfg.bEnabled</text>
<rect x="430" y="75" width="130" height="34" fill="#e0f2fe" stroke="#334155" stroke-width="1.5" />
<text x="495" y="97" text-anchor="middle" font-family="Consolas, monospace" font-size="12" font-weight="bold" fill="#0f172a">stIO.bCmdOpen</text>
<rect x="560" y="75" width="110" height="34" fill="#e0f2fe" stroke="#334155" stroke-width="1.5" />
<text x="615" y="97" text-anchor="middle" font-family="Consolas, monospace" font-size="12" font-weight="bold" fill="#0f172a">eState</text>
<rect x="670" y="75" width="130" height="34" fill="#e0f2fe" stroke="#334155" stroke-width="1.5" />
<text x="735" y="97" text-anchor="middle" font-family="Consolas, monospace" font-size="12" font-weight="bold" fill="#0f172a">nFaultCode</text>
<rect x="20" y="109" width="90" height="34" fill="#f1f5f9" stroke="#334155" />
<text x="65" y="131" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">[1]</text>
<rect x="110" y="109" width="170" height="34" fill="#ffffff" stroke="#334155" />
<text x="195" y="131" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">T#4S</text>
<rect x="280" y="109" width="150" height="34" fill="#ffffff" stroke="#334155" />
<text x="355" y="131" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">TRUE</text>
<rect x="430" y="109" width="130" height="34" fill="#ffffff" stroke="#334155" />
<text x="495" y="131" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">FALSE</text>
<rect x="560" y="109" width="110" height="34" fill="#ffffff" stroke="#334155" />
<text x="615" y="131" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">Closed</text>
<rect x="670" y="109" width="130" height="34" fill="#ffffff" stroke="#334155" />
<text x="735" y="131" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">0</text>
<rect x="20" y="143" width="90" height="34" fill="#f1f5f9" stroke="#334155" />
<text x="65" y="165" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">[2]</text>
<rect x="110" y="143" width="170" height="34" fill="#ffffff" stroke="#334155" />
<text x="195" y="165" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">T#6S</text>
<rect x="280" y="143" width="150" height="34" fill="#ffffff" stroke="#334155" />
<text x="355" y="165" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">TRUE</text>
<rect x="430" y="143" width="130" height="34" fill="#ffffff" stroke="#334155" />
<text x="495" y="165" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">TRUE</text>
<rect x="560" y="143" width="110" height="34" fill="#ffffff" stroke="#334155" />
<text x="615" y="165" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">Opening</text>
<rect x="670" y="143" width="130" height="34" fill="#ffffff" stroke="#334155" />
<text x="735" y="165" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">0</text>
<rect x="20" y="177" width="90" height="34" fill="#f1f5f9" stroke="#334155" />
<text x="65" y="199" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">[3]</text>
<rect x="110" y="177" width="170" height="34" fill="#ffffff" stroke="#334155" />
<text x="195" y="199" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">T#5S</text>
<rect x="280" y="177" width="150" height="34" fill="#ffffff" stroke="#334155" />
<text x="355" y="199" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">FALSE</text>
<rect x="430" y="177" width="130" height="34" fill="#ffffff" stroke="#334155" />
<text x="495" y="199" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">FALSE</text>
<rect x="560" y="177" width="110" height="34" fill="#ffffff" stroke="#334155" />
<text x="615" y="199" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">Closed</text>
<rect x="670" y="177" width="130" height="34" fill="#ffffff" stroke="#334155" />
<text x="735" y="199" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">0</text>
<rect x="20" y="211" width="90" height="34" fill="#f1f5f9" stroke="#334155" />
<text x="65" y="233" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">[4]</text>
<rect x="110" y="211" width="170" height="34" fill="#ffffff" stroke="#334155" />
<text x="195" y="233" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">T#5S</text>
<rect x="280" y="211" width="150" height="34" fill="#ffffff" stroke="#334155" />
<text x="355" y="233" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">TRUE</text>
<rect x="430" y="211" width="130" height="34" fill="#ffffff" stroke="#334155" />
<text x="495" y="233" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">TRUE</text>
<rect x="560" y="211" width="110" height="34" fill="#fee2e2" stroke="#334155" />
<text x="615" y="233" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">Faulted</text>
<rect x="670" y="211" width="130" height="34" fill="#fee2e2" stroke="#334155" />
<text x="735" y="233" text-anchor="middle" font-family="Consolas, monospace" font-size="12" fill="#0f172a">16#0101</text>

<text x="20" y="275" font-family="Arial, sans-serif" font-size="12" fill="`#0f172a`">Each row is one structure instance. Each column is one structure member.</text>

<text x="20" y="295" font-family="Arial, sans-serif" font-size="12" fill="`#0f172a`">One generic routine processes every row, and row 3 is skipped because stCfg.bEnabled is FALSE.</text>

</svg>

---

### Mapping I/O to Table Rows

The table must be connected to physical I/O, and this wiring step is where many designs stay hard-coded. Keep the mapping at the edge, in a dedicated routine, so the generic logic never references hardware addresses.

```pascal
// Input mapping: copy hardware inputs into the table
aValves[1].stIO.bFbOpen   := GVL_IO.xV01_OpenLS;
aValves[1].stIO.bFbClosed := GVL_IO.xV01_ClosedLS;
aValves[2].stIO.bFbOpen   := GVL_IO.xV02_OpenLS;
aValves[2].stIO.bFbClosed := GVL_IO.xV02_ClosedLS;
// ... one line per signal

// (generic processing runs here)

// Output mapping: copy table outputs to hardware outputs
GVL_IO.xV01_Coil := aValves[1].stIO.bCoil;
GVL_IO.xV02_Coil := aValves[2].stIO.bCoil;
```

Options for the mapping step:

| Approach | Description | Trade-Off |
| --- | --- | --- |
| **Explicit assignments** | One line per signal, as above | Transparent, tedious, easy to cross-reference |
| **Mapping table of references** | Table rows hold pointers or references to I/O variables | Compact, but indirect access hides cross-references and addresses can change after download |
| **I/O mapping tool or generated code** | Engineering tool or script generates mapping from a spreadsheet | Consistent, adds toolchain dependency |
| **Hardware-abstracted FB per device** | Each row's I/O is a `VAR_IN_OUT` of a device FB | Clear ownership, extra instances |

If addresses or references are stored in the table, they must be rebuilt at startup and after any download or online change, and must never be placed in retentive memory.

---

### Complete Worked Example: Alarm Table

An alarm table is a classic table driven application. Each row describes **one alarm condition**: its source value, threshold, delay, and priority. A single generic evaluator raises and clears alarms without any per-alarm logic.

**Example**

**1. Data types**

```pascal
TYPE E_AlarmPriority :
(
    Info     := 0,
    Warning  := 1,
    Critical := 2
);
END_TYPE
```

```pascal
TYPE E_AlarmCompare :
(
    HighLimit := 0,     // active when value > threshold
    LowLimit  := 1,     // active when value < threshold
    Equal     := 2      // active when value = threshold
);
END_TYPE
```

```pascal
TYPE ST_AlarmCfg :
STRUCT
    sText      : STRING(40);
    ePriority  : E_AlarmPriority;
    eCompare   : E_AlarmCompare;
    rThreshold : REAL;
    rHysteresis: REAL := 0.0;
    tOnDelay   : TIME := T#2S;
    bEnabled   : BOOL := TRUE;
END_STRUCT
END_TYPE
```

```pascal
TYPE ST_Alarm :
STRUCT
    stCfg       : ST_AlarmCfg;
    rValue      : REAL;          // process value written by the mapping step
    bActive     : BOOL;          // alarm is currently raised
    bAcknowledged : BOOL;
    nOccurrences: UDINT;
    tonDelay    : TON;
    rtActive    : R_TRIG;
    bAckCmd     : BOOL;          // acknowledge command from the HMI
END_STRUCT
END_TYPE
```

**2. Table declaration**

```pascal
VAR CONSTANT
    ALARM_COUNT : UINT := 4;
END_VAR
VAR
    aAlarms : ARRAY[1..4] OF ST_Alarm :=
    [
        (stCfg := (sText := 'Tank 1 level high',   ePriority := E_AlarmPriority.Warning,
                   eCompare := E_AlarmCompare.HighLimit, rThreshold := 90.0, rHysteresis := 2.0, tOnDelay := T#3S)),
        (stCfg := (sText := 'Tank 1 level low',    ePriority := E_AlarmPriority.Critical,
                   eCompare := E_AlarmCompare.LowLimit,  rThreshold := 10.0, rHysteresis := 2.0, tOnDelay := T#3S)),
        (stCfg := (sText := 'Pump 1 temperature',  ePriority := E_AlarmPriority.Critical,
                   eCompare := E_AlarmCompare.HighLimit, rThreshold := 85.0, rHysteresis := 5.0, tOnDelay := T#1S)),
        (stCfg := (sText := 'Spare',               bEnabled := FALSE))
    ];
    nIdx          : UINT;
    nActiveCount  : UINT;
    nCriticalCount: UINT;
    bCondition    : BOOL;
END_VAR
```

**3. Generic evaluator**

```pascal
// Mapping step (explicit, at the edge)
aAlarms[1].rValue := rTank1Level;
aAlarms[2].rValue := rTank1Level;
aAlarms[3].rValue := rPump1Temp;

nActiveCount := 0;
nCriticalCount := 0;

FOR nIdx := 1 TO ALARM_COUNT DO

    IF NOT aAlarms[nIdx].stCfg.bEnabled THEN
        aAlarms[nIdx].bActive := FALSE;
        aAlarms[nIdx].tonDelay(IN := FALSE);
        CONTINUE;
    END_IF

    // 1. Evaluate the raw condition, with hysteresis applied when the alarm is already active
    CASE aAlarms[nIdx].stCfg.eCompare OF
        E_AlarmCompare.HighLimit:
            IF aAlarms[nIdx].bActive THEN
                bCondition := aAlarms[nIdx].rValue > (aAlarms[nIdx].stCfg.rThreshold - aAlarms[nIdx].stCfg.rHysteresis);
            ELSE
                bCondition := aAlarms[nIdx].rValue > aAlarms[nIdx].stCfg.rThreshold;
            END_IF

        E_AlarmCompare.LowLimit:
            IF aAlarms[nIdx].bActive THEN
                bCondition := aAlarms[nIdx].rValue < (aAlarms[nIdx].stCfg.rThreshold + aAlarms[nIdx].stCfg.rHysteresis);
            ELSE
                bCondition := aAlarms[nIdx].rValue < aAlarms[nIdx].stCfg.rThreshold;
            END_IF

        E_AlarmCompare.Equal:
            bCondition := (aAlarms[nIdx].rValue = aAlarms[nIdx].stCfg.rThreshold);
    END_CASE

    // 2. Apply the on-delay
    aAlarms[nIdx].tonDelay(IN := bCondition, PT := aAlarms[nIdx].stCfg.tOnDelay);
    aAlarms[nIdx].bActive := aAlarms[nIdx].tonDelay.Q;

    // 3. Count occurrences on the rising edge and reset acknowledgement
    aAlarms[nIdx].rtActive(CLK := aAlarms[nIdx].bActive);
    IF aAlarms[nIdx].rtActive.Q THEN
        aAlarms[nIdx].nOccurrences := aAlarms[nIdx].nOccurrences + 1;
        aAlarms[nIdx].bAcknowledged := FALSE;
    END_IF

    // 4. Acknowledge
    IF aAlarms[nIdx].bAckCmd THEN
        aAlarms[nIdx].bAcknowledged := TRUE;
        aAlarms[nIdx].bAckCmd := FALSE;
    END_IF

    // 5. Summaries
    IF aAlarms[nIdx].bActive THEN
        nActiveCount := nActiveCount + 1;
        IF aAlarms[nIdx].stCfg.ePriority = E_AlarmPriority.Critical THEN
            nCriticalCount := nCriticalCount + 1;
        END_IF
    END_IF

END_FOR
```

Note that the hysteresis band applies only while the alarm is active, so the alarm clears at `threshold - hysteresis` for a high limit. Because the `TON` input depends on `bActive`, which itself depends on the timer output, the timer re-evaluates each scan against the active or inactive threshold. Tune the hysteresis and delay together on the target [Inference; verify behavior with test values].

**Output**

Consider `rTank1Level` rising and then falling while all other values are normal:

| Scenario | `aAlarms[1].bActive` | `aAlarms[2].bActive` | `nActiveCount` | Explanation |
| --- | --- | --- | --- | --- |
| Level 50.0 | FALSE | FALSE | 0 | Between limits |
| Level 91.0 for under 3 s | FALSE | FALSE | 0 | On-delay not yet elapsed |
| Level 91.0 for 3 s or more | TRUE | FALSE | 1 | High alarm raised, `nOccurrences` incremented |
| Level falls to 89.0 | TRUE | FALSE | 1 | Still above 88.0 (90.0 minus 2.0 hysteresis) |
| Level falls to 87.0 | FALSE | FALSE | 0 | Below the clear threshold, alarm clears |
| Level falls to 8.0 for 3 s or more | FALSE | TRUE | 1 | Low alarm raised with Critical priority, `nCriticalCount` is 1 |
| Row 4 (`bEnabled` FALSE) | FALSE | n/a | n/a | Skipped on every scan |

Adding a fifth alarm requires one new row, a new mapping line, and an increased `ALARM_COUNT` and array bound. The evaluator code does not change.

---

### Table Driven Sequences

A **sequence table** describes a process as a list of steps, each with an action, a wait condition, and a timeout. A generic sequencer walks the table.

```pascal
TYPE E_StepAction :
(
    None      := 0,
    OpenValve := 1,
    CloseValve:= 2,
    StartPump := 3,
    StopPump  := 4,
    WaitOnly  := 5
);
END_TYPE
```

```pascal
TYPE ST_Step :
STRUCT
    sName      : STRING(30);
    eAction    : E_StepAction;
    nTarget    : UINT;            // device index the action applies to
    tDwell     : TIME;            // minimum time to stay in the step
    rWaitLevel : REAL;            // proceed when level reaches this value (0 = ignore)
    tTimeout   : TIME := T#60S;   // fault if step does not complete in time
END_STRUCT
END_TYPE
```

```pascal
VAR CONSTANT
    STEP_COUNT : UINT := 5;
END_VAR
VAR
    aSteps : ARRAY[1..5] OF ST_Step :=
    [
        (sName := 'Open inlet',   eAction := E_StepAction.OpenValve,  nTarget := 1, tDwell := T#2S),
        (sName := 'Start pump',   eAction := E_StepAction.StartPump,  nTarget := 1, tDwell := T#1S),
        (sName := 'Fill to level',eAction := E_StepAction.WaitOnly,   rWaitLevel := 80.0, tTimeout := T#120S),
        (sName := 'Stop pump',    eAction := E_StepAction.StopPump,   nTarget := 1),
        (sName := 'Close inlet',  eAction := E_StepAction.CloseValve, nTarget := 1, tDwell := T#2S)
    ];
    nStep       : UINT := 1;
    bRunning    : BOOL;
    bDone       : BOOL;
    bStepFault  : BOOL;
    bStepEntered: BOOL;
    tonDwell    : TON;
    tonTimeout  : TON;
    rLevel      : REAL;
    bDwellOk    : BOOL;
    bLevelOk    : BOOL;
END_VAR
```

```pascal
IF bRunning AND NOT bDone AND NOT bStepFault THEN

    IF nStep < 1 OR nStep > STEP_COUNT THEN
        bStepFault := TRUE;                 // defensive range check
    ELSE
        // Entry action
        IF NOT bStepEntered THEN
            CASE aSteps[nStep].eAction OF
                E_StepAction.OpenValve:
                    IF aSteps[nStep].nTarget >= 1 AND aSteps[nStep].nTarget <= VALVE_COUNT THEN
                        aValves[aSteps[nStep].nTarget].stIO.bCmdOpen := TRUE;
                    END_IF
                E_StepAction.CloseValve:
                    IF aSteps[nStep].nTarget >= 1 AND aSteps[nStep].nTarget <= VALVE_COUNT THEN
                        aValves[aSteps[nStep].nTarget].stIO.bCmdOpen := FALSE;
                    END_IF
                // StartPump, StopPump handled similarly through a device table
            END_CASE
            bStepEntered := TRUE;
        END_IF

        // Completion conditions
        tonDwell(IN := bStepEntered, PT := aSteps[nStep].tDwell);
        tonTimeout(IN := bStepEntered, PT := aSteps[nStep].tTimeout);
        bDwellOk := tonDwell.Q OR (aSteps[nStep].tDwell = T#0S);
        bLevelOk := (aSteps[nStep].rWaitLevel = 0.0) OR (rLevel >= aSteps[nStep].rWaitLevel);

        IF bDwellOk AND bLevelOk THEN
            tonDwell(IN := FALSE);
            tonTimeout(IN := FALSE);
            bStepEntered := FALSE;
            IF nStep >= STEP_COUNT THEN
                bDone := TRUE;
            ELSE
                nStep := nStep + 1;
            END_IF
        ELSIF tonTimeout.Q THEN
            bStepFault := TRUE;
        END_IF
    END_IF
END_IF
```

Table driven sequences let process engineers adjust timings and ordering as data. If new actions are needed, extend the `E_StepAction` enumeration and add a `CASE` branch to the generic sequencer. For richer behavior, each step's action can be delegated to an interface implementation instead of a `CASE` (see Related Topics).

---

### Lookup Tables and Interpolation

A table of calibration or characteristic points converts one value to another, for example a sensor linearization or a pump curve.

```pascal
// FUNCTION F_Interpolate : REAL
// VAR_INPUT: rX : REAL;   VAR_IN_OUT: aTable : ARRAY[*] OF ST_ScalePoint;
VAR
    i      : DINT;
    nLow   : DINT;
    nHigh  : DINT;
    rSpan  : REAL;
END_VAR

nLow  := LOWER_BOUND(aTable, 1);
nHigh := UPPER_BOUND(aTable, 1);

// Clamp below and above the table range
IF rX <= aTable[nLow].rInput THEN
    F_Interpolate := aTable[nLow].rOutput;
    RETURN;
END_IF
IF rX >= aTable[nHigh].rInput THEN
    F_Interpolate := aTable[nHigh].rOutput;
    RETURN;
END_IF

FOR i := nLow TO nHigh - 1 DO
    IF rX >= aTable[i].rInput AND rX < aTable[i + 1].rInput THEN
        rSpan := aTable[i + 1].rInput - aTable[i].rInput;
        IF rSpan > 0.0 THEN
            F_Interpolate := aTable[i].rOutput +
                (rX - aTable[i].rInput) / rSpan * (aTable[i + 1].rOutput - aTable[i].rOutput);
        ELSE
            F_Interpolate := aTable[i].rOutput;
        END_IF
        RETURN;
    END_IF
END_FOR
```

The interpolation formula for a value $x$ lying between table points $(x_i, y_i)$ and $(x_{i+1}, y_{i+1})$ is:

$$y = y_i + \frac{x - x_i}{x_{i+1} - x_i}\,(y_{i+1} - y_i)$$

The table's input column must be **sorted ascending** with no duplicates. The function above guards against a zero span, but it does not verify sort order, so validate the table at load time.

**Output**

Using the `aCalibration` table defined earlier:

| `rX` | Result | Explanation |
| --- | --- | --- |
| -5.0 | 0.0 | Clamped to the first point |
| 25.0 | 30.0 | Exact table point |
| 40.0 | 45.0 | Between (25.0, 30.0) and (50.0, 55.0): $30 + \frac{15}{25}\cdot 25 = 45$ |
| 120.0 | 100.0 | Clamped to the last point |

---

### Choosing Between Array of Structures and Parallel Arrays

| Criterion | Array of Structures | Parallel Arrays |
| --- | --- | --- |
| Row cohesion | High: one element holds the whole row | Low: the row is spread across arrays |
| Passing a row to a routine | One `VAR_IN_OUT` | Several parameters |
| HMI and recipe mapping | Natural (one UDT, one grid) | Requires aligning indexes by hand |
| Adding a column | Edit the structure | Add a new array and keep the index aligned |
| Platform support | Needs structure support | Works on any platform with arrays |
| Memory locality | Row-contiguous | Column-contiguous |
| Typical use | Default choice | Legacy platforms, column-wide scans or bulk copies |

```pascal
// Parallel-array equivalent (only when structures are unavailable)
VAR
    abEnabled  : ARRAY[1..12] OF BOOL;
    atTravel   : ARRAY[1..12] OF TIME;
    aeState    : ARRAY[1..12] OF INT;
END_VAR
```

The risk with parallel arrays is **index drift**: inserting or deleting an element in one array without changing the others silently misaligns every following row.

---

### Platform-Specific Notes

#### Rockwell Studio 5000 Logix

- Arrays of UDTs are created in the tag editor. The data type of a tag is set to `ST_Valve[12]`.
- Indirect addressing uses a `DINT` subscript tag: `Valves[Idx].Cmd`. An out-of-range subscript typically produces a major fault unless the program checks the index first.
- Loops are built with `FOR`/`WHILE` in Structured Text, or with `JSR` and subscript increment in ladder.
- Large loops in one scan can trigger a watchdog fault, so slice work across scans for big tables.
- Add-On Instructions with `InOut` parameters pass a row by reference.

#### Siemens TIA Portal

- Create a **PLC data type** (UDT) and an **Array [1..N] of "ST_Valve"** in a global DB or in an FB's static section.
- Optimized data blocks allow symbolic indexed access (`"DB_Valves".aValves[#idx]`). With optimized blocks, many array index operations are checked at runtime and out-of-range access may raise a runtime error or be handled through the OB error handling [verify per CPU and firmware].
- SCL `FOR`, `CASE`, and `REGION` blocks implement the generic loop. Pass rows with `InOut` parameters.
- Variable-length arrays (`Array[*] of ...`) are supported on S7-1500 as `InOut` parameters, which gives generic functions that adapt to the table size [verify per firmware version].

#### CODESYS and TwinCAT

- Use `ARRAY[*]` as `VAR_IN_OUT` for generic table routines, with `LOWER_BOUND` and `UPPER_BOUND`.
- Enable array bounds checking (for example, a "CheckBounds" function) in development builds [verify per tool].
- Use structure attributes sparingly, and check packing and alignment if the structure is exchanged over a network or fieldbus.

#### Classic Ladder Platforms (Mitsubishi, Omron)

- Tables are word-device ranges (for example, `D100` to `D199`) with a fixed record length. Row `n` begins at `base + n * recordLength`.
- Index registers (`Z`, `IR`) select the row, and block-move instructions copy whole records.
- Document the record layout carefully, because the compiler cannot enforce structure boundaries [verify per series].

---

### Persistence, Recipes, and HMI Integration

| Concern | Guidance |
| --- | --- |
| **Retentive configuration** | Keep configuration (`stCfg`) in a retentive or persistent variable group, separate from runtime state, so a restart restores settings but resets timers and statuses |
| **Recipes** | A recipe is a table of `ST_Recipe` rows. Loading a recipe copies one row into the active configuration |
| **HMI grids** | Most HMI systems bind array of structure members directly to grid columns. Use structure members of simple types for easy binding |
| **Write protection** | Validate every HMI write (range, enable, mode) in the PLC. Do not trust the HMI to keep values in range |
| **Change detection** | Keep a `nConfigVersion` or checksum so cyclic code can detect configuration changes |
| **Import and export** | CSV or database-based recipe transfer should validate row count, field ranges, and structure version before applying |

```pascal
// Validated configuration write from the HMI
// FUNCTION F_SetTravelTime : BOOL    (VAR_INPUT: nRow : UINT; tNew : TIME)
IF nRow < 1 OR nRow > VALVE_COUNT THEN
    F_SetTravelTime := FALSE;
ELSIF tNew < T#500MS OR tNew > T#60S THEN
    F_SetTravelTime := FALSE;
ELSE
    aValves[nRow].stCfg.tTravelTime := tNew;
    F_SetTravelTime := TRUE;
END_IF
```

Changing the layout of a structure used in retentive or persistent memory can invalidate saved data after a download. Plan a structure version member and a migration routine [vendor-specific; test on the target].

---

### Execution Model Considerations

#### Scan Time Cost

A loop over $n$ rows adds time proportional to $n$:

$$T_{loop} = T_{setup} + \sum_{i=1}^{n} T_{row,i}$$

where $T_{row,i}$ is the time to process row $i$ (disabled rows are cheaper). Large tables can contribute noticeably to scan time, and the worst case occurs when all rows are active. Measure the loop on the target controller [Inference; benchmark on target].

#### Slicing Large Tables

When a table is large or its per-row logic is heavy, process a fixed slice each scan:

```pascal
VAR CONSTANT
    ROWS_PER_SCAN : UINT := 20;
    TABLE_SIZE    : UINT := 200;
END_VAR
VAR
    nStart : UINT := 1;
    nEnd   : UINT;
    nIdx   : UINT;
END_VAR

nEnd := MIN(nStart + ROWS_PER_SCAN - 1, TABLE_SIZE);
FOR nIdx := nStart TO nEnd DO
    // process aRows[nIdx]
END_FOR

IF nEnd >= TABLE_SIZE THEN
    nStart := 1;
ELSE
    nStart := nEnd + 1;
END_IF
```

Slicing reduces scan-time peaks but increases the **latency** per row: with 200 rows and 20 rows per scan, each row is serviced every 10 scans. Rows containing timers or edge detectors must tolerate this effective sample interval, because timers advance using real elapsed time while edge detection samples less often. Do not slice time-critical or safety-related rows.

#### Loop Termination

- Use `FOR` loops with constant or bounded limits. Avoid `WHILE` or `REPEAT` loops whose exit depends on external data, because an unmet condition can exceed the watchdog time and fault the controller.
- Do not modify the loop index or the loop bounds inside a `FOR` loop body.
- With unsigned index types, avoid `FOR i := n - 1 TO 0 BY -1` patterns that wrap below zero, and use a signed type for descending loops.

#### Memory

- Arrays of structures are statically allocated, so memory use is $N \times \text{SIZEOF}(\text{row})$. A row containing strings and timers can be large, so keep rows lean and move rarely used text (descriptions, long names) to a separate table.
- Structure padding may add unused bytes. Use `SIZEOF` for any size calculation rather than adding member sizes manually.

#### Multitasking and Data Consistency

- If a table is read in one task and written in another (for example, an HMI or communication task writing configuration while a control task reads it), a reader can observe a half-updated row. Use a handshake (request and acknowledge flags), a double-buffered "staging" row copied atomically where the platform allows, or the platform's synchronization functions.
- Assign each table one owning task for writes.

#### Online Change and Downloads

- Adding or removing members of a structure, or resizing the array, changes memory layout. How the runtime treats existing data and retained values after online change is vendor- and version-specific [Unverified]. Some changes require a full download and a cold or warm restart.
- Initial values in the declaration only apply on download or cold start. They do not overwrite the live value of a variable during online change in many tools [verify per tool].

#### Safety Code

- Safety-rated application code is commonly restricted to a vendor-defined language subset, with limits on arrays, loops, and indirect addressing. Consult the safety manual of the specific controller [Unverified for specific products].

---

### Validation and Defensive Programming

#### Index and Count Validation

```pascal
// Reusable range check
FUNCTION F_IndexValid : BOOL
VAR_INPUT
    nIndex : DINT;
    nLow   : DINT;
    nHigh  : DINT;
END_VAR

F_IndexValid := (nIndex >= nLow) AND (nIndex <= nHigh);
```

Check any index that comes from outside the program (HMI, communication, recipe data) immediately before using it as a subscript. Use `DINT` for the incoming value so that negative inputs are detectable before conversion to an unsigned type.

#### Table Consistency Check at Startup

```pascal
// Validate configuration once after startup or after a recipe load
bTableOk := TRUE;
FOR nIdx := 1 TO VALVE_COUNT DO
    IF aValves[nIdx].stCfg.tTravelTime <= T#0S THEN
        bTableOk := FALSE;
        nBadRow := nIdx;
    END_IF
END_FOR
```

#### Safe Defaults

- Disabled rows must produce safe outputs (for example, de-energized coils).
- A fault in one row should be contained in that row and reported through status members, without stopping the loop for other rows.
- Define the behavior when the table is invalid: refuse to run, run only validated rows, or revert to a known-good default table.

#### Diagnostics

| Technique | Purpose |
| --- | --- |
| Row fault codes | Identify the failing row and reason |
| `nOccurrences` counters | Detect chattering or repeated trips |
| Last-processed-row indicator | Show where a loop stopped during a fault investigation |
| Version and checksum members | Detect corrupted or mismatched configuration |
| Summary counters | Active, faulted, and disabled counts for the HMI |

---

### Testing Table Driven Logic

- **Row-level unit tests:** call the row-processing method with one row and verify the transitions, using constructed input values.
- **Table-level tests:** load a known table, run N scans, and compare each row's status to expected values.
- **Boundary rows:** test the first row, the last row, a disabled row, and an invalid index.
- **Equivalence tests:** run the same generic routine over every row type and confirm identical behavior for identical configuration (rows that differ only in data must behave identically).
- **Regression on data changes:** after editing table data, rerun the table-level tests, because a data edit can break behavior as surely as a code edit.
- **Simulation:** drive `stIO` input members from a simulation routine to exercise timeouts and fault paths without hardware.

```pascal
// Minimal row test: a valve with feedback times out when no limit switch arrives
VAR
    fbTable : FB_ValveTable;
    nScans  : UINT;
    bPass   : BOOL;
END_VAR

fbTable.aValves[1].stCfg.tTravelTime := T#100MS;
fbTable.aValves[1].stIO.bCmdOpen := TRUE;
fbTable.aValves[1].stIO.bFbOpen  := FALSE;        // limit switch never arrives

// Run fbTable() for enough scans to exceed 100 ms, then:
bPass := (fbTable.aValves[1].eState = E_ValveState.Faulted)
     AND (fbTable.aValves[1].nFaultCode = 16#0101);
```

Frameworks such as TcUnit (TwinCAT 3) and the CODESYS Test Manager add-on can automate execution [verify availability for the installed tool version].

---

### Design Guidelines

| Guideline | Rationale |
| --- | --- |
| Use one row type per table, and keep rows homogeneous | The generic routine can treat every row identically |
| Group members by purpose with nested structures | Easier copying, resetting, and HMI binding |
| Keep configuration and runtime state in separate groups | Simplifies persistence and validation |
| Name constants for counts and codes | Avoids magic numbers and lets one edit propagate |
| Use enumerations instead of numeric codes | Compiler checking and readability |
| Keep rows small | Lower memory use and faster copies |
| Do not store addresses in rows unless required | Avoids stale pointers after download |
| Keep hardware mapping separate from generic logic | Reuse across machines |
| Make disabled rows safe and cheap | Spare rows cost almost nothing |
| Document the meaning of each column and unit | The table is data that others must edit safely |

#### When Not to Use a Table

- The items differ fundamentally in behavior, so that the generic routine would become a large `CASE` tangle. Object-oriented design with interfaces may fit better.
- There are only two or three items and no growth is expected.
- The logic is safety-critical and must remain simple enough for independent review, in which case follow the safety manual and the applicable standard.

---

### Common Pitfalls

**Common Pitfalls**

- **Out-of-range index:** an unchecked subscript can fault the controller or corrupt memory. Validate every externally sourced index.
- **Off-by-one array bounds:** arrays declared `[1..12]` have no element `[0]` and no element `[13]`. Match loop limits to the declared bounds, and use constants.
- **Timers in method or function locals:** a `TON` declared in a method's `VAR` block is re-initialized every call and never accumulates time. Keep timers and edge detectors as **row members**.
- **Edge detectors shared across rows:** a single `R_TRIG` used inside a loop sees different inputs on each pass, producing false or missed edges. Give each row its own edge detector.
- **Copying rows that contain timers:** assigning an entire row also copies timer internals. Copy configuration groups instead.
- **Mixing configuration and state in retentive memory:** retaining runtime state can restart a machine into an unsafe or inconsistent condition.
- **Loops that exceed the watchdog:** large tables with heavy per-row logic can exceed the scan limit. Measure and slice.
- **Slicing time-sensitive rows:** processing a row only every N scans increases response time and affects timer and edge behavior.
- **Index drift in parallel arrays:** inserting a value in one array without the others misaligns rows.
- **Unsigned index underflow:** `UINT` subtraction below zero wraps to a large value. Use signed indexes for arithmetic that can go negative.
- **Modifying the loop variable inside `FOR`:** causes undefined or skipped iterations.
- **Structure layout changes after deployment:** can invalidate retained data or require a full download.
- **Concurrent table access across tasks:** HMI or communication writes can be observed mid-update by the control task.
- **Hidden hard-coding:** special-case `IF nIdx = 7 THEN` branches defeat the purpose of the table. If a row needs special behavior, express it as a data column.
- **Stale cross-reference expectations:** indexed access hides which row is touched from search tools. Document and test the index sources.
- **Unvalidated HMI or recipe writes:** out-of-range configuration data can drive the generic logic into fault states.
- **Table size mismatch:** a constant count that differs from the array bound lets a loop run past the end or skip rows. Derive both from one constant where the tool allows.

---

### Best Practices

**Best Practices**

- Define a structure for each row type, with nested groups for configuration, commands, status, and working data.
- Drive loop limits from named constants tied to the array declaration.
- Keep per-row timers, edge detectors, and counters inside the row structure.
- Validate every index that originates outside the program, and validate configuration data at startup and after every load.
- Move per-row logic into a method or function that takes the row as `VAR_IN_OUT`, and keep the loop body thin.
- Keep I/O mapping in dedicated input and output sections around the generic processing.
- Make disabled and spare rows safe, and give each row a status that reports why it is not running.
- Use enumerations for states, modes, and actions, and avoid unnamed numeric codes.
- Separate retentive configuration from non-retentive state, and add a version member when the structure may change.
- Measure worst-case scan time with all rows active, and slice only rows that tolerate the added latency.
- Give each table one owning task for writes, and use handshakes for cross-task updates.
- Test at the row, table, and data-change levels, including boundary rows and invalid indexes.
- Document every column, its unit, its valid range, and who is allowed to change it.
- Confirm initializer syntax, array bounds checking, variable-length array support, and online-change behavior on the actual target tool.

---

**Conclusion**

Table driven logic with arrays of structures replaces repeated, hand-written code with a single generic routine that interprets rows of data. Each structure holds the configuration, commands, status, and working data of one item, and an indexed array turns those structures into a scalable table. The approach fits valve and motor groups, alarm lists, recipes, sequences, and calibration curves, and it keeps changes focused on data rather than logic. Its risks are concentrated in index handling, row-level state retention, scan-time growth, cross-task access, and layout changes after deployment, all of which are manageable with range checks, per-row timers, slicing, handshakes, and versioned structures. Syntax, array limits, initialization, and online-change behavior differ among Siemens, Rockwell, CODESYS, Beckhoff, Mitsubishi, and Omron platforms, so confirm the details in the target engineering environment.

**Related Topics**

- Structures, User-Defined Data Types, and Enumerations
- Variable-Length Arrays and Generic Function Design
- Pointers, References, and Indirect Addressing
- Recipe Management and Batch Parameter Handling
- Alarm Management and Event Logging
- State Machines and Sequencer Design
- Object-Oriented Programming with Methods and Interfaces
- Ring Buffers, Queues, and Data Logging
- HMI and SCADA Data Binding
- Multitasking, Task Ownership, and Data Consistency
- Online Change Behavior and Retentive Data Migration
- Scan Time Analysis and Program Optimization
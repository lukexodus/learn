## Variable Declarations, Scope, and Naming


### Overview

In IEC 61131-3, every variable must be declared before use. A declaration binds an identifier to a **data type**, an optional **initial value**, an optional **physical address**, and a set of **qualifiers** that govern retention and mutability. Where a variable is declared determines its **scope** (which POUs can see it) and its **lifetime** (how long its value persists). A **Program Organization Unit (POU)** is the standard's reusable code container: a Program, Function, or Function Block, each with a declaration part and a body written in any of the five standard languages.

**Key Points**

- Declarations are language-independent: LD, FBD, ST, IL, and SFC bodies all share the same declaration model.
- Scope is controlled by the declaration section (`VAR`, `VAR_INPUT`, `VAR_GLOBAL`, and so on) rather than by block nesting.
- Naming rules are defined by the standard, but vendors commonly add restrictions or extensions. Behavior may vary by product and version.

### Declaration Syntax

The general form of a declaration inside a variable section is:

```iecst
<Identifier> [AT <Address>] : <DataType> [:= <InitialValue>];
```

**Example**

```iecst
VAR
    MotorRun     : BOOL := FALSE;
    SetPoint     : REAL := 75.5;
    CycleTime    : TIME := T#250ms;
    BatchCount   : DINT := 0;
    StartPB      AT %IX0.0 : BOOL;
    ValveCmd     AT %QX1.3 : BOOL;
    Temps        : ARRAY[1..8] OF REAL;
    Message      : STRING[40] := 'READY';
END_VAR
```

**Key Points**

- Multiple identifiers of the same type may share one declaration: `A, B, C : INT;`.
- Variables without an explicit initial value receive the default value of their type (0, FALSE, empty string, `T#0s`), unless the platform is configured otherwise. [Unverified: some runtimes preserve prior values across warm restarts depending on retention settings.]
- The `AT` keyword maps a variable to a direct address; omitting `AT` lets the compiler allocate the storage.

### Elementary Data Types Used in Declarations

| Category | Types | Notes |
| --- | --- | --- |
| Boolean | `BOOL` | TRUE / FALSE |
| Bit strings | `BYTE`, `WORD`, `DWORD`, `LWORD` | 8, 16, 32, 64 bits |
| Signed integers | `SINT`, `INT`, `DINT`, `LINT` | 8, 16, 32, 64 bits |
| Unsigned integers | `USINT`, `UINT`, `UDINT`, `ULINT` | 8, 16, 32, 64 bits |
| Floating point | `REAL`, `LREAL` | 32-bit, 64-bit IEEE 754 |
| Time and date | `TIME`, `DATE`, `TIME_OF_DAY` (`TOD`), `DATE_AND_TIME` (`DT`) | Duration and calendar |
| Characters | `STRING`, `WSTRING`, `CHAR`, `WCHAR` | Single-byte and wide |

Derived types (arrays, structures, enumerations, subranges) are covered by the same declaration syntax, for example:

```iecst
TYPE
    MotorState : (Stopped, Starting, Running, Faulted);
    Percent    : INT (0..100);
    Recipe     : STRUCT
        Name     : STRING[20];
        Temp     : REAL;
        Duration : TIME;
    END_STRUCT;
END_TYPE
```

### Variable Sections

Each section keyword opens a block that closes with `END_VAR`. The section determines direction of data flow and scope.

| Section | Purpose | Passing Mechanism | Valid In |
| --- | --- | --- | --- |
| `VAR` | Internal (local) variables | n/a | Function, FB, Program |
| `VAR_INPUT` | Values supplied by the caller | By value (copy) | Function, FB, Program |
| `VAR_OUTPUT` | Values returned to the caller | By value (copy) | FB, Program (and Functions in Edition 3) |
| `VAR_IN_OUT` | Caller variable read and written by callee | By reference | Function, FB, Program |
| `VAR_TEMP` | Re-initialized on every execution | n/a | FB, Program |
| `VAR_GLOBAL` | Visible across a resource or configuration | n/a | Resource, Configuration (and Programs) |
| `VAR_EXTERNAL` | Import of a declared global | n/a | Program, FB |
| `VAR_ACCESS` | Named path for external communication | n/a | Configuration |
| `VAR_CONFIG` | Instance-specific address or initial value assignment | n/a | Configuration |

**Example: Section Usage in a Function Block**

```iecst
FUNCTION_BLOCK Averager
VAR_INPUT
    Sample   : REAL;
    Enable   : BOOL;
END_VAR
VAR_OUTPUT
    Average  : REAL;
    Ready    : BOOL;
END_VAR
VAR_IN_OUT
    History  : ARRAY[1..10] OF REAL;
END_VAR
VAR
    Index    : INT := 1;
    Filled   : BOOL := FALSE;
END_VAR
VAR_TEMP
    i        : INT;
    sum      : REAL;
END_VAR

IF Enable THEN
    History[Index] := Sample;
    Index := Index + 1;
    IF Index > 10 THEN
        Index := 1;
        Filled := TRUE;
    END_IF;
END_IF;

sum := 0.0;
FOR i := 1 TO 10 DO
    sum := sum + History[i];
END_FOR;

Average := sum / 10.0;
Ready := Filled;
END_FUNCTION_BLOCK
```

**Key Points**

- `VAR_IN_OUT` requires a real variable at the call site. Literals and expressions are not permitted.
- `VAR_TEMP` values are undefined at the start of each call unless explicitly initialized.
- Function `VAR` variables are re-initialized on every call, since functions carry no state.

### Variable Qualifiers

Qualifiers follow the section keyword and modify behavior.

| Qualifier | Effect |
| --- | --- |
| `CONSTANT` | Read-only after initialization |
| `RETAIN` | Value preserved across power cycles or warm restarts |
| `NON_RETAIN` | Value reinitialized on restart |
| `PERSISTENT` | Value preserved across restarts and program downloads (Edition 3) |
| `R_EDGE`, `F_EDGE` | Rising or falling edge detection on a `VAR_INPUT` (Edition 3) |

**Example**

```iecst
VAR CONSTANT
    MaxSpeed    : REAL := 1500.0;
    SampleCount : INT  := 10;
END_VAR

VAR RETAIN
    OperatingHours : UDINT;
    LastRecipeID   : INT;
END_VAR
```

**Key Points**

- Retention is implemented by battery-backed RAM, flash, or vendor-specific persistence, and capacity and behavior vary by product. [Unverified: exact restart semantics of `RETAIN` versus `PERSISTENT` differ across runtimes.]
- Constants may be used in array bounds and other compile-time contexts, enabling maintainable sizing: `ARRAY[1..SampleCount] OF REAL`.

### Direct (Located) Variables

Direct addresses use the format `%<location><size><index>`.

| Prefix | Meaning |
| --- | --- |
| `I` | Input |
| `Q` | Output |
| `M` | Memory |

| Size Letter | Meaning | Example |
| --- | --- | --- |
| `X` | 1 bit | `%IX0.5` |
| `B` | 8-bit byte | `%IB2` |
| `W` | 16-bit word | `%QW10` |
| `D` | 32-bit double word | `%MD20` |
| `L` | 64-bit long word | `%ML8` |

**Best Practice:** assign symbolic names to addresses with `AT`, and confine addressing to the top-level Program or global variable list so that Function Blocks and Functions remain hardware independent.

```iecst
VAR_GLOBAL
    EStop_OK   AT %IX0.0 : BOOL;
    Pump1_Run  AT %QX0.0 : BOOL;
    Tank1_Lvl  AT %IW4   : INT;
END_VAR
```

An incomplete address of the form `%I*` or `%Q*` leaves the exact location to be assigned later in the configuration, which supports reusable programs. [Unverified: support for asterisk-style unlocated addressing varies among vendors.]

### Scope and Lifetime

**Scope Hierarchy**

```mermaid
flowchart TD
    C[CONFIGURATION scope: VAR_GLOBAL visible to all resources] --> R[RESOURCE scope: VAR_GLOBAL visible to programs in that resource]
    R --> P[PROGRAM scope: VAR, VAR_INPUT, VAR_OUTPUT]
    P --> FB[FUNCTION_BLOCK instance scope: per-instance VAR and outputs]
    P --> F[FUNCTION scope: local only, discarded each call]
    FB --> F
```

**Scope Rules**

| Declaration | Visible To | Lifetime |
| --- | --- | --- |
| Local `VAR` in a Function | That Function only | One call |
| Local `VAR` in a Function Block | That FB instance only | As long as the instance exists |
| Local `VAR` in a Program | That Program instance only | As long as the program instance exists |
| `VAR_GLOBAL` at resource level | Programs in that resource that import it via `VAR_EXTERNAL` | Resource lifetime |
| `VAR_GLOBAL` at configuration level | All resources that import it via `VAR_EXTERNAL` | Configuration lifetime |

**Importing Globals**

A global variable is visible inside a POU only after a matching `VAR_EXTERNAL` declaration with the same name and type.

```iecst
VAR_GLOBAL
    SystemMode : INT;
END_VAR

PROGRAM Supervisor
VAR_EXTERNAL
    SystemMode : INT;
END_VAR
VAR
    Local      : INT;
END_VAR

Local := SystemMode + 1;
END_PROGRAM
```

Many commercial environments relax this rule and expose global variable lists to all POUs automatically, without an explicit `VAR_EXTERNAL`. Behavior varies by vendor.

**Instance Data Access**

Members of a function block instance are accessed through dot notation:

```iecst
Pump1.RunCmd
Timer1.ET
Recipes[3].Temp
```

Only `VAR_INPUT` and `VAR_OUTPUT` members are accessible from outside the instance in base IEC 61131-3. Internal `VAR` members are private. Edition 3 access specifiers (`PUBLIC`, `PRIVATE`, `PROTECTED`, `INTERNAL`) refine this model for object-oriented features, and vendor support varies.

**Shadowing**

A local variable that shares a name with a global one hides the global inside that POU. This is legal but error-prone, so avoid it.

### Initialization

| Method | Example | Applies To |
| --- | --- | --- |
| Inline initial value | `Count : INT := 5;` | Any variable |
| Array initializer | `Vals : ARRAY[1..3] OF INT := [10, 20, 30];` | Arrays |
| Repeat notation | `Flags : ARRAY[1..8] OF BOOL := [8(FALSE)];` | Arrays |
| Structure initializer | `R : Recipe := (Name := 'A', Temp := 60.0);` | Structures |
| FB parameter initial values | `T1 : TON := (PT := T#5s);` | FB instances |
| Type default | (omitted) | Any variable |

**Key Points**

- Initialization occurs at cold start and, for non-retained variables, at warm start.
- Never rely on an uninitialized `VAR_TEMP` or on a compiler-specific default. Assign explicitly.

### Naming Rules (Standard)

The standard defines an **identifier** as follows:

- Begins with a letter or underscore.
- Continues with letters, digits, or underscores.
- A single underscore between characters is significant. Two consecutive underscores and a trailing underscore are not permitted.
- **Case-insensitive**: `MotorRun`, `MOTORRUN`, and `motorrun` refer to the same variable.
- Reserved keywords (`IF`, `END_VAR`, `TON`, `INT`, and so on) cannot be used as identifiers.

**Examples**

| Identifier | Valid | Reason |
| --- | --- | --- |
| `Motor_1` | Yes | Letters, digit, single underscore |
| `_Spare` | Yes | Leading underscore allowed |
| `1stPump` | No | Starts with a digit |
| `Pump__A` | No | Consecutive underscores |
| `Pump_` | No | Trailing underscore |
| `Start-Button` | No | Hyphen is not permitted |
| `IF` | No | Reserved keyword |

**Key Points**

- Many vendors accept identifiers the standard forbids (double underscores, non-ASCII letters, leading digits in tags) and reserve additional names. Always check the target platform's rules.
- Because names are case-insensitive, two variables that differ only in case collide.

### Naming Conventions (Recommended Practice)

The standard does not mandate a naming style. The following conventions improve readability and maintenance. They are common industry practice, not requirements.

| Element | Suggested Convention | Example |
| --- | --- | --- |
| Variables | `PascalCase` or `camelCase`, descriptive nouns | `TankLevel`, `pumpSpeed` |
| Booleans | Prefix stating the condition | `IsRunning`, `HasFault`, `bStartCmd` |
| Constants | Upper case with underscores | `MAX_SPEED` |
| Function blocks | Noun describing the device | `MotorCtrl`, `ValveDriver` |
| Instances | Tag-style device identifiers | `Pump_101`, `Valve_V204` |
| Types | Prefix or suffix marking the type | `E_MotorState`, `ST_Recipe` |
| Inputs and outputs | Consistent verb or state wording | `Start`, `Stop`, `RunCmd`, `Faulted` |

**Hungarian-Style Type Prefixes (Optional)**

| Prefix | Type |
| --- | --- |
| `b` / `x` | BOOL |
| `i` | INT |
| `di` | DINT |
| `r` | REAL |
| `t` | TIME |
| `s` | STRING |
| `a` | ARRAY |
| `st` | STRUCT |
| `fb` | Function block instance |

Whether to use type prefixes is debated, as modern editors show types on hover. Pick one style per project and apply it uniformly. [Inference: consistency matters more than the particular convention chosen.]

**Guidelines**

- Use names that describe meaning and, where helpful, engineering units: `FlowRate_Lpm`, `Temp_degC`.
- Avoid abbreviations that are not project-wide standards.
- Avoid single-letter names except for loop indices (`i`, `j`).
- Keep instance names aligned with plant tag names (P&ID, electrical drawings) for traceability.
- Do not encode scope in names unless the platform lacks scope indication (for example, a `g_` prefix for globals).

### Worked Example: Combined Declarations

```iecst
TYPE
    E_PumpState : (Idle, Starting, Running, Faulted);
END_TYPE

VAR_GLOBAL CONSTANT
    MAX_PUMPS : INT := 4;
END_VAR

VAR_GLOBAL RETAIN
    PumpHours : ARRAY[1..4] OF UDINT;
END_VAR

VAR_GLOBAL
    PumpRunCmd  : ARRAY[1..4] OF BOOL;
    PumpRunFbk  : ARRAY[1..4] OF BOOL;
END_VAR

FUNCTION_BLOCK PumpCtrl
VAR_INPUT
    StartReq   : BOOL;
    StopReq    : BOOL;
    RunFbk     : BOOL;
END_VAR
VAR_OUTPUT
    RunCmd     : BOOL;
    State      : E_PumpState := E_PumpState#Idle;
END_VAR
VAR
    StartTmr   : TON;
END_VAR

CASE State OF
    E_PumpState#Idle:
        RunCmd := FALSE;
        IF StartReq THEN State := E_PumpState#Starting; END_IF;

    E_PumpState#Starting:
        RunCmd := TRUE;
        StartTmr(IN := NOT RunFbk, PT := T#5s);
        IF RunFbk THEN
            State := E_PumpState#Running;
        ELSIF StartTmr.Q THEN
            State := E_PumpState#Faulted;
        END_IF;

    E_PumpState#Running:
        IF StopReq OR NOT RunFbk THEN
            RunCmd := FALSE;
            State := E_PumpState#Idle;
        END_IF;

    E_PumpState#Faulted:
        RunCmd := FALSE;
        IF StopReq THEN State := E_PumpState#Idle; END_IF;
END_CASE;
END_FUNCTION_BLOCK

PROGRAM Main
VAR_EXTERNAL
    PumpRunCmd : ARRAY[1..4] OF BOOL;
    PumpRunFbk : ARRAY[1..4] OF BOOL;
END_VAR
VAR
    Pump_101 : PumpCtrl;
    Start_PB AT %IX0.0 : BOOL;
    Stop_PB  AT %IX0.1 : BOOL;
END_VAR

Pump_101(StartReq := Start_PB, StopReq := Stop_PB, RunFbk := PumpRunFbk[1]);
PumpRunCmd[1] := Pump_101.RunCmd;
END_PROGRAM
```

**Output**

Pressing `Start_PB` moves `Pump_101` from `Idle` to `Starting` and asserts `RunCmd`. If feedback arrives within 5 s the state becomes `Running`. Otherwise it becomes `Faulted` until `Stop_PB` resets it. Enumerated value qualification (`E_PumpState#Idle`) is Edition 3 syntax, and older tools may accept the bare enumerator name only. [Unverified: qualified enumeration syntax support varies by vendor.]

### Common Pitfalls

- Writing to the same output variable from multiple POUs or rungs, where the last write in the scan wins and debugging becomes difficult.
- Assuming local variables in a Function persist between calls. They do not.
- Passing a literal to a `VAR_IN_OUT` parameter, which is not permitted.
- Depending on default initialization of `VAR_TEMP`.
- Marking too many variables `RETAIN`, which exhausts retentive memory and can leave stale values after a fault.
- Naming collisions caused by case-insensitivity or by local variables that shadow globals.
- Placing direct addresses (`%IX`, `%QX`) inside reusable Function Blocks, which ties them to specific hardware.
- Using magic numbers instead of `CONSTANT` declarations.
- Assuming that array indices start at 0. IEC 61131-3 arrays use explicit bounds you declare.

**Conclusion**

Variable declarations in IEC 61131-3 combine type, section, qualifier, and optional address information to define what data a POU owns, receives, returns, or shares. Scope follows from the declaration section, with globals exposed through `VAR_GLOBAL` and `VAR_EXTERNAL`, and lifetime follows from the owning POU or instance. Disciplined naming, minimal use of globals and direct addresses, explicit initialization, and careful use of retention produce PLC code that is portable, readable, and maintainable.

**Related Topics**

- Elementary and derived data types in depth (structures, enumerations, subranges, arrays)
- Global variable lists and namespaces
- Direct addressing and I/O mapping strategies
- Retentive memory management and power-cycle behavior
- Formal versus non-formal parameter passing
- Type conversion and implicit versus explicit casting
- Pointers, references, and `REF_TO` in Edition 3
- Naming standards such as PLCopen coding guidelines
- Vendor mapping of tags and data blocks (Siemens DB, Rockwell tags, CODESYS GVLs)
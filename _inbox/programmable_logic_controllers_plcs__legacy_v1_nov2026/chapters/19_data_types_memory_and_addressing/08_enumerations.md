## Enumerations

### Overview

An **enumeration** (enumerated data type) is a user-defined data type whose variables can hold only one value from a fixed, named list of identifiers called **enumerators** (or enumeration members). Instead of storing an anonymous number such as `2` and relying on a comment to explain it, the program stores a symbolic name such as `Running`.

In a PLC, enumerations typically represent:

- Machine and process states (Idle, Starting, Running, Faulted)
- Operating modes (Manual, Auto, Semi-Auto, Maintenance)
- Command codes and sequence step identifiers
- Device types, axis identifiers, recipe selectors, and alarm categories

Under IEC 61131-3, enumerations are one of the **derived data types**, alongside structures, arrays, and subranges. Internally, an enumeration is stored as an integer. The type system adds name-based readability and compile-time protection.

**Key Points**

- An enumeration restricts a variable to a closed set of named constants.
- Each enumerator maps to an integer value, assigned automatically (0, 1, 2, ...) or explicitly.
- The storage size is determined by the base integer type, which may be fixed or implementation-dependent.
- Enumerations improve readability, maintainability, and compile-time error detection compared with raw integers.
- Support and syntax vary significantly between PLC vendors and software versions.

---

### Why Use Enumerations

| Approach | Readability | Type Safety | Compiler Checks | Typical Risk |
| --- | --- | --- | --- | --- |
| Raw `INT` with magic numbers | Poor | None | None | Wrong or undocumented numbers |
| `INT` with named constants | Good | None | Name checks only | Any `INT` value can be assigned |
| Multiple `BOOL` flags | Moderate | None | None | Illegal flag combinations (two states true at once) |
| **Enumeration** | **Excellent** | **Strong (implementation-dependent)** | **Type and value checks** | Out-of-range values from external sources |

Compared with a set of mutually exclusive `BOOL` flags, an enumeration cannot represent an impossible combination such as `bRunning` and `bFaulted` being TRUE simultaneously, because only one value exists at a time.

---

### Declaration Syntax (IEC 61131-3)

#### Basic Enumerated Type

```iecst
TYPE E_TrafficLight :
(
    Red,
    Yellow,
    Green
);
END_TYPE
```

Unless values are assigned, enumerators receive consecutive integers starting at 0, in declaration order:

| Enumerator | Implicit Value |
| --- | --- |
| `Red` | 0 |
| `Yellow` | 1 |
| `Green` | 2 |

#### Enumerated Type with Default Initial Value

```iecst
TYPE E_TrafficLight :
(
    Red,
    Yellow,
    Green
) := Red;
END_TYPE
```

The `:= Red` clause makes `Red` the initial value for every variable of this type that has no explicit initialization. If no default is given, the initial value is typically the first enumerator, though this depends on the implementation.

#### Enumerated Type with Explicit Values

```iecst
TYPE E_ConveyorState :
(
    Idle     := 0,
    Starting := 10,
    Running  := 20,
    Stopping := 30,
    Fault    := 90
);
END_TYPE
```

Explicit values leave room to insert new states later without renumbering, and they let the numbers match an external protocol or HMI specification.

#### Enumerated Type with Explicit Base Type

Later editions of IEC 61131-3 and several vendor implementations allow the underlying integer type to be chosen:

```iecst
TYPE E_AlarmClass : UINT
(
    None     := 0,
    Warning  := 1,
    Alarm    := 2,
    Critical := 3
) := None;
END_TYPE
```

Exact syntax for the base type differs between tools (for example, some place the base type after the closing parenthesis). Check your vendor's documentation.

#### Inline (Anonymous) Enumeration

A variable can be declared directly with an enumerated specification and no separate `TYPE`:

```iecst
VAR
    eMode : (Manual, Auto, Maintenance) := Manual;
END_VAR
```

This is discouraged for anything beyond a purely local variable. The type cannot be reused, passed to function blocks, or compared with other variables of the same logical type.

---

### Referencing Enumerators

Enumerator names live in a scope that, by default, may collide with other identifiers. Two enumerations that both define `Idle` can create ambiguity.

| Style | Example | Notes |
| --- | --- | --- |
| Unqualified | `eState := Running;` | Legal in the standard, but ambiguous if another type defines `Running` |
| Qualified (IEC 61131-3 Ed. 3 typed literal) | `eState := E_ConveyorState#Running;` | Explicit and unambiguous |
| Qualified (dot notation, CODESYS-family) | `eState := E_ConveyorState.Running;` | Common in CODESYS, TwinCAT, and derived environments |

**Best practice:** always use the qualified form where the tool supports it. It removes name collisions and tells the reader which enumeration is in use.

---

### Memory Representation

An enumeration variable occupies the same memory as its base integer type. The enumerators are compile-time constants and use no runtime memory.



```
(svg_diagram) Enumeration Mapping to Memory
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="monospace" font-size="13">
<title>(svg_diagram) Enumeration Mapping to Memory</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" stroke="#999999" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold">(svg_diagram) E_ConveyorState : UINT</text>

<text x="40" y="52" font-weight="bold">Enumerator</text>

<text x="230" y="52" font-weight="bold">Value</text>

<text x="330" y="52" font-weight="bold">16-bit word (UINT)</text>

<rect x="30" y="62" width="150" height="26" fill="#e8f0fe" stroke="#333333" />
<text x="40" y="80">Idle</text>
<text x="235" y="80">0</text>
<rect x="320" y="62" width="290" height="26" fill="#f5f5f5" stroke="#333333" />
<text x="330" y="80">0000 0000 0000 0000</text>
<rect x="30" y="94" width="150" height="26" fill="#e8f0fe" stroke="#333333" />
<text x="40" y="112">Starting</text>
<text x="235" y="112">10</text>
<rect x="320" y="94" width="290" height="26" fill="#f5f5f5" stroke="#333333" />
<text x="330" y="112">0000 0000 0000 1010</text>
<rect x="30" y="126" width="150" height="26" fill="#e8f0fe" stroke="#333333" />
<text x="40" y="144">Running</text>
<text x="235" y="144">20</text>
<rect x="320" y="126" width="290" height="26" fill="#f5f5f5" stroke="#333333" />
<text x="330" y="144">0000 0000 0001 0100</text>
<rect x="30" y="158" width="150" height="26" fill="#e8f0fe" stroke="#333333" />
<text x="40" y="176">Stopping</text>
<text x="235" y="176">30</text>
<rect x="320" y="158" width="290" height="26" fill="#f5f5f5" stroke="#333333" />
<text x="330" y="176">0000 0000 0001 1110</text>
<rect x="30" y="190" width="150" height="26" fill="#fde8e8" stroke="#333333" />
<text x="40" y="208">Fault</text>
<text x="235" y="208">90</text>
<rect x="320" y="190" width="290" height="26" fill="#f5f5f5" stroke="#333333" />
<text x="330" y="208">0000 0000 0101 1010</text>

<text x="30" y="248">Names exist only at compile time.</text>

<text x="30" y="268">At runtime, only the integer value is stored,</text>

<text x="30" y="286">and a value such as 55 can still appear if written externally.</text>

</svg>

#### Minimum Bit Width

For an enumeration with $n$ distinct values numbered consecutively from 0, the minimum number of bits needed is:

$$b = \lceil \log_2 n \rceil$$

For example, 5 enumerators need $\lceil \log_2 5 \rceil = 3$ bits. Most PLC runtimes do not pack enumerations at the bit level. They allocate a whole `BYTE`, `INT`, or `DINT`.

#### Storage Size by Platform

| Platform Behavior | Typical Size | Notes |
| --- | --- | --- |
| CODESYS-based runtimes | 2 bytes (`INT`) by default | Base type can be overridden, e.g. `BYTE`, `UINT`, `DINT` |
| Beckhoff TwinCAT 3 | 2 bytes by default | Base type specifiable; attributes control behavior |
| Other vendors | Varies | [Inference] Often 1, 2, or 4 bytes depending on compiler and target |

Behavior may vary by vendor, firmware, and software version. Always verify with the target's documentation, particularly when exchanging data with other devices.

#### Structure Alignment

When an enumeration is a member of a structure, it occupies the size of its base type and is subject to the structure's alignment and padding rules. A 1-byte enumeration followed by a 4-byte `DINT` may produce padding bytes on some targets. This matters when the structure is mapped to a communication buffer.

---

### Basic Operations

| Operation | Example | Description |
| --- | --- | --- |
| Assignment | `eMode := E_Mode.Auto;` | Assign a named value |
| Equality | `IF eMode = E_Mode.Auto THEN` | Compare with an enumerator |
| Inequality | `IF eMode <> E_Mode.Manual THEN` | Negated comparison |
| Selection | `CASE eMode OF ... END_CASE` | Branch on the current value |
| Pass as parameter | `fbMotor(eCmd := E_Cmd.Start);` | Typed input to FBs and functions |
| Conversion to integer | `iRaw := eMode;` or `iRaw := E_Mode_TO_INT(eMode);` | Syntax and implicit-conversion rules are vendor-dependent |
| Conversion from integer | `eMode := INT_TO_E_Mode(iRaw);` | Often needs an explicit cast or conversion; vendor-dependent |

Relational ordering (`<`, `>`) on enumerators is not guaranteed to be meaningful or permitted across all implementations. Prefer equality tests and `CASE`. If ordering is required, document that logic depends on the numeric assignment.

---

### Practical Example: Conveyor State Machine

**Example**

Type declaration:

```iecst
TYPE E_ConveyorState :
(
    Idle     := 0,
    Starting := 10,
    Running  := 20,
    Stopping := 30,
    Fault    := 90
) UINT := Idle;
END_TYPE
```

Function block:

```iecst
FUNCTION_BLOCK FB_Conveyor
VAR_INPUT
    bStart      : BOOL;
    bStop       : BOOL;
    bAtSpeed    : BOOL;   // feedback from drive
    bFaultInput : BOOL;
    bReset      : BOOL;
END_VAR
VAR_OUTPUT
    eState : E_ConveyorState := E_ConveyorState.Idle;
    bMotor : BOOL;
END_VAR
VAR
    tStartTimeout : TON;
    tStopDelay    : TON;
END_VAR

// Global fault override
IF bFaultInput AND (eState <> E_ConveyorState.Fault) THEN
    eState := E_ConveyorState.Fault;
END_IF

CASE eState OF
    E_ConveyorState.Idle:
        bMotor := FALSE;
        IF bStart THEN
            eState := E_ConveyorState.Starting;
        END_IF

    E_ConveyorState.Starting:
        bMotor := TRUE;
        tStartTimeout(IN := TRUE, PT := T#5S);
        IF bAtSpeed THEN
            tStartTimeout(IN := FALSE);
            eState := E_ConveyorState.Running;
        ELSIF tStartTimeout.Q THEN
            tStartTimeout(IN := FALSE);
            eState := E_ConveyorState.Fault;
        END_IF

    E_ConveyorState.Running:
        bMotor := TRUE;
        IF bStop THEN
            eState := E_ConveyorState.Stopping;
        END_IF

    E_ConveyorState.Stopping:
        bMotor := FALSE;
        tStopDelay(IN := TRUE, PT := T#2S);
        IF tStopDelay.Q THEN
            tStopDelay(IN := FALSE);
            eState := E_ConveyorState.Idle;
        END_IF

    E_ConveyorState.Fault:
        bMotor := FALSE;
        IF bReset AND NOT bFaultInput THEN
            eState := E_ConveyorState.Idle;
        END_IF

    ELSE
        // Unexpected value (corruption, bad external write)
        bMotor := FALSE;
        eState := E_ConveyorState.Fault;
END_CASE
```

The `ELSE` branch is a defensive handler for values outside the declared set. It matters for any variable that can be written from outside the program.

**Output**

A representative trace for the sequence Start, At-Speed, Stop:

| Scan Event | `bStart` | `bAtSpeed` | `bStop` | `eState` | `bMotor` |
| --- | --- | --- | --- | --- | --- |
| Power-up | FALSE | FALSE | FALSE | Idle | FALSE |
| Operator presses Start | TRUE | FALSE | FALSE | Starting | TRUE |
| Drive reaches speed | FALSE | TRUE | FALSE | Running | TRUE |
| Operator presses Stop | FALSE | TRUE | TRUE | Stopping | FALSE |
| Stop delay (2 s) elapses | FALSE | FALSE | FALSE | Idle | FALSE |

Exact timing and scan behavior depend on the PLC cycle time and runtime configuration.

#### State Transition Diagram

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Starting : bStart
    Starting --> Running : bAtSpeed
    Starting --> Fault : start timeout
    Running --> Stopping : bStop
    Stopping --> Idle : stop delay elapsed
    Idle --> Fault : bFaultInput
    Starting --> Fault : bFaultInput
    Running --> Fault : bFaultInput
    Stopping --> Fault : bFaultInput
    Fault --> Idle : bReset and no fault
```

---

### Using Enumerations in Other Contexts

#### Function Parameters and Return Values

```iecst
FUNCTION F_ModeText : STRING(20)
VAR_INPUT
    eMode : E_Mode;
END_VAR

CASE eMode OF
    E_Mode.Manual:      F_ModeText := 'Manual';
    E_Mode.Auto:        F_ModeText := 'Automatic';
    E_Mode.Maintenance: F_ModeText := 'Maintenance';
    ELSE                F_ModeText := 'Unknown';
END_CASE
```

Typed parameters force callers to pass a valid enumerator. The compiler rejects a call such as `F_ModeText(eMode := 7)` in strict-typing environments (behavior varies).

#### Enumerations in Structures

```iecst
TYPE ST_Axis :
STRUCT
    sName  : STRING(20);
    eState : E_AxisState;
    rPos   : REAL;
    rVel   : REAL;
END_STRUCT
END_TYPE
```

#### Enumerations as Array Indices

Some environments allow an enumeration (or its integer range) to define array bounds, which gives self-documenting indexing:

```iecst
VAR
    arrAxisPos : ARRAY[0..2] OF REAL;  // index by E_Axis value
END_VAR

arrAxisPos[E_Axis.Y] := 125.5;   // legal if E_Axis.Y is a constant integer-compatible value
```

Whether an enumerator may be used directly as an array index or bound is implementation-dependent. When unsupported, convert explicitly to an integer first.

#### Enumerations with Function Block Commands

```iecst
TYPE E_ValveCmd :
(
    NoCmd := 0,
    Open  := 1,
    Close := 2,
    Stop  := 3
) UINT;
END_TYPE
```

A single command input replaces separate `bOpen`, `bClose`, and `bStop` inputs, and it eliminates the "both pressed at once" ambiguity.

---

### Vendor and Platform Support

Support differs considerably. The table below is a general orientation; verify against your exact software version.

| Platform | Native Enumerations | Notes |
| --- | --- | --- |
| CODESYS and derivatives (many OEM branded runtimes) | Yes | Dot-qualified names, base-type override, attributes such as `qualified_only` and `strict` |
| Beckhoff TwinCAT 3 | Yes | CODESYS-style syntax with additional attributes (for example `to_string`) |
| Omron Sysmac Studio | Yes | Enumerated data types declared in the data type editor |
| Mitsubishi (GX Works3, structured projects) | Yes | Enumerated types available in user-defined data types |
| Rockwell Studio 5000 Logix Designer | Not natively [Unverified for newest versions] | Commonly emulated with `DINT` tags and constants, or with Add-On Instructions that wrap a numeric state |
| Siemens TIA Portal (S7-1200/1500) | Not as a general PLC data type [Unverified for newest versions] | Commonly emulated with `INT` and constants from tag tables, or `CASE` over numeric constants |

#### Emulating Enumerations Where Unsupported

When the platform has no enumeration type, achieve the same effect with:

1. A named integer type (`INT`, `DINT`) for the variable.
2. A set of named constants for each value (for example `STATE_IDLE = 0`).
3. A naming convention that groups related constants (`ConvState_Idle`, `ConvState_Running`).
4. A validation routine that rejects out-of-range values.

```iecst
// Emulation example (generic Structured Text)
VAR CONSTANT
    CONV_IDLE     : INT := 0;
    CONV_STARTING : INT := 10;
    CONV_RUNNING  : INT := 20;
    CONV_FAULT    : INT := 90;
END_VAR
VAR
    iConvState : INT := CONV_IDLE;
END_VAR

CASE iConvState OF
    CONV_IDLE:     // ...
    CONV_STARTING: // ...
    CONV_RUNNING:  // ...
    CONV_FAULT:    // ...
END_CASE
```

This provides readability but no type safety. Any integer can still be assigned to `iConvState`.

---

### Attributes and Compiler Controls (CODESYS-Family Environments)

These pragmas are specific to CODESYS-based tools and may not exist on other platforms. Their behavior may vary by version.

| Attribute | Effect |
| --- | --- |
| `{attribute 'qualified_only'}` | Requires the enumeration name when referencing enumerators (`E_State.Idle`, not `Idle`) |
| `{attribute 'strict'}` | Disallows implicit assignment of integers or other enumerations; permits only valid enumerators |
| `{attribute 'to_string'}` | Enables conversion of an enumeration value to its name text (TwinCAT; availability varies) |

```iecst
{attribute 'qualified_only'}
{attribute 'strict'}
TYPE E_Mode :
(
    Manual := 0,
    Auto   := 1
) UINT;
END_TYPE
```

---

### Interfacing with External Systems

An enumeration is an integer on the wire. HMI, SCADA, OPC UA, fieldbus, and database systems usually see only the number, not the names.

#### Design Rules

1. **Keep numeric values stable.** Once a value is published to an HMI, recipe database, or another controller, do not change it.
2. **Never reorder or delete enumerators** in released code. Append new ones, or retire an enumerator by keeping its slot reserved.
3. **Document the mapping.** Provide an HMI text list or lookup table that mirrors the PLC definition.
4. **Validate incoming values.** Any write from outside the program (HMI, OPC UA, Modbus, recipe load) can store a number not in the enumeration.

#### Validating a Raw Value

```iecst
FUNCTION F_IsValidState : BOOL
VAR_INPUT
    uRaw : UINT;
END_VAR

CASE uRaw OF
    0, 10, 20, 30, 90: F_IsValidState := TRUE;
    ELSE               F_IsValidState := FALSE;
END_CASE
```

Applying a validated value:

```iecst
IF F_IsValidState(uRawFromHmi) THEN
    eState := UINT_TO_E_ConveyorState(uRawFromHmi);  // conversion name is vendor-dependent
ELSE
    nRejectedWrites := nRejectedWrites + 1;
END_IF
```

---

### Design Guidelines

**Naming**

- Prefix type names with `E_` (for example `E_ConveyorState`).
- Prefix variables with `e` (for example `eState`) where Hungarian-style conventions are used.
- Use PascalCase for enumerators and keep names meaningful, not numeric (`Running`, not `State3`).
- Avoid redundant prefixes on enumerators when qualified access is enforced.

**Structure**

- Give every enumeration a defined default, ideally a safe or neutral value such as `Idle`, `None`, or `Unknown`.
- Reserve value `0` for "not set / invalid / none" when the variable may be uninitialized, retained, or received from outside.
- Leave gaps between values (0, 10, 20, ...) in sequences that may evolve.
- Keep each enumeration to a single concept; do not mix states and commands in one type.

**Robustness**

- Always provide an `ELSE` branch in `CASE` statements that handles unexpected values safely.
- Place safety-relevant outputs in a safe state in the default branch.
- Do not rely on enumeration ordering for logic unless explicitly documented.
- For retentive (`RETAIN` / `PERSISTENT`) enumerations, validate the restored value at startup, because a program change may have altered the valid set.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Reordering or inserting enumerators in the middle of a released type | Implicit values shift; HMI, recipes, and retained data become wrong | Use explicit values and append only |
| Same enumerator name in two types, unqualified use | Ambiguity or compile error | Use qualified references or `qualified_only` |
| Assuming size is always 2 bytes | Communication-buffer mismatches | Specify the base type explicitly; verify the target |
| No handling of invalid values | Machine stalls or undefined behavior after corrupt writes | `ELSE` branch plus validation function |
| Treating enumerations as bit flags | Combined values (`A OR B`) are invalid enumerators | Use `BYTE`/`WORD` bit masks or a `STRUCT` of `BOOL` for flag sets |
| Using enumerations in persistent data without versioning | Misinterpretation after a program update | Version the structure and validate on load |
| Direct integer assignment bypassing type checks | Illegal values enter the variable | Enable strict mode where available |

---

### Enumeration vs Related Constructs

| Construct | Holds | Use When |
| --- | --- | --- |
| Enumeration | One of a fixed set of named values | Mutually exclusive states, modes, commands |
| Subrange (`INT(0..100)`) | Any integer in a numeric range | A continuous bounded number |
| Bit flags (`WORD` with masks) | Any combination of independent on/off options | Several options can be active simultaneously |
| Structure of `BOOL` | Independent flags with names | Status words with separate meanings |
| Named constants | Single fixed values | Limits, setpoints, magic numbers without a type |

---

### Testing and Diagnostics

- **Online monitoring:** in tools with native enumerations, the variable is usually displayed by name (`Running`) alongside the numeric value, which speeds up troubleshooting.
- **Forcing and writing values:** the programming tool may let you pick an enumerator from a list. Writing a raw number outside the set may be accepted or rejected depending on the tool.
- **Unit tests:** exercise every enumerator in each `CASE`, plus at least one out-of-range value where the platform permits creating one.
- **Transition coverage:** for state machines, verify every legal transition and confirm that illegal inputs do not cause transitions.

**Conclusion**

Enumerations give PLC programs a type-checked vocabulary for states, modes, and commands. They replace magic numbers and mutually exclusive `BOOL` flags with self-documenting names, make `CASE`-based state machines readable, and reduce the chance of invalid combinations. Because they are stored as plain integers, the numeric mapping, storage size, and handling of out-of-range values must still be managed with care, especially where data crosses to HMIs, other controllers, or retentive memory. Where a platform lacks native enumerations, named integer constants plus validation provide a workable approximation.

**Related Topics**

- Derived data types: structures (`STRUCT`), arrays, and subranges
- User-defined data types (UDTs) and type libraries
- `CASE` statement and state machine design patterns in Structured Text and SFC
- Data type conversion functions and implicit versus explicit casting
- Bit-level access, bit masks, and flag word design
- `RETAIN` and `PERSISTENT` variables and data validation after download
- HMI text lists and OPC UA enumeration mapping
- Naming conventions and coding standards (for example PLCopen guidelines)
- Alarm and event classification schemes
- Unit testing PLC code with state coverage
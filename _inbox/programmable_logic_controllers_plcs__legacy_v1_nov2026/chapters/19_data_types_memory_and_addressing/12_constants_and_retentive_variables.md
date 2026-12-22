## Constants and Retentive Variables


### Overview

A **constant** is a named value that is fixed at compile time and cannot be changed by program logic while the controller runs. A **retentive variable** is a variable whose value is preserved across certain controller events, most commonly power loss, a switch from RUN to STOP, or a restart, instead of being reset to its initial value.

The two concepts address different needs:

- Constants remove "magic numbers" from logic, centralize fixed parameters, and let the compiler reject accidental writes.
- Retentive variables keep process knowledge, such as production counts, recipe selections, calibration values, and machine state, alive through interruptions.

Both are declared through variable qualifiers or attributes in IEC 61131-3 and through vendor-specific mechanisms elsewhere.

**Key Points**

- A constant has no writable storage from the program's perspective. Attempts to assign to it are normally compile errors.
- Retention is a property of how a variable's memory is treated at restart. It is not a data type.
- IEC 61131-3 defines the `CONSTANT` and `RETAIN` qualifiers. `NON_RETAIN` is also defined. Many vendors add `PERSISTENT` or equivalent for values that survive program download.
- Retentive memory is a limited resource. It may be battery-backed RAM, NVRAM, or flash, with different capacity and wear characteristics depending on the hardware.
- Exact qualifier names, restart semantics, and capacity limits vary by vendor, firmware, and software version. Verify against the target platform's documentation.

---

### Constants

#### Definition and Purpose

A constant binds a name to a value that the program cannot modify at runtime. Typical uses:

| Use | Example |
| --- | --- |
| Physical limits | Maximum tank level, maximum motor speed |
| Scaling factors | Raw counts of an analog input range (for example 27648 on some Siemens analog modules) |
| Timing parameters | Debounce time, timeout duration |
| Array bounds | Number of axes, number of recipe slots |
| Enumerated codes and status values | Alarm class codes, command codes |
| Mathematical values | $\pi$, unit conversion factors |

#### Constants Versus Literals

A **literal** is a value written directly in code (`27648`, `T#5S`, `3.14159`). A **constant** gives that value a name.

| Property | Literal | Named Constant |
| --- | --- | --- |
| Meaning visible to reader | No | Yes |
| Single point of change | No (every occurrence must be edited) | Yes |
| Type checking | Inferred from form | Explicit declared type |
| Risk of typing inconsistencies | High | Low |
| Typical recommendation | Acceptable for 0, 1, TRUE, FALSE | Use for any value with domain meaning |

Replacing a literal such as `T#5S` in six places with `c_StartTimeout` allows one edit to change all six.

#### Declaration in IEC 61131-3

The `CONSTANT` qualifier follows the variable class keyword.

```iecst
VAR_GLOBAL CONSTANT
    c_MaxLevel_mm   : REAL := 2500.0;
    c_NumConveyors  : INT  := 8;
    c_StartTimeout  : TIME := T#5S;
    c_AnalogFullScale : INT := 27648;
END_VAR
```

Local constants can be declared inside a program or function block:

```iecst
FUNCTION_BLOCK FB_Tank
VAR CONSTANT
    c_HighLimit : REAL := 95.0;
    c_LowLimit  : REAL := 5.0;
END_VAR
VAR_INPUT
    rLevel : REAL;
END_VAR
VAR_OUTPUT
    bHighAlarm : BOOL;
    bLowAlarm  : BOOL;
END_VAR

bHighAlarm := rLevel > c_HighLimit;
bLowAlarm  := rLevel < c_LowLimit;
END_FUNCTION_BLOCK
```

A constant must be given an initial value at declaration. Assigning to `c_HighLimit` inside logic produces a compile error in compliant tools.

#### Constant Expressions

Many compilers allow constants to be defined from other constants, evaluated at compile time.

```iecst
VAR_GLOBAL CONSTANT
    c_NumAxes     : INT := 4;
    c_BufferSize  : INT := c_NumAxes * 16;
    c_ScaleSpan   : REAL := c_EngMax - c_EngMin;
END_VAR
```

Support for expressions, and the allowed operators, depends on the compiler. [Inference] Constants used as array bounds generally must resolve at compile time, so simple arithmetic on other constants is typically accepted while function calls are not.

#### Constants as Array Bounds

```iecst
VAR_GLOBAL CONSTANT
    c_NumConveyors : INT := 8;
END_VAR

VAR_GLOBAL
    Conveyors : ARRAY[1..c_NumConveyors] OF ST_Conveyor;
END_VAR
```

Changing the constant resizes the array. Check that any retained or exposed data using the array is revalidated after such a change.

#### Constant Types in Other Platforms

| Platform | Constant Mechanism | Notes |
| --- | --- | --- |
| IEC 61131-3 | `CONSTANT` qualifier on a variable class | Standard definition |
| CODESYS / TwinCAT | `VAR_GLOBAL CONSTANT`, `VAR CONSTANT`; global constant lists | Constants can be used in array bounds and type definitions |
| Rockwell Studio 5000 Logix Designer | Tags flagged with the **Constant** property | The tag value cannot be changed by logic; external access may also be restricted. Behavior of constant tags in HMI or messaging depends on version |
| Siemens TIA Portal | User constants in the tag table, and constants in block interfaces (`Constant` section) | Constants may be defined at tag-table or block level |
| Mitsubishi GX Works3 | Constant labels (a label class), and device constants such as `K10` (decimal) and `H1F` (hexadecimal) | `K` and `H` are numeric literal notations |
| Omron Sysmac Studio | Variables with the Constant attribute | Value is fixed at compile time |

Where a platform has no constant type, the equivalent is a read-only variable that is initialized once and never written by logic. The compiler cannot enforce this, so a code review or write-protection by naming convention is needed.

#### Numeric Literal Notation

Constants are often written using typed literals.

| Form | Example | Meaning |
| --- | --- | --- |
| Decimal | `255` | Decimal 255 |
| Based (hex) | `16#FF` | Hexadecimal FF = 255 |
| Based (binary) | `2#1111_1111` | Binary 11111111 = 255 |
| Based (octal) | `8#377` | Octal 377 = 255 |
| Real | `3.14`, `1.0E3` | Floating point |
| Typed literal | `INT#5`, `REAL#1.5` | Explicit type |
| Time | `T#2S500MS` | Duration |
| Date and time | `D#2025-01-31`, `TOD#14:30:00` | Calendar values |
| String | `'RUN'` | Character string |

Vendor-specific notations (such as `16#FF` versus `0xFF` or `H00FF`) vary. Verify accepted forms in the target tool.

#### Benefits of Constants

- Eliminate duplicated values and the inconsistencies that follow.
- Give the compiler information to optimize and to detect writes.
- Make intent visible (`c_MaxSpeed_rpm` instead of `1800`).
- Support safer maintenance: a limit changes in one place.

#### Limitations of Constants

- Changing a constant normally requires recompilation and download. Values that operators or engineers must adjust at runtime belong in setpoint variables, not constants.
- Constants do not exist as live data in some platforms. [Inference] Where the compiler substitutes the value inline, an online watch of the constant may show a fixed value that matches the source, not a memory location.
- Overuse for values that really are configurable produces rigid programs.

---

### Retentive Variables

#### Definition

A retentive variable retains its value across a defined class of restart events. Without retention, a variable returns to its initial value (or zero) at restart.

#### Why Retention Matters

| Data | Reason to Retain |
| --- | --- |
| Production or part counters | Totals should not reset when power is cycled |
| Operating hours, cycle counts | Maintenance scheduling depends on accumulated values |
| Recipe selection and setpoints | Machine should resume with last-used parameters |
| Calibration and offset values | Re-entering calibration after every power loss is impractical |
| Machine state and sequence step | Allows a controlled resume after interruption |
| Position values for incremental feedback devices | Without absolute encoders, position is lost at power-down |

#### Non-Retentive by Default

Most variables are non-retentive by default. On cold start they take their declared initial values. Retention must be requested explicitly.

---

### Restart Types and Retention

Controller restarts are classified differently by standard and vendor. The following are general descriptions.

| Restart Type | General Meaning | Effect on Variables |
| --- | --- | --- |
| Cold start | Complete reinitialization | Retentive and non-retentive variables are reset to initial values |
| Warm start | Restart that preserves retentive memory | `RETAIN` variables keep values; non-retentive variables reset |
| Hot start | Resume from the exact point of interruption, without reinitialization | All variable values continue (platform-dependent) |
| Download of changed program | New code loaded | Non-persistent variables reinitialize; persistent variables may keep values if their declaration is unchanged |
| RUN to STOP to RUN | Mode change | Depends on platform. Many controllers keep all memory on STOP and reinitialize on a defined restart |

```mermaid
flowchart TD
    A[Restart event] --> B{Type}
    B -- Cold start / reset all --> C[All variables set to initial values]
    B -- Warm start / power cycle --> D{Variable qualifier}
    D -- RETAIN --> E[Value kept]
    D -- NON_RETAIN or default --> F[Reset to initial value]
    B -- Program download --> G{PERSISTENT and declaration unchanged?}
    G -- Yes --> E
    G -- No --> F
    B -- Hot start / resume --> H[Values continue as before]
```

The exact classification, and which events preserve which memory, depends on the controller. Rockwell controllers, for example, do not use the IEC cold/warm terminology and treat tag values as preserved across power cycles by default, relying on explicit initialization logic or tag properties. Check the platform documentation.

---

### Declaration of Retentive Variables

#### IEC 61131-3 `RETAIN` Qualifier

```iecst
VAR_GLOBAL RETAIN
    g_dProductionTotal : DINT;
    g_rCalibOffset     : REAL := 0.0;
    g_eLastRecipe      : INT := 1;
END_VAR
```

```iecst
FUNCTION_BLOCK FB_BatchCounter
VAR RETAIN
    dBatchCount : DINT;
END_VAR
VAR
    bCountPulse : BOOL;
END_VAR
```

#### `NON_RETAIN` Qualifier

`NON_RETAIN` explicitly marks a variable as non-retentive. It is useful for overriding a default in tools or blocks where retention would otherwise apply.

```iecst
VAR NON_RETAIN
    tTemp : TON;
END_VAR
```

#### `PERSISTENT` Qualifier (Vendor Extension)

Many CODESYS-based tools define `PERSISTENT` (sometimes with `RETAIN PERSISTENT` or a persistent variable list). Persistent variables are intended to survive a program download or online change that would normally reinitialize memory.

```iecst
VAR_GLOBAL PERSISTENT RETAIN
    g_dOperatingHours : DINT;
END_VAR
```

Persistence is subject to conditions. Changing the type, size, or position of persistent variables in a new download can lose or corrupt their values. Behavior is tool-specific and may vary by version.

#### Retention Methods by Platform

| Platform | Mechanism | Notes |
| --- | --- | --- |
| IEC 61131-3 | `RETAIN` and `NON_RETAIN` qualifiers | Defined by the standard |
| CODESYS / TwinCAT | `RETAIN`, `PERSISTENT`, persistent variable list | Retentive memory area size is hardware-dependent; persistence across download has conditions |
| Rockwell Studio 5000 | Tag values generally preserved across power cycles; initial values applied on download or via logic; selective reset via instructions or first-scan logic | The retention model differs from the IEC one. Verify tag behavior for the specific controller and firmware |
| Siemens TIA Portal S7-1200/1500 | "Retain" checkbox per variable in data blocks and tag tables; retentive memory area size set per CPU | Retain is set on tag or block member. Optimized blocks allow per-variable retain; standard blocks may set retain for the whole block. Capacity depends on CPU |
| Siemens classic S7-300/400 | Retentive ranges configured for markers, timers, counters, and data blocks (non-retain vs retain attribute on DB) | Ranges defined in hardware configuration |
| Mitsubishi | Latched device ranges (for example latch relays `L`, latched data registers) configured in parameters | Range of retentive devices is set in the CPU parameters |
| Omron Sysmac Studio | `Retain` attribute on variables | Retained variable memory limit applies per CPU |

#### Retentive Memory Hardware

| Backing Technology | Characteristics |
| --- | --- |
| Battery-backed SRAM | Fast, effectively unlimited write cycles; depends on battery health |
| FRAM / MRAM | Non-volatile, fast, high endurance |
| Flash / EEPROM | Non-volatile without battery, but limited write endurance and slower writes |
| Supercapacitor or capacitor-assisted copy to flash | Writes data to flash on power-fail detection; relies on sufficient hold-up energy |

Do not assume write endurance is unlimited. Writing frequently changing values into flash-backed retentive storage on every scan can wear it out, depending on how the platform handles the write. Consult the vendor's guidance on write frequency.

---

### Practical Example: Retained Production Counter With Constant Limits

**Example**

A packaging machine counts finished boxes. The total must survive power loss. A maintenance threshold is a constant, and a reset command is required to clear the count.

Declarations:

```iecst
VAR_GLOBAL CONSTANT
    c_MaintenanceInterval : DINT := 100000;
    c_MaxCount            : DINT := 2000000000;
END_VAR

VAR_GLOBAL RETAIN
    g_dBoxTotal           : DINT;
    g_dBoxSinceService    : DINT;
END_VAR
```

Function block:

```iecst
FUNCTION_BLOCK FB_BoxCounter
VAR_INPUT
    bBoxDetected  : BOOL;
    bResetService : BOOL;
END_VAR
VAR_OUTPUT
    bServiceDue   : BOOL;
END_VAR
VAR
    rtBox   : R_TRIG;
    rtReset : R_TRIG;
END_VAR

rtBox(CLK := bBoxDetected);
rtReset(CLK := bResetService);

IF rtBox.Q THEN
    IF g_dBoxTotal < c_MaxCount THEN
        g_dBoxTotal := g_dBoxTotal + 1;
    END_IF
    g_dBoxSinceService := g_dBoxSinceService + 1;
END_IF

IF rtReset.Q THEN
    g_dBoxSinceService := 0;
END_IF

bServiceDue := g_dBoxSinceService >= c_MaintenanceInterval;
END_FUNCTION_BLOCK
```

**Output**

| Event | `g_dBoxTotal` | `g_dBoxSinceService` | `bServiceDue` |
| --- | --- | --- | --- |
| Initial commissioning | 0 | 0 | FALSE |
| 99,999 boxes counted | 99,999 | 99,999 | FALSE |
| One more box | 100,000 | 100,000 | TRUE |
| Power cycle (warm start) | 100,000 | 100,000 | TRUE (recalculated) |
| Service done, reset pressed | 100,000 | 0 | FALSE |
| Cold start / reset all | 0 | 0 | FALSE |

The edge detectors `rtBox` and `rtReset` are non-retentive instance variables. After a power cycle they restart in a known state. Actual behavior after restart depends on the platform's restart type and the `RETAIN` implementation.

---

### Initialization Versus Retention

A declared initial value and retention interact in a specific way.

| Scenario | Result |
| --- | --- |
| Non-retentive variable with initial value `5` | Value is `5` after cold start, warm start, and download |
| Retentive variable with initial value `5` | Value is `5` on first download or cold start; the last stored value after a warm start |
| Retentive variable changed by the program, then download | Behavior depends on the platform and on whether the declaration is unchanged |
| Persistent variable after download with unchanged declaration | Typically keeps its value |
| Persistent variable after download with changed type or size | Value may be lost or reset |

```iecst
VAR_GLOBAL RETAIN
    g_nRecipe : INT := 1;     // 1 only on first start or cold start
END_VAR
```

A retained value has no meaning until the controller has stored one. A new installation therefore starts with the declared initial value. Programs should not assume that the retained value is valid.

---

### Validating Retained Data at Startup

Retained values can be wrong. Causes include battery failure, a program change that moved memory, a corrupted memory area, a hardware swap, or a value written by an earlier program version.

Typical validation checks:

| Check | Example |
| --- | --- |
| Range check | Recipe number between 1 and `c_NumRecipes` |
| Checksum or CRC | A stored checksum over a retained structure, compared at startup |
| Version stamp | A retained structure version that must match the program's expected version |
| Plausibility | Counters not larger than limits; negative values where not allowed |

```iecst
VAR_GLOBAL CONSTANT
    c_NumRecipes     : INT := 10;
    c_DataVersion    : UINT := 3;
END_VAR

VAR_GLOBAL RETAIN
    g_nRecipe        : INT := 1;
    g_uStoredVersion : UINT;
END_VAR

PROGRAM Startup
VAR
    bFirstScan : BOOL := TRUE;
END_VAR

IF bFirstScan THEN
    bFirstScan := FALSE;

    IF g_uStoredVersion <> c_DataVersion THEN
        // retained data from an unknown program version: reinitialize
        g_nRecipe        := 1;
        g_uStoredVersion := c_DataVersion;
    ELSIF (g_nRecipe < 1) OR (g_nRecipe > c_NumRecipes) THEN
        g_nRecipe := 1;
    END_IF
END_IF
END_PROGRAM
```

`bFirstScan` here is a non-retentive variable that is `TRUE` after each start. Some platforms provide a system first-scan flag or a startup organization block (for example, a startup OB) for this purpose.

---

### Retention of Different Data Elements

| Element | Retention Considerations |
| --- | --- |
| Basic types (`BOOL`, `INT`, `REAL`, ...) | Fully supported on most platforms |
| Structures and arrays | Retention is applied to the whole structure or to individual members, depending on platform |
| Function block instances | Retention of the instance applies to its variables; behavior of internal timers and counters may vary |
| Timers (`TON`, `TOF`, `TP`) | Retention may preserve the accumulated time on some platforms, but the elapsed-time source can be affected by power-off duration. [Inference] Restoring a running timer's value after a long outage may not reflect real elapsed time. Verify behavior and consider designing without retained timers |
| Counters | Commonly retained when counting production |
| Strings | Supported, but they occupy more memory; account for capacity |
| Pointers and references | [Inference] Do not retain pointers, since a retained address may be invalid after a restart or download |
| Outputs (`%Q`) | Physical outputs are generally cleared or set to a configured state on restart, regardless of the retained value of a bound variable. Check module and CPU settings |

#### Memory Consumption

Retentive memory is limited by hardware. A project can exceed it, producing a compile or download error, or silent exclusion of variables depending on the platform.

$$S_{retain} = \sum_{i=1}^{n} s_i + S_{overhead}$$

where $s_i$ is the size of each retained element, including padding and string capacity, and $S_{overhead}$ represents system and alignment overhead. Compare $S_{retain}$ with the controller's documented retentive capacity.

---

### Constants Versus Retentive Variables Versus Normal Variables

| Property | Constant | Normal Variable | Retentive Variable |
| --- | --- | --- | --- |
| Writable by logic | No | Yes | Yes |
| Value fixed at compile time | Yes | No | No |
| Reset at warm start | Not applicable | Yes (to initial value) | No (keeps value) |
| Reset at cold start | Not applicable | Yes | Yes |
| Survives download | Defined by the new program | No | Only if persistent and unchanged, per platform |
| Memory area | Often inlined by the compiler or program memory | Standard data memory | Retentive data memory (limited) |
| Typical use | Limits, scaling, sizes | Working data | Counters, recipes, calibration |



```
(svg_diagram) Value Lifetime Across Restart Events
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" font-family="monospace" font-size="12">
<title>(svg_diagram) Value Lifetime Across Restart Events</title>
<rect x="0" y="0" width="720" height="320" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold">(svg_diagram) Value Lifetime Across Restart Events</text>

<text x="20" y="62" font-weight="bold">Variable kind</text>

<text x="210" y="62" font-weight="bold">Warm start</text>

<text x="340" y="62" font-weight="bold">Cold start</text>

<text x="470" y="62" font-weight="bold">Download</text>

<text x="600" y="62" font-weight="bold">Writable</text>

<rect x="10" y="74" width="700" height="44" fill="#e8f0fe" stroke="#333333" />
<text x="20" y="100">Constant</text>
<text x="210" y="100">fixed</text>
<text x="340" y="100">fixed</text>
<text x="470" y="100">new value</text>
<text x="600" y="100">no</text>
<rect x="10" y="124" width="700" height="44" fill="#fde8e8" stroke="#333333" />
<text x="20" y="150">Normal variable</text>
<text x="210" y="150">reset</text>
<text x="340" y="150">reset</text>
<text x="470" y="150">reset</text>
<text x="600" y="150">yes</text>
<rect x="10" y="174" width="700" height="44" fill="#e8fee8" stroke="#333333" />
<text x="20" y="200">RETAIN variable</text>
<text x="210" y="200">kept</text>
<text x="340" y="200">reset</text>
<text x="470" y="200">reset (usually)</text>
<text x="600" y="200">yes</text>
<rect x="10" y="224" width="700" height="44" fill="#fff3e0" stroke="#333333" />
<text x="20" y="250">PERSISTENT variable</text>
<text x="210" y="250">kept</text>
<text x="340" y="250">reset (usually)</text>
<text x="470" y="250">kept if unchanged</text>
<text x="600" y="250">yes</text>

<text x="20" y="296">General pattern only. Exact behavior varies by vendor, firmware, and version.</text>

</svg>

---

### Design Guidance

#### Choosing Between Constant, Setpoint, and Retained Variable

```mermaid
flowchart TD
    A[Value needed by logic] --> B{Changes at runtime?}
    B -- No --> C[Use a named constant]
    B -- Yes --> D{Must survive restart?}
    D -- No --> E[Normal variable]
    D -- Yes --> F{Must survive program download?}
    F -- No --> G[RETAIN variable]
    F -- Yes --> H[PERSISTENT or external storage, per platform]
    G --> I[Add startup validation]
    H --> I
```

| Question | Guidance |
| --- | --- |
| Does an operator or engineer need to change it without recompiling? | Use a variable (setpoint), not a constant |
| Would losing it at power-off cause a process, quality, or compliance problem? | Retain it |
| Would restoring a stale value be dangerous? | Do not retain it, or validate it and require an operator action before use |
| Is it derived from other values? | Recompute it at startup instead of retaining it |

#### Which Values Should Not Be Retained

- Commands and requests (start, jog, reset) that could cause unexpected motion when power returns
- Output demands and enable bits for hazardous equipment
- Communication handshakes and one-shot edge flags
- Timer elapsed values tied to real-time conditions (see the timer note above)
- Temporary and intermediate calculation results
- Anything that must be re-evaluated against current field conditions at start-up

Restoring an "auto run" command after a power outage can start a machine unexpectedly. Use explicit restart conditions, permissives, and operator acknowledgment. Follow applicable safety standards and the machine's risk assessment.

#### Saving Retained Data Outside the Controller

For critical data, do not rely only on retentive memory.

| Method | Description |
| --- | --- |
| Backup to storage | Write retained structures to a memory card, SD card, or internal file system, where supported |
| Upload to SCADA or database | Periodic synchronization of totals and recipes |
| Redundant copies | Store a primary and a backup copy with checksums and select the valid one at startup |
| Version-controlled recipe files | Keep authoritative recipes in an external repository |

Write frequency matters when saving to flash-based storage. Save on events (recipe change, shift end, shutdown detection) rather than cyclically.

---

### Naming and Documentation

| Element | Convention Example |
| --- | --- |
| Constant | `c_` prefix or upper case: `c_MaxLevel_mm`, `MAX_LEVEL_MM` |
| Constant with unit | Include the unit in the name: `c_StartTimeout_s`, `c_MaxSpeed_rpm` |
| Retentive variable | `ret_` prefix, `_Ret` suffix, or a dedicated retentive list name: `g_dBoxTotal` in a `Retain` list |
| Retentive group | A dedicated global list or structure, for example `GVL_Retain` or `ST_RetainData` |

Document each retained variable with its purpose, valid range, units, initial value, and the conditions under which it is reset. Keep retained variables grouped in one place so the retentive memory budget and the startup validation logic are easy to review.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using a literal in many places instead of a constant | Inconsistent edits, hidden values | Define a named constant |
| Making a runtime-adjustable value a constant | Value cannot be changed without a download | Use a setpoint variable |
| Assuming `RETAIN` survives program download | Values reset after download | Use `PERSISTENT` or an external backup, and verify per platform |
| Changing a retained structure's layout and downloading | Corrupted or reset retained data | Version the structure; migrate or reinitialize explicitly |
| Retaining too much | Exceeding retentive memory limits, slower backup | Retain only what is necessary; budget retentive memory |
| Frequently writing flash-backed retentive data | Premature memory wear | Reduce write frequency; use storage designed for frequent writes |
| Not validating retained values | Invalid data (from battery loss or layout change) used by control logic | Range, checksum, and version checks at startup |
| Retaining commands, enables, or latched motion requests | Unexpected startup of equipment | Do not retain; require explicit restart actions |
| Retaining pointers or references | Invalid addresses after restart or download | Rebuild references at startup |
| Assuming initial values apply on every start for retentive variables | Value differs from the declared initial value after warm start | Understand initialization versus retention; reset explicitly when needed |
| Relying on retained timers for real-time elapsed duration | Timer does not reflect the time power was off | Use real-time clock timestamps for long-duration logic |
| Letting a battery expire unnoticed | Retained data lost at power-off | Monitor the battery status bit and alarm on low battery |
| Assuming all platforms use the same restart terms | Wrong expectations on non-IEC platforms | Read the controller's restart and memory-reset documentation |
| Treating an Allen-Bradley-style controller as having IEC `RETAIN` semantics | Incorrect initialization assumptions | Use the platform's own tag-initialization approach |

---

### Testing and Commissioning

- **Power-cycle test:** change retained values, remove power, restore power, and confirm each value. Repeat with the CPU in different modes where relevant.
- **Cold-start test:** trigger a memory reset and confirm that values return to their initial values.
- **Download test:** perform a download with unchanged and with modified declarations and record the resulting values.
- **Corruption test:** where possible, simulate invalid retained data (for example, an out-of-range recipe number) and confirm that validation handles it.
- **Battery or backup test:** confirm that low-battery diagnostics reach the alarm system.
- **Capacity check:** review the controller's memory report to verify that retentive memory use is within limits and has spare room.
- **Constant review:** use cross-reference or search tools to confirm that no code duplicates a constant's value as a literal.

**Conclusion**

Constants and retentive variables address two complementary needs. Constants give fixed, meaningful names to values that must not change at runtime, which improves readability, enables compiler protection, and centralizes change. Retentive variables preserve selected process knowledge through power loss and restarts, but they consume limited memory, depend on hardware backing, and may hold stale or invalid values. Sound practice is to use constants for every domain-meaningful fixed value, retain only the data that must survive, validate retained data at startup, avoid retaining anything that could cause unsafe or unexpected behavior on restart, and confirm the exact restart and download semantics for the specific controller and software version.

**Related Topics**

- IEC 61131-3 variable qualifiers: `CONSTANT`, `RETAIN`, `NON_RETAIN`, `PERSISTENT`
- Global and local variables: scope and lifetime
- Cold, warm, and hot restart behavior and startup organization blocks
- Battery-backed memory, FRAM, and flash memory endurance
- Recipe management and data backup strategies
- Structures, arrays, and user-defined types with retention
- Numeric literal notation and typed literals
- First-scan logic and initialization patterns
- Data integrity checks: checksums, CRCs, and version stamps
- Real-time clock use for elapsed-time tracking across power loss
- Safe restart design and machine restart permissives
- Memory configuration and capacity planning for PLC projects
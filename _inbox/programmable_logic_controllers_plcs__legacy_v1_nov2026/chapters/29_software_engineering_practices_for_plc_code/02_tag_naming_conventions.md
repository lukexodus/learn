## Tag Naming Conventions

### Overview

A **tag** is a named memory location, I/O reference, or data structure member that a PLC program reads or writes. A **tag naming convention** is a documented set of rules governing how those names are composed: which characters, which casing, which segments, in which order, and with which abbreviations.

PLC projects commonly contain thousands to hundreds of thousands of tags. Programs are maintained for 15 to 30 years, usually by people who did not write them, so a name is the primary way an engineer learns what a signal is, where it lives, and how it may be used.

**Key Points**

- A tag name should be understandable without opening the declaration, the comment, or the electrical drawing.
- A convention only has value if it is written down, consistently applied, and enforceable in review.
- Names are shared across PLC code, HMI/SCADA, historians, alarm systems, OPC UA servers, and documentation. A rename can ripple across all of them.
- Platform limits (length, character set, case sensitivity) are hard constraints. Convention rules must fit inside them.
- Behavior and limits vary by vendor, software version, and firmware. Confirm each limit against your platform's documentation before standardizing.

### Why Naming Conventions Matter

| Concern | Effect of a good convention | Effect of no convention |
| --- | --- | --- |
| Troubleshooting | The signal's meaning is clear from the name during online monitoring | Technicians trace wires and drawings to learn what `Bit_47` is |
| Searching | Cross-reference and find-in-project return predictable results | Names are inconsistent, so searches miss related tags |
| Onboarding | New engineers learn one pattern | Each author's style must be learned separately |
| HMI/SCADA binding | Tag paths are generated or bulk-imported with scripts | Every binding is manual and error-prone |
| Alarm management | Alarm tags map cleanly to alarm identifiers | Alarm lists are inconsistent and hard to rationalize |
| Version control | Diffs and merges are readable | Renames and style churn create noisy diffs |
| Code reuse | Library blocks expose predictable interfaces | Each reuse requires re-mapping and re-reading |
| Safety/quality audits | Reviewers can verify intent from names | Intent must be reconstructed |

### Platform Constraints

Naming rules start with what the programming environment permits.

| Platform | Typical maximum name length | Character rules | Case behavior |
| --- | --- | --- | --- |
| IEC 61131-3 (standard) | Implementation-defined | Letters, digits, underscore. Starts with a letter or underscore. The standard disallows multiple consecutive underscores | Case-insensitive identifiers |
| Rockwell Logix 5000 / Studio 5000 | 40 characters per tag or member name | Letters, digits, underscore. Starts with a letter or underscore. No consecutive or trailing underscores | Not case-sensitive; case is preserved for display |
| Siemens TIA Portal | Up to 128 characters (version-dependent) | Broader set accepted, including spaces. Avoid spaces and special characters regardless | Version-dependent |
| CODESYS / TwinCAT | Implementation-defined (TwinCAT is commonly cited at 255) | IEC rules, often relaxed in practice | Case-insensitive |
| Address-based legacy (for example SLC 500, PLC-5) | Address format is fixed, such as `N7:0` or `B3:1/0` | The address is the identifier; symbols and descriptions are layered on top | Not applicable |

**Reserved words:** IEC 61131-3 keywords (`AND`, `OR`, `NOT`, `MOD`, `IF`, `THEN`, `END_IF`, `EN`, `ENO`, and so on) and platform-specific instruction names must not be used as tag names.

**Length budgeting.** For a name built from $n$ segments joined by single underscores, the total length is:

$$L_{name} = \sum_{i=1}^{n} L_i + (n-1)$$

For a platform limit of 40 characters, require $L_{name} \leq 40$. A name with segments of length 3, 6, 5, and 2 totals $3 + 6 + 5 + 2 + 3 = 19$ characters, which leaves headroom. Reserve headroom at design time, because longer names appear later (for example `HiHi` or `Fb` qualifiers).

### Core Principles

1. **Be consistent.** One pattern, one casing style, one abbreviation list for the whole project and, ideally, the whole organization.
2. **Name the thing, not the address.** Hardware changes; function does not.
3. **Be unambiguous.** A reader should not need to guess whether `Level` is a measurement, a setpoint, or a status.
4. **Order segments from general to specific.** This makes alphabetical sorting group related tags.
5. **Keep names as short as clarity allows.** Prefer a standard abbreviation over a truncated word.
6. **Use ASCII only.** Non-ASCII characters can break exports, drivers, OPC UA clients, and scripts.
7. **Do not encode mutable information.** Rack, slot, panel, wire number, and project phase belong in metadata, not names.
8. **Describe polarity positively.** Boolean tags describe the TRUE condition in affirmative terms.
9. **Put supporting data in the right place.** Descriptions, engineering units, alarm text, and drawing references belong in properties and documentation, not crammed into the name.

### Anatomy of a Tag Name

A typical hierarchical name has these segments, ordered general to specific:

`<Area>_<Equipment><Index>_<Function>_<Qualifier>`

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" role="img" aria-label="Tag name anatomy">
<title>Tag Name Anatomy (svg_diagram)</title>
<rect x="0" y="0" width="760" height="250" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1f2937">Tag Name Anatomy (svg_diagram)</text>
<rect x="20" y="50" width="150" height="60" rx="6" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<rect x="215" y="50" width="170" height="60" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<rect x="430" y="50" width="150" height="60" rx="6" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<rect x="625" y="50" width="115" height="60" rx="6" fill="#fce7f3" stroke="#be185d" stroke-width="2" />
<text x="95" y="87" text-anchor="middle" font-family="Courier New, monospace" font-size="22" fill="#111827">Mix</text>
<text x="300" y="87" text-anchor="middle" font-family="Courier New, monospace" font-size="22" fill="#111827">Pump01</text>
<text x="505" y="87" text-anchor="middle" font-family="Courier New, monospace" font-size="22" fill="#111827">Speed</text>
<text x="682" y="87" text-anchor="middle" font-family="Courier New, monospace" font-size="22" fill="#111827">SP</text>
<text x="192" y="87" text-anchor="middle" font-family="Courier New, monospace" font-size="26" fill="#111827">_</text>
<text x="407" y="87" text-anchor="middle" font-family="Courier New, monospace" font-size="26" fill="#111827">_</text>
<text x="602" y="87" text-anchor="middle" font-family="Courier New, monospace" font-size="26" fill="#111827">_</text>
<text x="95" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1f2937">Process area</text>
<text x="300" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1f2937">Equipment type + instance</text>
<text x="505" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1f2937">Signal function</text>
<text x="682" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1f2937">Role / qualifier</text>
<line x1="20" y1="170" x2="740" y2="170" stroke="#9ca3af" stroke-width="1" stroke-dasharray="4 4" />
<text x="380" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1f2937">Reads as: Mixing area, pump 01, speed, setpoint</text>
<text x="380" y="224" text-anchor="middle" font-family="Courier New, monospace" font-size="14" fill="#374151">Length = 3 + 6 + 5 + 2 + 3 separators = 19 characters</text>
</svg>

#### Segment Definitions

| Segment | Purpose | Examples |
| --- | --- | --- |
| Area / unit | Plant location or process grouping | `Mix`, `Fill`, `Pack`, `Utl` |
| Equipment + index | Equipment type with a zero-padded instance number | `Pump01`, `Conv12`, `Vlv003` |
| Function | The signal or behavior | `Speed`, `Level`, `Run`, `Pos` |
| Qualifier | The role of the value | `SP`, `PV`, `Cmd`, `Sts`, `Fb`, `Hi` |

Zero-pad indexes (`Pump01`, not `Pump1`) so names sort correctly and have a stable length.

#### Construction Workflow

```mermaid
flowchart TD
    A["New signal or object needed"] --> B{"Physical I/O point?"}
    B -- Yes --> C["Create raw I/O tag with DI_/DO_/AI_/AO_ prefix"]
    C --> D["Map to logical tag via alias or mapping routine"]
    B -- No --> E{"Part of a repeated equipment type?"}
    E -- Yes --> F["Use UDT member: Instance.Group.Member"]
    E -- No --> G["Build name: Area_Equipment_Function_Qualifier"]
    D --> H["Check length, charset, reserved words"]
    F --> H
    G --> H
    H --> I{"Passes lint and review?"}
    I -- Yes --> J["Add description and units, then commit"]
    I -- No --> A
```

### Casing Styles

| Style | Example | Strengths | Weaknesses |
| --- | --- | --- | --- |
| PascalCase | `MixerSpeed` | Compact, common in IEC environments | Word boundaries are lost in long names |
| camelCase | `mixerSpeed` | Familiar to software developers | Case-insensitive platforms may not preserve it |
| snake_case | `mixer_speed` | Very readable | Longer; underscores consume the length budget |
| Pascal_Snake (segmented) | `Mix_Pump01_Speed_SP` | Segment boundaries are explicit; ideal for hierarchical names | Needs discipline to keep segments short |
| UPPER_SNAKE | `MIX_PUMP01_SPEED_SP` | Highly visible; common for constants | Harder to read in long names |

A common practice is **segmented Pascal_Snake** for hierarchical tags, `UPPER_SNAKE` for constants, and PascalCase for type and block names. Because several platforms are case-insensitive, never rely on case alone to distinguish two tags (`Pump01` versus `PUMP01` must not coexist).

### Data Type and Scope Prefixes

Some teams encode the data type or scope in the name. This is a debated practice, so choose deliberately.

**Data type prefixes (optional).**

| Prefix | Type | Example |
| --- | --- | --- |
| `b` / `x` | BOOL | `bRunning` |
| `n` / `i` | INT / DINT family | `nCount` |
| `r` / `f` | REAL / LREAL | `rTemperature` |
| `s` | STRING | `sRecipeName` |
| `t` | TIME | `tDelay` |
| `st` | STRUCT | `stMotorData` |
| `fb` | FB instance | `fbMotor01` |
| `a` | ARRAY | `aTemps` |

- **Argument for:** the type is visible at every point of use, including printouts and monitoring tables.
- **Argument against:** modern editors show types on hover, and the prefix becomes wrong if the type changes (for example `iCount` changed from `INT` to `DINT`).
- If you adopt type prefixes, apply them everywhere or nowhere.

**Scope prefixes (common in block interfaces).**

| Prefix | Meaning | Example |
| --- | --- | --- |
| `i_` | Input parameter | `i_Cmd_Run` |
| `o_` | Output parameter | `o_Sts_Running` |
| `io_` | In/out parameter | `io_Data` |
| `s_` | Static (retained instance) variable | `s_Tmr_Delay` |
| `t_` | Temporary variable | `t_Calc` |
| `c_` | Constant | `c_MaxSpeed` |
| `g_` | Global | `g_SystemMode` |

Scope prefixes tell the reader whether a value is an interface item, internal state, or a global, which is useful when the same name could otherwise be read as either.

### Standard Suffixes and Qualifiers

| Suffix | Meaning | Example |
| --- | --- | --- |
| `Cmd` | Command from an operator, sequence, or higher level | `Fill_Vlv01_Open_Cmd` |
| `Sts` | Status reported by the equipment logic | `Fill_Vlv01_Open_Sts` |
| `Fb` | Physical feedback from a device (limit switch, contactor aux) | `Fill_Vlv01_Open_Fb` |
| `Cfg` | Configuration parameter | `Mix_Pump01_RampUp_Cfg` |
| `SP` | Setpoint | `Mix_Tank01_Level_SP` |
| `PV` | Process value | `Mix_Tank01_Level_PV` |
| `Out` | Controller output | `Mix_Tank01_Level_Out` |
| `Hi`, `HiHi`, `Lo`, `LoLo` | Alarm or limit thresholds | `Mix_Tank01_Level_HiHi` |
| `Alm` | Alarm bit | `Mix_Tank01_Level_HiHi_Alm` |
| `Rise` / `Fall` / `OS` | One-shot edge pulse | `Pack_Sensor01_Detect_Rise` |
| `Tmr`, `Cnt` | Timer or counter | `Fill_Seq_Step_Tmr` |
| `ms`, `s`, `degC`, `bar`, `Pct` | Engineering units | `Mix_Pump01_Timeout_ms` |

**Command versus feedback.** Separating `Cmd` (what the program asks for), `Fb` (what the field device reports), and `Sts` (the logic's interpretation) prevents a very common confusion: assuming a commanded output equals the actual device state. It also makes mismatch detection (a feedback-timeout fault) straightforward.

### Boolean Naming

- Use affirmative, state-like names: `IsRunning`, `HasFault`, `CanStart`, `Ready`.
- Avoid negative names such as `NotReady` or `NoFault`. Combining them with `NOT` in logic creates double negatives.
- Name the TRUE condition. For a normally closed (NC) emergency stop circuit, the signal is TRUE when the circuit is healthy, so prefer `EStop_Healthy` or `EStop_Ok` over the ambiguous `EStop`.
- Keep wiring polarity out of the name. The physical contact type (NO or NC) belongs in the I/O list and the I/O mapping routine, where it is converted into a logical meaning.

| Poor | Better | Reason |
| --- | --- | --- |
| `EStop` | `EStop_Healthy` | TRUE and FALSE meanings are explicit |
| `NotReady` | `Ready` | Avoids double negatives |
| `Flag1` | `Fill_Seq_Complete` | Describes meaning |
| `PB_NC_Stop` | `Stop_PB_Released` | Describes logical state rather than wiring |

### Physical I/O Versus Logical Tags

Raw I/O tags follow the hardware, while logical tags follow the process. Keep a thin, explicit mapping layer between them.

**Refresher: alias tag.** In Logix-family controllers, an alias tag is a second name that points at the same memory as a base tag, for example a descriptive name for a module point. Other platforms achieve the same effect with symbolic names bound to I/O addresses or with a mapping routine.

| Layer | Example name | Notes |
| --- | --- | --- |
| Raw input | `DI_Rack1_Slot3_Ch05` (or the platform's module path) | Follows hardware; changes if hardware moves |
| Logical alias | `Fill_Vlv01_Open_Fb` | Follows function; stays stable |
| Raw output | `DO_Rack1_Slot5_Ch02` | Follows hardware |
| Logical output | `Fill_Vlv01_Open_Cmd` | Follows function |

Rules for I/O naming:

- Map I/O in one place (one routine or one tag table). Do not scatter direct hardware references through the logic.
- Document the rack, slot, channel, terminal, and cable or wire number in the I/O list and tag description.
- Use a `DI_`, `DO_`, `AI_`, `AO_` prefix for raw tags so they are immediately recognizable and sort together.
- Never use a hardware address as the only name (`I0_5`, `Local_3_I_Data_2`). It carries no meaning and becomes wrong when hardware is rearranged.

### Hierarchical Naming and Industry Models

**Refresher: ISA-88 (IEC 61512) physical model.** A standard hierarchy of enterprise, site, area, process cell, unit, equipment module, and control module, used to organize batch and continuous process control.

**Refresher: ISA-95 (IEC 62264) equipment hierarchy.** A similar hierarchy used to integrate control systems with manufacturing operations systems.

Segment names can mirror whichever model the site uses:

| Level | Example segment | Tag fragment |
| --- | --- | --- |
| Area | Mixing | `Mix` |
| Process cell / line | Line 2 | `L02` |
| Unit | Tank 01 | `Tank01` |
| Equipment module | Agitator | `Agit01` |
| Control module | Speed control | `Speed` |

Resulting name: `Mix_L02_Tank01_Agit01_Speed_SP`. Count the length before standardizing the full path, since deep hierarchies exhaust a 40-character limit quickly. When the full path is too long for the PLC, carry the upper levels in the controller or program name and the HMI/SCADA folder structure, and keep only the lower levels in the tag itself.

### Instrument Tags (ISA-5.1)

**Refresher: ISA-5.1.** The instrumentation symbols and identification standard. An instrument tag combines a **first letter** (measured or initiating variable) with one or more **succeeding letters** (function) and a loop number.

| First letter | Variable | Succeeding letters | Function |
| --- | --- | --- | --- |
| `F` | Flow | `I` | Indicate |
| `L` | Level | `C` | Control |
| `P` | Pressure | `T` | Transmit |
| `T` | Temperature | `S` | Switch |
| `A` | Analysis | `A` | Alarm |
| `W` | Weight/force | `V` | Valve/damper (final element) |

Examples: `LT-101` (level transmitter, loop 101), `FIC-205` (flow indicating controller, loop 205), `PSV-310` (pressure safety valve, loop 310).

Many sites reuse the P&ID instrument tag in the PLC name so the program, drawings, and field labels all match, for example `LT101_PV`, `FIC205_SP`. Hyphens are not allowed in most PLC identifiers, so replace them with underscores or remove them, and apply that substitution identically everywhere. Match the P&ID loop numbers exactly; do not renumber them in the PLC.

### Naming Programs, Blocks, Types, and Instances

| Object | Convention | Example |
| --- | --- | --- |
| Program / task | Noun phrase, area-based | `Prog_Mixing`, `Task_Fast` |
| Function block (FB) | `FB_` + noun | `FB_Motor`, `FB_PidLoop` |
| Function (FC) | `FC_` + verb phrase | `FC_ScaleAnalog` |
| Add-On Instruction (Logix) | `AOI_` + noun | `AOI_Valve2Pos` |
| User-defined type (UDT) / struct | `UDT_` + noun | `UDT_Motor` |
| Enumeration | `ENUM_` or `E_` + noun | `E_MachineState` |
| Global data block (Siemens) | `DB_` + noun | `DB_Recipe` |
| Instance of a block | Hierarchical equipment name | `Mix_Pump01` |
| Routine | Verb or topic phrase | `R_IoMapping`, `R_Alarms` |
| Constants | `c_` or UPPER_SNAKE | `MAX_BATCH_COUNT` |
| Enumeration members | Prefix with the type | `State_Idle`, `State_Running` |

Instances should be named after the **equipment** they represent, not the block they came from. `Mix_Pump01 : FB_Motor` is preferable to `FB_Motor_1`.

### Structured Data Versus Flat Names

Without user-defined types, tag counts grow explosively: each motor needs `Run`, `Fault`, `Reset`, `Timeout`, and so on, repeated for every motor. With a user-defined type, each equipment instance has a single tag with consistent members.

| Approach | Example | Pros | Cons |
| --- | --- | --- | --- |
| Flat | `Pump01_Run_Cmd`, `Pump01_Run_Sts`, `Pump02_Run_Cmd` | Simple, readable in simple programs | Tag count grows rapidly; renames are laborious; no reuse |
| UDT instances | `Mix_Pump01.Cmd.Run`, `Mix_Pump01.Sts.Running` | Consistent, scalable, one name per instance | Requires up-front type design; changing a type can force a download or recompile on some platforms |
| Array of UDTs | `Pump[1].Cmd.Run` | Supports loops and indexed access | Less descriptive; meaning shifts to an index |

When members are used, the name of the **member** carries the function and the **instance** carries location and identity, which shortens each name and keeps all instances uniform.

### Alarm Tag Naming

**Refresher: ISA-18.2 (IEC 62682).** The alarm management standard, which defines an alarm lifecycle (philosophy, identification, rationalization, design, implementation, operation, maintenance, monitoring, change management, audit).

Alarm names should make three things obvious: *what* is alarming, *which condition*, and *that it is an alarm*.

| Element | Example |
| --- | --- |
| Equipment | `Mix_Tank01` |
| Condition | `Level_HiHi` |
| Alarm marker | `_Alm` |
| Full name | `Mix_Tank01_Level_HiHi_Alm` |

Keep names stable and machine-parseable. Alarm text for operators (a message such as "Mixing Tank 01 level high-high") belongs in the alarm configuration, not the tag name. Related tags (`_Alm`, `_Ack`, `_Shelved`, `_Suppressed`) should differ only in their final segment so they sort and select together.

### Names Across Systems (HMI, SCADA, OPC UA, MQTT)

- **HMI/SCADA binding:** Using the PLC tag name unchanged in the HMI keeps traceability simple. Many drivers browse tags by path (`Program:Mixing.Mix_Pump01.Cmd.Run`), so renames in the PLC break bindings.
- **OPC UA:** Tag names become node browse names. Avoid characters that servers or clients treat specially (spaces, dots in the middle of a name, slashes).
- **MQTT / Sparkplug B:** Metric names are free-form strings in the payload and are often organized by `/`-separated folders. Align the folder structure with the ISA-95 hierarchy and keep the final metric name equal to the PLC member name.
- **Historian:** Historian tags are long-lived and hard to rename without losing continuity, so freeze historian-facing names early. [Inference] Historians are often the system where a rename is most costly, because trend continuity must be preserved.

### Abbreviation Dictionary

A project-wide abbreviation list prevents `Temp`, `Tmp`, `Tmpr`, and `T` from coexisting.

| Full term | Abbreviation | Full term | Abbreviation |
| --- | --- | --- | --- |
| Alarm | `Alm` | Position | `Pos` |
| Automatic | `Auto` | Pressure | `Prs` |
| Command | `Cmd` | Process value | `PV` |
| Configuration | `Cfg` | Pump | `Pmp` or `Pump` |
| Conveyor | `Conv` | Reset | `Rst` |
| Counter | `Cnt` | Setpoint | `SP` |
| Fault | `Flt` | Speed | `Spd` |
| Feedback | `Fb` | Start | `Start` |
| Flow | `Flw` | Status | `Sts` |
| Level | `Lvl` | Temperature | `Tmp` |
| Manual | `Man` | Timer | `Tmr` |
| Motor | `Mtr` | Valve | `Vlv` |

Rules for the list: keep one abbreviation per term; keep it short but pronounceable; publish it as an appendix of the standard; add new entries only through the governance process.

### Worked Example: Packaging Line

**Example**

The following table shows poor names refactored into a consistent convention.

| Before | After | Issues fixed |
| --- | --- | --- |
| `Motor1` | `Pack_Conv01_Motor_Run_Cmd` | Added area, equipment, function, and role |
| `PB1` | `Pack_Panel01_Start_PB_Pressed` | Meaningful, polarity is explicit |
| `ESTOP` | `Pack_EStop_Healthy` | Names the TRUE condition |
| `Temp` | `Pack_Oven01_Tmp_PV` | Unambiguous process value |
| `Temp_sp` | `Pack_Oven01_Tmp_SP` | Consistent casing and role |
| `TankLevelHighHighAlarm1` | `Pack_Tank01_Lvl_HiHi_Alm` | Shorter, segmented, sortable |
| `tmr3` | `Pack_Seq01_StepTimeout_Tmr` | Explains purpose |
| `Local:3:I.Data.5` | `Pack_Conv01_Jam_Fb` (alias) | Function over address |

**Block interface and logic (IEC 61131-3 Structured Text, illustrative):**

```iecst
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    i_Cmd_Run        : BOOL;   // Request from sequence or operator
    i_Cmd_Reset      : BOOL;   // Fault reset request
    i_Ok_Interlocks  : BOOL;   // TRUE when all interlocks permit running
    i_Fb_Contactor   : BOOL;   // TRUE when contactor auxiliary contact is closed
END_VAR
VAR_OUTPUT
    o_Do_Contactor   : BOOL;   // Output to contactor coil
    o_Sts_Running    : BOOL;   // Motor confirmed running
    o_Sts_Faulted    : BOOL;   // Feedback timeout latched
END_VAR
VAR
    s_Tmr_FbTimeout  : TON;    // Feedback timeout timer
END_VAR
VAR CONSTANT
    c_FbTimeout      : TIME := T#2S;
END_VAR

o_Do_Contactor := i_Cmd_Run AND i_Ok_Interlocks AND NOT o_Sts_Faulted;

s_Tmr_FbTimeout(IN := o_Do_Contactor AND NOT i_Fb_Contactor, PT := c_FbTimeout);

IF s_Tmr_FbTimeout.Q THEN
    o_Sts_Faulted := TRUE;
END_IF;

IF i_Cmd_Reset AND NOT o_Do_Contactor THEN
    o_Sts_Faulted := FALSE;
END_IF;

o_Sts_Running := i_Fb_Contactor;
END_FUNCTION_BLOCK
```

**Instance declaration and call:**

```iecst
VAR
    Pack_Conv01_Motor : FB_Motor;
END_VAR

Pack_Conv01_Motor(
    i_Cmd_Run       := Pack_Conv01_Run_Cmd,
    i_Cmd_Reset     := Pack_Panel01_Reset_PB_Pressed,
    i_Ok_Interlocks := Pack_Conv01_Interlocks_Ok,
    i_Fb_Contactor  := Pack_Conv01_Contactor_Fb );

Pack_Conv01_Contactor_Cmd := Pack_Conv01_Motor.o_Do_Contactor;
```

Every name tells the reader the area, equipment, function, and role without opening a declaration or a drawing.

### Common Anti-Patterns

| Anti-pattern | Example | Why it hurts | Fix |
| --- | --- | --- | --- |
| Address as name | `I0_5`, `Bit_47` | Meaningless and fragile | Use function-based names |
| Sequential numbering without meaning | `Flag1`, `Flag2` | Reader must read all logic to learn meaning | Name by purpose |
| Mixed styles | `motorRun`, `Motor_Stop`, `MOTOR_FAULT` | Unpredictable search and sort | Single style |
| Non-standard abbreviations | `Tmp`, `Temp`, `Tmpr` | Searches miss variants | Use the abbreviation dictionary |
| Negative logic names | `NotReady` | Double negatives | Use affirmative names |
| Encoding wiring state | `NC_Stop` | Becomes wrong if wiring changes | Name logical meaning |
| Encoding project phase or author | `Temp_New`, `Temp_JS`, `Temp2_final` | Noise and rot | Use version control |
| Overlong names | 50+ characters | Exceeds limits, unreadable | Shorten via hierarchy or UDTs |
| Spaces or special characters | `Pump 1`, `Tank#2` | Breaks drivers and exports | ASCII, underscores only |
| Case-only distinction | `Pump01` vs `PUMP01` | Not distinguishable on case-insensitive platforms | Use distinct words |
| Units inside value name only | `Speed` with undocumented units | Unit misinterpretation | Add unit suffix or documented property |

### Enforcing the Convention with Automation

A convention is only reliable when it is checked automatically. Most platforms can export tags to CSV or XML, and a script can then validate them.

**Example**

```python
import csv
import re
import sys

MAX_LEN = 40
CHARSET = re.compile(r"^[A-Za-z_][A-Za-z0-9_]*$")
SEGMENTED = re.compile(r"^[A-Z][A-Za-z0-9]*(_[A-Z0-9][A-Za-z0-9]*)*$")


def check(name):
    problems = []
    if len(name) > MAX_LEN:
        problems.append(f"length {len(name)} exceeds {MAX_LEN}")
    if not CHARSET.match(name):
        problems.append("invalid characters or leading digit")
    if "__" in name:
        problems.append("consecutive underscores")
    if name.endswith("_"):
        problems.append("trailing underscore")
    if not SEGMENTED.match(name):
        problems.append("not Capitalized_Segment style")
    return problems


def main(path):
    total = 0
    violations = 0
    with open(path, newline="", encoding="utf-8") as f:
        reader = csv.reader(f)
        next(reader)  # skip header row
        for line_no, row in enumerate(reader, start=2):
            if not row or not row[0].strip():
                continue
            name = row[0].strip()
            total += 1
            problems = check(name)
            if problems:
                violations += 1
                print(f"Line {line_no}: '{name}' -> {'; '.join(problems)}")
    print(f"{violations} violation(s) in {total} tag(s)")
    sys.exit(1 if violations else 0)


if __name__ == "__main__":
    main(sys.argv[1])
```

Sample `tags.csv` (the first column holds tag names):



```
TagName,Description
Mix_Pump01_Speed_SP,Mixing pump speed setpoint
motor1_start,Start command
Tank_Level__Hi,High level limit
Pump 1,Pump status
Conveyor_Motor_Run_Command_Request_Status_Feedback_Bit,Overlong example
```

**Output**



```
Line 3: 'motor1_start' -> not Capitalized_Segment style
Line 4: 'Tank_Level__Hi' -> consecutive underscores; not Capitalized_Segment style
Line 5: 'Pump 1' -> invalid characters or leading digit; not Capitalized_Segment style
Line 6: 'Conveyor_Motor_Run_Command_Request_Status_Feedback_Bit' -> length 54 exceeds 40
4 violation(s) in 5 tag(s)
```

The script is a starting point. Real exports differ by vendor (column names, scoping, member expansion), so adjust the parsing and the rules to your platform. A non-zero exit code allows the check to run in a continuous integration pipeline or a pre-commit hook.

### Governance and Lifecycle

```mermaid
flowchart LR
    A["Draft or revise standard"] --> B["Peer review and approval"]
    B --> C["Publish: document, abbreviation list, templates"]
    C --> D["Apply in projects and libraries"]
    D --> E["Automated lint on export"]
    E --> F{"Violations?"}
    F -- Yes --> G["Fix or request approved exception"]
    G --> E
    F -- No --> H["Code review and FAT/SAT checks"]
    H --> I["Periodic audit and standard update"]
    I --> A
```

Practical governance elements:

1. **A written standard** covering allowed characters, casing, segment order, abbreviation list, and examples.
2. **Project and library templates** that already follow the standard (pre-built UDTs, block libraries, I/O mapping routines).
3. **An exception process.** Legitimate exceptions exist (vendor-supplied libraries, legacy interfaces), and recording them avoids silent drift.
4. **Review checkpoints.** Include naming in code review checklists and in factory and site acceptance reviews.
5. **Change control for renames.** Before renaming, find all cross-references: PLC logic, HMI/SCADA screens, historian tags, alarm databases, OPC UA clients, recipe files, and documentation.
6. **Version control.** Rename in dedicated commits, separate from logic changes, so diffs stay readable.

### Handling Legacy Projects

- **Do not mass-rename a running plant without a plan.** Renaming affects every external binding, and a missed reference causes silent failures.
- **Use aliasing or a translation layer** where the platform supports it, so old names persist for external consumers while new code uses the new convention.
- **Rename opportunistically.** Apply the new standard to new code and to code being modified, and schedule bulk renames for planned outages with full regression testing.
- **Keep a rename register** mapping old to new names, so historians, reports, and documentation can be updated and audited.
- **Test after renaming.** Rebuild the project, verify no unresolved references remain, and confirm HMI/SCADA bindings and alarm configurations.

### Review Checklist

- [ ] Does every name comply with the platform limits for length and characters?
- [ ] Is the casing style the same throughout?
- [ ] Do names go from general to specific and sort meaningfully?
- [ ] Are abbreviations taken only from the approved dictionary?
- [ ] Are Booleans named for their TRUE condition, in affirmative form?
- [ ] Are command, feedback, and status signals clearly distinguished?
- [ ] Are raw I/O tags separated from logical tags, with mapping in a single place?
- [ ] Do equipment names match P&ID or drawing identifiers where applicable?
- [ ] Do units appear in a suffix or a documented property?
- [ ] Do descriptions exist for tags that surface in HMI, alarms, or historians?
- [ ] Does the name avoid hardware addresses, wire numbers, authors, and dates?
- [ ] Do automated lint checks pass on the latest export?

**Conclusion**

A tag naming convention turns a PLC project from a collection of individually named items into a navigable, predictable system. The most effective conventions share a few traits: a small number of well-defined segments ordered general to specific, a controlled abbreviation list, explicit roles (`Cmd`, `Sts`, `Fb`, `SP`, `PV`), function-based rather than address-based names, and structured types that reduce the number of unique names. They also respect platform limits, are tied to industry models (ISA-5.1, ISA-88, ISA-95, ISA-18.2) where those are in use, and are enforced through templates, reviews, and automated linting. Since the specific limits and behaviors vary by platform and version, verify them against current vendor documentation before finalizing a standard.

**Related Topics**

- Software Engineering Practices: Program Structure and Modularity
- User-Defined Data Types (UDTs) and Structured Data Design
- Function Block and Add-On Instruction Library Design
- I/O Mapping and Alias Tag Strategies
- Code Commenting and Documentation Standards
- Version Control for PLC Projects
- Code Review Checklists and Static Analysis for PLC Code
- Alarm Management (ISA-18.2) and Alarm Tag Design
- ISA-88 and ISA-95 Equipment Hierarchies
- PackML State Model and Tag Structure
- HMI/SCADA Tag Integration and OPC UA Namespace Design
- Standardized Naming for Data Historians and IIoT Platforms
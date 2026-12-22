## Naming Conventions


Naming conventions are the agreed rules for how a PLC project names its tags, variables, Program Organization Units (POUs), data types, I/O points, files, and libraries. In a PLC context, a name is often the only documentation a technician sees while troubleshooting online at 3 a.m. A consistent scheme makes code readable, searchable, reusable, and safe to modify, and it reduces commissioning errors, onboarding time, and maintenance cost.

### Foundational Concepts

**Identifier:** a user-defined name for a variable, tag, POU, data type, instance, or other project element.

**Naming convention:** a documented set of rules governing identifier structure (prefixes, suffixes, case style, separators, length, vocabulary, and ordering of name parts).

**Why conventions matter in PLC work:**

- **Online diagnosis:** names appear in watch tables, trend views, HMI/SCADA bindings, alarm lists, and cross-reference output, usually without surrounding context.
- **Search and filter:** consistent prefixes and tokens allow wildcard searches (e.g., all `xFault` flags, all tags for `Conv01`).
- **Reuse:** library blocks only remain reusable when their interfaces are named predictably.
- **Integration:** names propagate to HMIs, historians, OPC UA address spaces, and MES systems, so poor names spread to every downstream system.
- **Safety and quality:** ambiguous names (e.g., `Valve1` vs. `V1`) are a documented source of wrong-device and wrong-state errors.

**Key Points**

- A convention is only useful if it is **documented, enforced, and consistent** across the whole project and across the team.
- IEC 61131-3 defines the *lexical rules* for identifiers, not a naming style. The style is a project or organizational decision.
- Platform restrictions (character sets, maximum lengths, reserved words, case sensitivity) constrain what a convention can do, and these vary by vendor and version.

### IEC 61131-3 Identifier Rules

Under IEC 61131-3, an identifier:

- Consists of letters, digits, and underscores.
- Begins with a letter or an underscore.
- Does not contain two consecutive underscores, nor end with an underscore (implementations vary in how strictly they enforce this).
- Is **not case sensitive** in the standard, so `MotorRun` and `MOTORRUN` refer to the same identifier. Do not rely on case alone to distinguish two identifiers.
- Must not collide with a reserved keyword or standard function or function block name (e.g., `TON`, `IF`, `INT`).

**Vendor-specific constraints (verify against current documentation for your platform):**

| Platform Family | Typical Characteristics |
| --- | --- |
| IEC 61131-3 runtimes (CODESYS, TwinCAT) | Standard identifier rules; case-insensitive; Unicode letters may be accepted depending on version and setting |
| Siemens TIA Portal | Symbolic names permit spaces and many special characters, and quoting is required in some contexts (e.g., `"Motor 1".Run` in SCL). Convention should avoid spaces despite being allowed |
| Rockwell Studio 5000 Logix | Tag names are limited in length (40 characters is commonly cited) and must start with a letter or underscore; case-insensitive; double underscores and trailing underscores are restricted |
| Other vendors | Limits on length, allowed characters, and tag-count licensing may apply |

Because limits differ, define the convention against the **most restrictive platform** in the project, especially if code or tag lists move between systems.

### Core Design Principles

1. **Consistency over perfection.** A mediocre rule applied everywhere beats an ideal rule applied sometimes.
2. **Meaningful and pronounceable.** Prefer `ConveyorRunCmd` over `CRC1`. Abbreviate only through a controlled glossary.
3. **Describe what, not how.** Name by function and meaning (`xInfeedBlocked`), not by implementation detail (`xBit_M10_3`).
4. **Unique and unambiguous.** One name, one meaning. No two entities share a name in overlapping scope.
5. **Hardware-independent logic names.** Logic variables should describe the process function, while I/O addresses and device tags are mapped in one place.
6. **Predictable word order.** Choose a fixed order of name parts so that sorting and searching are useful (see "Name Anatomy" below).
7. **Positive logic naming.** Name a flag for the true state (`xGuardClosed`, `xMotorRunning`), and avoid double negatives (`xNotNotReady`).
8. **Bounded length.** Short enough for narrow watch windows and platform limits, long enough to be self-explanatory.
9. **Language and spelling.** Pick one language (commonly English) and one spelling variant across the project.
10. **Documented and versioned.** The convention is a controlled document under revision control, like the code itself.

### Case Styles and Separators

| Style | Example | Common Use in PLC Projects |
| --- | --- | --- |
| PascalCase | `MotorDriver` | POU names, data type names, instance names |
| camelCase | `motorSpeed` | Local and member variables (when no type prefix is used) |
| snake_case | `motor_speed` | Common in Rockwell and some Siemens projects |
| UPPER_SNAKE_CASE | `MAX_BATCH_SIZE` | Constants |
| Hungarian-style prefix + PascalCase | `rMotorSpeed` | Variables carrying type information (CODESYS and TwinCAT communities) |

**Guidance:**

- Because IEC 61131-3 identifiers are case-insensitive, use case to improve readability only, never to create distinct identifiers.
- Choose one separator strategy (underscore or capitalization) for word boundaries and apply it project-wide.
- Avoid leading underscores in user names where the platform reserves them for system or internal variables (platform dependent).

### Name Anatomy

A structured name combines ordered parts. A general template:

```text
[TypePrefix] [Scope/Area] [Equipment] [Function] [Qualifier/Unit]
```

**Example breakdown of `xCnv01RunCmd`:**

| Part | Value | Meaning |
| --- | --- | --- |
| Type prefix | `x` | BOOL |
| Equipment | `Cnv01` | Conveyor number 1 |
| Function | `Run` | Running behavior |
| Qualifier | `Cmd` | Command (as opposed to feedback or status) |

**Ordering strategies:**

| Strategy | Example | Advantage | Drawback |
| --- | --- | --- | --- |
| General-to-specific (hierarchy first) | `Line1_Infeed_Cnv01_RunCmd` | Groups tags by equipment when sorted; maps well to HMI and ISA-88 | Longer names |
| Function-first | `RunCmd_Cnv01` | Groups by signal type | Scatters one device across the list |
| Device-tag-first (P&ID style) | `M101_RunCmd` | Matches plant documentation | Less self-explanatory without the drawings |

General-to-specific ordering is widely used because alphabetical sorting then keeps related signals together.

### Data Type Prefixes

A type prefix on variable names lets a reader know the data type without opening the declaration. This is a style choice. Some teams prefer no prefixes and rely on tooling that shows type on hover. Whichever is chosen must be applied uniformly.

**Commonly used prefixes (one community convention among several):**

| IEC Type | Prefix | Example |
| --- | --- | --- |
| BOOL | `x` (or `b`) | `xRunning` |
| SINT / INT / DINT / LINT | `si` / `i` / `di` / `li` | `iStepNumber` |
| USINT / UINT / UDINT / ULINT | `usi` / `ui` / `udi` / `uli` | `uiBatchCount` |
| BYTE / WORD / DWORD / LWORD | `by` / `w` / `dw` / `lw` | `wStatusWord` |
| REAL / LREAL | `r` / `lr` | `rTankLevel` |
| TIME | `t` | `tDebounce` |
| STRING / WSTRING | `s` / `ws` | `sRecipeName` |
| ARRAY | `a` | `aZoneTemp` |
| STRUCT instance | `st` | `stMotorData` |
| ENUM instance | `e` | `eState` |
| POINTER / REFERENCE | `p` / `ref` | `pBuffer` |
| FB instance | `fb` | `fbMotorDrive` |

### Scope and Storage Prefixes

Scope prefixes make the origin of a variable visible at the point of use.

| Scope / Class | Prefix Example | Meaning |
| --- | --- | --- |
| Global | `g` or `G_` (e.g., `gstLineCmd`) | VAR_GLOBAL, visible project-wide |
| Local (temporary) | none or `l` | VAR / VAR_TEMP inside a POU |
| Input parameter | `i_` / `in` | VAR_INPUT |
| Output parameter | `o_` / `out` | VAR_OUTPUT |
| In-out parameter | `io_` | VAR_IN_OUT |
| Constant | UPPER_SNAKE_CASE or `c` | VAR CONSTANT |
| Retained | `ret` or documented suffix | VAR RETAIN / PERSISTENT |
| Static (Siemens) | none or `s` | VAR STATIC |

**Example of interface naming in Structured Text:**

```iecst
FUNCTION_BLOCK FB_MotorDriver
VAR_INPUT
    xEnable          : BOOL;
    xRunReq          : BOOL;
    xRunFeedback     : BOOL;
    tFeedbackTimeout : TIME := T#3S;
END_VAR
VAR_OUTPUT
    xOutput          : BOOL;
    xFault           : BOOL;
END_VAR
VAR
    fbFeedbackTimer  : TON;
    xRunReqPrev      : BOOL;
END_VAR
```

**Key Points**

- Prefix both type and scope only if the team can apply it uniformly. Over-prefixing makes names long and unreadable.
- In modern IDEs that show declared types on hover, many teams drop type prefixes and keep only role-based conventions. Both approaches are valid.

### POU, Instance, and Type Naming

| Element | Convention Example | Notes |
| --- | --- | --- |
| PROGRAM | `PRG_LineMain` | Verb-free noun naming |
| FUNCTION_BLOCK | `FB_ConveyorCM` | Noun describing the controlled object |
| FUNCTION | `FC_ScaleAnalog` | Verb or verb-noun describing the computation |
| METHOD | `Start`, `Reset`, `GetStatus` | Verb phrase, PascalCase |
| ACTION | `ActInit` or verb phrase | Keep names task-oriented |
| STRUCT (UDT) | `ST_MotorData` or `UDT_MotorData` | One prefix across all structures |
| ENUM | `E_MachineState` | Members prefixed or qualified |
| INTERFACE | `I_Drive` | Leading `I_` is common in OOP-capable runtimes |
| FB instance | `fbInfeedConv` | Instance name = prefix + role |
| Global Variable List | `GVL_IO`, `GVL_Config` | Group by purpose |
| Library | `Lib_MotionTools` | Prefix plus domain |

**Enumeration members** benefit from a shared stem so that the type is clear at the point of use:

```iecst
TYPE E_MachineState :
(
    MS_IDLE      := 0,
    MS_STARTING  := 1,
    MS_RUNNING   := 2,
    MS_STOPPING  := 3,
    MS_FAULTED   := 4
);
END_TYPE
```

**Structure members** need no type prefix repeated from the structure name:

```iecst
TYPE ST_MotorData :
STRUCT
    xRunCmd     : BOOL;
    xRunning    : BOOL;
    xFault      : BOOL;
    rSpeedSp    : REAL;
    rSpeedAct   : REAL;
    rCurrentAct : REAL;
END_STRUCT
END_TYPE
```

### Standard Suffix and Qualifier Vocabulary

A controlled vocabulary prevents synonyms (`Start`, `Run`, `Go`, `On`) from fragmenting the codebase. A starting set:

| Token | Meaning | Example |
| --- | --- | --- |
| `Cmd` | Command from logic to device | `xCnv01RunCmd` |
| `Fb` | Feedback from device | `xCnv01RunFb` |
| `Sts` | Status | `iCnv01Sts` |
| `Req` | Request (not yet accepted) | `xFillReq` |
| `Ack` | Acknowledge | `xAlarmAck` |
| `En` / `Enable` | Permission to operate | `xCnv01En` |
| `Sp` | Setpoint | `rTankLevelSp` |
| `Pv` | Process value | `rTankLevelPv` |
| `Act` | Actual value | `rSpeedAct` |
| `Hi` / `Lo` / `HiHi` / `LoLo` | Alarm limits | `rTempHi` |
| `Min` / `Max` | Range limits | `rSpeedMax` |
| `Raw` / `Eng` | Raw counts vs. engineering units | `iPtRaw`, `rPtEng` |
| `Prev` / `Last` | Previous scan or previous state value | `xRunReqPrev` |
| `Tmr` / `t` | Timer or time value | `tDebounce` |
| `Cnt` | Counter | `uiBottleCnt` |
| `Rst` | Reset | `xCntRst` |
| `Ok` / `Fault` | Healthy or failed state | `xGuardsOk`, `xDriveFault` |
| `Auto` / `Man` | Mode indication | `xAutoMode` |
| `Idx` | Array index | `iZoneIdx` |

**Engineering units in names:** where the unit is not obvious, include it (`rFlowLpm`, `rTempDegC`, `rPressBar`), or document it in comments and metadata. Mixed-unit confusion is a recognized source of scaling bugs.

### I/O and Hardware Naming

Physical I/O naming is the place where logic meets hardware, so it deserves a deliberate scheme.

**Two-layer approach:**

1. **Hardware (device) layer:** names tied to the physical point, often matching electrical drawings (`I_Rack1_Slot3_Ch0`, or the P&ID/drawing tag such as `S101`).
2. **Logic layer:** process-meaning names used by the program (`xInfeedBottleSensor`).

A single mapping location (an input-mapping section, a mapping FB, or a dedicated GVL) copies hardware-layer values to logic-layer variables and vice versa. This isolates the rest of the program from wiring changes.

| Quantity | Pattern | Example |
| --- | --- | --- |
| Digital input | `Area_Device_Function` | `Infeed_PE101_BottleDetected` |
| Digital output | `Area_Device_Function` | `Infeed_M101_RunCmd` |
| Analog input (raw) | `Area_Device_Raw` | `Tank1_LT201_Raw` |
| Analog input (scaled) | `Area_Device_Eng` | `Tank1_LT201_Eng` |
| Device module | `DeviceType_Number` | `Drive_03`, `Valve_12` |

**Important considerations:**

- Match field-device tags to the plant's instrument tagging standard (for example, ISA-5.1 style tags such as `LT-201`) where the site uses one. Translate hyphens to underscores or a platform-legal separator.
- Keep one signal polarity convention (e.g., a normally-closed stop button is mapped to `xStopOk`, true when healthy) and name accordingly.

### Tag and Alias Strategies by Platform

**Rockwell Logix:**

- Tags are scoped to the controller or to a program. Names should show scope where ambiguity is possible.
- Add-On Instruction parameters follow the same naming rules as tags.
- Alias tags can present hardware addresses under logic names (`Alias For` a module tag), which supports the two-layer approach.
- Name length limits apply (see the earlier table).

**Siemens TIA Portal:**

- Symbolic access is standard. Use consistent names in PLC tag tables, data blocks, and block interfaces.
- Optimized block access removes the absolute-address dependence, so naming carries more weight.
- Because spaces and special characters are permitted, set a rule against them to keep SCL and external tooling clean.

**CODESYS / TwinCAT:**

- Use libraries and namespaces to qualify names (`Lib_MotionTools.FB_Axis`).
- Global Variable Lists separate I/O, configuration, and runtime data.
- `AT %I*` or `AT %Q*` mappings can be placed in one GVL with logic-layer names.

### Comments and Documentation Alongside Names

Names carry primary meaning, but supporting text is still needed:

- **Declaration comments:** meaning, engineering unit, valid range, and polarity.
- **Tag descriptions:** many platforms export these into HMI and alarm systems, so write them as readable operator-facing text.
- **Header comment for each POU:** purpose, author, revision, and interface summary.

**Example:**

```iecst
VAR
    rTankLevelPv : REAL;    // Tank 1 level, process value [%], range 0.0 - 100.0
    xLevelLoLo   : BOOL;    // TRUE = level below low-low limit (trip condition)
END_VAR
```

### Worked Example: Naming a Conveyor Subsystem

**Example**

**Requirement:** name the signals, variables, and blocks for a two-conveyor infeed section of a packaging line, one conveyor with a photoeye and a motor drive.

**Step 1: Choose the scheme (documented rules).**

- Type prefixes: `x`, `i`, `r`, `t`, `st`, `fb`, `e`
- Hierarchy order: Area, Equipment, Function, Qualifier
- Types and POUs: `ST_`, `FB_`, `FC_`, `E_` prefixes
- Global lists: `GVL_` prefix
- Language: English, PascalCase for word boundaries

**Step 2: Name the hardware-layer I/O (mapped from drawings).**

| Hardware Address | Drawing Tag | Hardware-Layer Name |
| --- | --- | --- |
| `%IX0.0` | `PE101` | `Hw_Infeed_PE101` |
| `%IX0.1` | `M101-RUN` | `Hw_Infeed_M101_RunFb` |
| `%QX0.0` | `M101-CMD` | `Hw_Infeed_M101_RunCmd` |

**Step 3: Define the logic-layer structure.**

```iecst
TYPE ST_InfeedIO :
STRUCT
    xBottleSensor        : BOOL;   // TRUE = bottle present at photoeye PE101
    xInfeedMotorRunning  : BOOL;   // TRUE = M101 run feedback from contactor
    xInfeedMotorCmd      : BOOL;   // TRUE = command M101 to run
END_STRUCT
END_TYPE
```

**Step 4: Declare a global I/O list with one instance.**

```iecst
VAR_GLOBAL
    stInfeed : ST_InfeedIO;
END_VAR
```

**Step 5: Map hardware to logic in one place.**

```iecst
// Input mapping
GVL_IO.stInfeed.xBottleSensor       := Hw_Infeed_PE101;
GVL_IO.stInfeed.xInfeedMotorRunning := Hw_Infeed_M101_RunFb;

// Output mapping
Hw_Infeed_M101_RunCmd := GVL_IO.stInfeed.xInfeedMotorCmd;
```

**Step 6: Use the logic-layer names in the control block.**

```iecst
FUNCTION_BLOCK FB_ConveyorCM
VAR_INPUT
    xEnable   : BOOL;
    xRunReq   : BOOL;
    xFeedback : BOOL;
END_VAR
VAR_OUTPUT
    xMotorCmd : BOOL;
    xFault    : BOOL;
END_VAR
VAR
    fbDrive   : FB_MotorDriver;
END_VAR

fbDrive(
    xEnable          := xEnable,
    xRunReq          := xRunReq,
    xRunFeedback     := xFeedback,
    tFeedbackTimeout := T#3S,
    xOutput          => xMotorCmd,
    xFault           => xFault);
```

**Output**

A technician watching `GVL_IO.stInfeed` online sees names that state what each signal means (`xBottleSensor`, `xInfeedMotorRunning`, `xInfeedMotorCmd`). If the photoeye moves to a different input channel, only the single mapping line changes, and no logic block is edited.

### Naming Convention Structure Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="100%" role="img" aria-label="Anatomy of a PLC variable name">
<rect x="0" y="0" width="900" height="360" fill="#f9fafb" stroke="#d1d5db" />
<rect x="10" y="10" width="880" height="32" rx="4" fill="#1f2937" />
<text x="450" y="32" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="700" fill="#ffffff">Variable Name Anatomy (svg_diagram)</text>
<text x="450" y="90" text-anchor="middle" font-family="monospace" font-size="34" font-weight="700" fill="#111827">x Infeed Cnv01 Run Cmd</text>
<rect x="190" y="105" width="40" height="8" fill="#fde68a" stroke="#92400e" />
<rect x="236" y="105" width="108" height="8" fill="#bfdbfe" stroke="#1e40af" />
<rect x="350" y="105" width="100" height="8" fill="#bbf7d0" stroke="#166534" />
<rect x="456" y="105" width="70" height="8" fill="#fecaca" stroke="#991b1b" />
<rect x="532" y="105" width="80" height="8" fill="#ddd6fe" stroke="#5b21b6" />
<g font-family="sans-serif" font-size="13" fill="#111827" text-anchor="middle">
<rect x="150" y="150" width="120" height="60" rx="6" fill="#fde68a" stroke="#92400e" />
<text x="210" y="175" font-weight="700">Type prefix</text>
<text x="210" y="195">x = BOOL</text>
<rect x="285" y="150" width="130" height="60" rx="6" fill="#bfdbfe" stroke="#1e40af" />
<text x="350" y="175" font-weight="700">Area</text>
<text x="350" y="195">Infeed section</text>
<rect x="430" y="150" width="130" height="60" rx="6" fill="#bbf7d0" stroke="#166534" />
<text x="495" y="175" font-weight="700">Equipment</text>
<text x="495" y="195">Conveyor 01</text>
<rect x="575" y="150" width="120" height="60" rx="6" fill="#fecaca" stroke="#991b1b" />
<text x="635" y="175" font-weight="700">Function</text>
<text x="635" y="195">Run behavior</text>
<rect x="710" y="150" width="130" height="60" rx="6" fill="#ddd6fe" stroke="#5b21b6" />
<text x="775" y="175" font-weight="700">Qualifier</text>
<text x="775" y="195">Cmd = command</text>
</g>
<rect x="40" y="250" width="820" height="85" rx="4" fill="#ffffff" stroke="#d1d5db" />
<g font-family="sans-serif" font-size="12" fill="#111827">
<text x="55" y="275">Order: general to specific, so sorted lists group related signals together.</text>
<text x="55" y="297">Each part comes from a controlled vocabulary (glossary), not free-form synonyms.</text>
<text x="55" y="319">The same pattern applies to HMI tags, alarm names, and historian points.</text>
</g>
</svg>

### Convention Layers and Their Relationships

```mermaid
flowchart TD
    A["Plant / Corporate Standard"] --> B["Project Naming Standard"]
    B --> C["Glossary and Abbreviation List"]
    B --> D["POU and Type Naming"]
    B --> E["Variable and Tag Naming"]
    B --> F["I/O and Device Naming"]
    E --> G["Type and Scope Prefixes"]
    E --> H["Suffix and Qualifier Vocabulary"]
    F --> I["Hardware Layer Names"]
    F --> J["Logic Layer Names"]
    I --> K["Single Mapping Location"]
    J --> K
    B --> L["Enforcement: Reviews, Templates, Tooling"]
```

### Naming for HMI, SCADA, Alarms, and Data Exchange

Names leave the PLC and appear in other systems. Plan for that:

- **Stable external names:** HMI tag bindings, OPC UA node identifiers, and historian point names depend on PLC names. Renaming later may break bindings, so settle names early.
- **Hierarchical paths:** a structure such as `Line1.Infeed.Cnv01.RunCmd` maps naturally to OPC UA and to HMI object models.
- **Alarm naming:** pair every alarm bit with a clear, operator-readable description. Alarm identifiers should be unique and sortable (e.g., by area and number).
- **Allowed characters in external systems:** some systems restrict characters or length. Test the names against every consumer system.
- **Units and scaling metadata:** keep them as tag properties or in structure members rather than encoding every detail into the name.

### Naming for Libraries and Version Control

- **Library names:** prefix and domain (`Lib_Motion`, `Lib_Safety`), with the version tracked in metadata rather than the name.
- **Public vs. internal members:** mark internal helpers with a documented marker so library users do not depend on them.
- **File and project names:** include project, revision, and date or tag in a controlled pattern (e.g., `Line1_PLC_Main_v02.03`). Prefer repository tags and commit history over names that carry dates.
- **Branch and commit conventions:** keep them consistent with POU and library names to ease change tracing.
- **Change of a public name** (an FB interface variable) is a breaking change. Version the library and document the migration.

### Enforcement and Maintenance

1. **Write the standard down:** a short, searchable document with rules, examples, and the glossary.
2. **Provide templates:** pre-built FB, UDT, and GVL templates that already follow the rules.
3. **Review checklist:** include naming checks in code reviews.
4. **Automate where possible:** some engineering environments offer rule-based static analysis or scripting that can check names (availability varies by vendor and tool).
5. **Govern exceptions:** record deviations and the reasons for them.
6. **Plan for evolution:** version the standard and state whether legacy code is to be migrated or left as is.

### Common Pitfalls

- **Meaningless names:** `Temp1`, `Flag3`, `Bit_M10_3`, `Test` give no information and cannot be searched meaningfully.
- **Inconsistent synonyms:** mixing `Start`, `Run`, `Go`, and `On` for the same concept.
- **Case-only differences:** `MotorRun` vs. `motorrun` are the same identifier under the IEC standard.
- **Negative or ambiguous polarity:** `xNoFault` vs. `xFault` flip-flopping across blocks causes inverted logic errors.
- **Embedding values in names:** `rSpeed_50Hz` becomes wrong the moment the setpoint changes.
- **Embedding addresses in names:** `xM10_3_Run` ties logic to a memory location that may be reorganized.
- **Over-long names:** exceed platform limits or become unreadable in narrow watch windows.
- **Abbreviation sprawl:** uncontrolled abbreviations (`Tmp`, `Temp`, `Tp`) mean different things to different engineers.
- **Reserved word collisions:** names that match keywords or standard blocks cause compile errors or subtle confusion.
- **Renaming without impact analysis:** breaks HMI bindings, retained data layouts, and external interfaces. Use cross-reference tools first, and understand how renaming affects retained or persistent data on your platform.
- **Inconsistent numbering:** mixing `Cnv1`, `Cnv01`, and `Cnv_1` breaks sorting and wildcard searches. Choose zero-padded numbers and keep them.
- **Mixing languages:** local-language and English names in one project reduce readability for the wider team.

### Quick-Reference Checklist

- Does the name say *what* the item is and *what it does*?
- Is the order of parts consistent with the standard?
- Are type, scope, and suffix tokens drawn from the glossary?
- Is polarity clear and positive?
- Is the name unique and legal on every target platform?
- Is the unit stated or documented?
- Is hardware naming separated from logic naming?
- Will the name still make sense in the HMI, alarm list, and historian?

### Key Points

- IEC 61131-3 sets lexical identifier rules (letters, digits, underscores, case-insensitive). The naming *style* is a project decision.
- A good convention combines a fixed word order, a controlled vocabulary, and optional type and scope prefixes.
- Separate hardware-layer names from logic-layer names and map between them in one place.
- Names propagate to HMI, SCADA, OPC UA, and historians, so stability and external compatibility matter.
- Document the standard, provide templates, enforce through reviews and tooling, and govern exceptions.
- Platform limits (length, characters, case handling) differ by vendor and version, so verify against current documentation.

### Conclusion

Naming conventions are a low-cost, high-return part of modular PLC design. A documented scheme with consistent structure, a controlled vocabulary, clear scope and type signals, and a clean boundary between hardware and logic names makes programs easier to read, test, reuse, and troubleshoot. Treating the convention as a controlled document that evolves with the project, and enforcing it through templates and review, keeps the benefits intact across the full life of the machine or plant.

**Related Topics**

- Tag Database Organization and Tag Scoping
- User-Defined Data Types and Structure Design
- Function Block Interface Design
- ISA-88 and ISA-5.1 Mapping to PLC Naming
- Code Commenting and In-Code Documentation Standards
- Library Development and Version Management
- HMI and SCADA Tag Binding Practices
- OPC UA Address Space and Information Model Naming
- Code Review Checklists and Static Analysis for PLC Projects
- Migration and Refactoring of Legacy Tag Names
- Alarm Naming and Alarm Management Practices
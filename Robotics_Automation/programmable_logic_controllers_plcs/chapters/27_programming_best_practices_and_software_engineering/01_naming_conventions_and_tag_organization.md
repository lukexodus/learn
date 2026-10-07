## Naming Conventions and Tag Organization


A **tag** (also called a variable, symbol, or label depending on the vendor) is a named memory location that represents a signal, value, or state in a PLC program. Naming conventions and tag organization define how those names are formed, how they are grouped into structures and scopes, and how they map to physical I/O, HMI screens, alarms, and enterprise systems. Consistent naming and structure reduce commissioning errors, make troubleshooting faster, and allow code, HMI, and documentation to be generated and reused at scale.

> Naming limits, allowed characters, and tooling behavior differ between vendors and software versions. Verify platform-specific details against current vendor documentation.

---

### Why Naming and Tag Organization Matter

- **Maintainability:** Technicians and engineers who did not write the program must be able to read it.
- **Searchability:** Predictable names make cross-reference and search results useful.
- **Reuse:** Structured data types allow one tested design to be instantiated many times.
- **Integration:** HMI, SCADA, historian, and OPC UA clients bind to tag names, so poor names propagate everywhere.
- **Change control:** Renaming a tag late in a project breaks bindings and documentation, so a good convention up front avoids rework.
- **Diagnostics:** An alarm name such as `Pack_Conv01_Ovl_Alm` tells an operator where and what without opening the code.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| Tag / Variable | A named memory location with a data type |
| Identifier | The name token itself, subject to language rules |
| Scope | Where a name is visible: global (controller-wide) or local (program, routine, or function block) |
| UDT (User-Defined Type) | A custom structure grouping related members into one reusable type. Called a *structure* or *PLC data type* on some platforms |
| Alias | A tag that refers to another tag or a physical I/O point, so logic uses a meaningful name while addresses can change |
| I/O mapping | The link between a physical channel address and a tag |
| Namespace | A naming prefix or container used to avoid collisions (for example a library or global variable list) |
| Instance | One concrete use of a function block or UDT, such as `Pack_Conv01` |

**IEC 61131-3 identifier rules** (the base standard) require identifiers to begin with a letter or underscore and contain letters, digits, and underscores. They are case-insensitive, and the standard disallows consecutive underscores and trailing underscores. Many vendors add or relax rules, so treat these as a portable baseline.

---

### Platform Tag Models and Name Limits

| Platform / Environment | Tag model | Notable naming and organization traits |
| --- | --- | --- |
| Rockwell (Studio 5000) | Tag-based, controller scope and program scope | UDTs, alias tags, add-on instructions. Names commonly limited to 40 characters, case-insensitive, no consecutive or trailing underscores |
| Siemens (TIA Portal) | PLC tag tables plus data blocks | Global DBs, PLC data types, optimized block access (symbolic only), longer name limits than Rockwell (commonly 128 characters) |
| CODESYS-based | POU-local variables, global variable lists (GVL) | IEC-style structures, enumerations, libraries providing namespaces |
| Mitsubishi (GX Works3) | Devices (`X`, `Y`, `M`, `D`) plus labels | Label-based programming with global and local labels is recommended over raw device addresses |
| Omron (Sysmac Studio) | Typed global and local variables | Variables mapped to I/O through an I/O map, with structures and enumerations |

[Unverified: character limits and reserved words vary by product family and software version. Confirm in current documentation before finalizing a project standard.]

**Key Points**

- Design the convention to work within the *strictest* limit among the platforms and HMI/SCADA tools in use.
- Because IEC identifiers are case-insensitive, `Motor_Run` and `MOTOR_RUN` refer to the same thing. Use case for readability only, never to distinguish two different names.
- Avoid characters that some HMI or OPC UA tools handle poorly (spaces, dots inside a name, non-ASCII characters).

---

### Naming Principles

1. **Descriptive over short:** `Mixer01_Speed_Sp` beats `M1S`. Abbreviate only through an approved dictionary.
2. **Consistent ordering:** Place the most general element first and the most specific last (scope, then equipment, then function, then role).
3. **One meaning per name:** A tag should never serve two purposes.
4. **Positive logic:** Prefer `Enabled`, `Healthy`, `Ready` over `NotEnabled`, `NoFault`. Double negatives cause logic errors.
5. **Zero-padded indices:** `Conv01` sorts correctly alongside `Conv10`. Plan digit count for the maximum expected quantity.
6. **No physical addresses in names:** Avoid `I0_0_Start`. Addresses change during hardware revisions while the signal meaning does not.
7. **Units and scaling where ambiguous:** Use suffixes such as `_degC`, `_bar`, `_rpm`, or store units in the tag description.
8. **Language and spelling:** Choose one language and one spelling standard for the entire project.
9. **Searchability:** Avoid generic tokens such as `Temp`, `Test`, `New`, `Var`, or `Flag` that return thousands of search hits.

---

### Anatomy of a Structured Name

A structured name encodes location, object, function, and role in a fixed order.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 230" width="640" height="230" role="img">
<title>Anatomy of a Structured Tag Name (svg_diagram)</title>
<rect x="0" y="0" width="640" height="230" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Anatomy of a Structured Tag Name (svg_diagram)</text>
<rect x="30" y="60" width="130" height="50" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="95" y="91" text-anchor="middle" font-family="Consolas, monospace" font-size="16" fill="#111111">Pack</text>
<text x="170" y="92" text-anchor="middle" font-family="Consolas, monospace" font-size="20" fill="#111111">_</text>
<rect x="180" y="60" width="130" height="50" rx="6" fill="#e6fcf5" stroke="#0ca678" />
<text x="245" y="91" text-anchor="middle" font-family="Consolas, monospace" font-size="16" fill="#111111">Conv01</text>
<text x="320" y="92" text-anchor="middle" font-family="Consolas, monospace" font-size="20" fill="#111111">_</text>
<rect x="330" y="60" width="130" height="50" rx="6" fill="#fff4e6" stroke="#f08c00" />
<text x="395" y="91" text-anchor="middle" font-family="Consolas, monospace" font-size="16" fill="#111111">Run</text>
<text x="470" y="92" text-anchor="middle" font-family="Consolas, monospace" font-size="20" fill="#111111">_</text>
<rect x="480" y="60" width="130" height="50" rx="6" fill="#fff0f6" stroke="#d6336c" />
<text x="545" y="91" text-anchor="middle" font-family="Consolas, monospace" font-size="16" fill="#111111">Cmd</text>
<text x="95" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Area</text>
<text x="245" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Equipment</text>
<text x="395" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Function</text>
<text x="545" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Role</text>
<text x="95" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">Plant scope</text>
<text x="245" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">Type + 2-digit index</text>
<text x="395" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">Signal meaning</text>
<text x="545" y="155" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#495057">Cmd / Sts / Fbk / Cfg</text>
<text x="320" y="205" text-anchor="middle" font-family="Consolas, monospace" font-size="15" fill="#111111">Result: Pack_Conv01_Run_Cmd</text>
</svg>

**Example: Name patterns**

| Object | Pattern | Example |
| --- | --- | --- |
| Discrete signal | `Area_Equip##_Function_Role` | `Pack_Conv01_Run_Cmd` |
| Analog value | `Area_Equip##_Measurement_Role` | `Tank02_Level_Pv` |
| Setpoint | `Area_Equip##_Function_Sp` | `Mixer01_Speed_Sp` |
| Alarm | `Area_Equip##_Condition_Alm` | `Pack_Conv01_Ovl_Alm` |
| Timer | `Function_Tmr` | `Purge_Tmr` |
| Constant | `Function_Const` or all-caps per project standard | `MAX_BATCH_COUNT` |

---

### Case Styles

| Style | Example | Common use |
| --- | --- | --- |
| PascalCase | `MotorSpeed` | Types, function blocks, tags |
| camelCase | `motorSpeed` | Local variables in software-oriented teams |
| snake_case | `motor_speed` | Some CODESYS and open-source projects |
| Pascal_Snake | `Motor_Speed` | Common readable choice for tags in ladder-based teams |
| UPPER_SNAKE | `MAX_SPEED` | Constants |

Pick one primary style per object class and document it. Mixing styles inside one identifier reduces readability.

---

### Prefixes, Suffixes, and Role Tokens

Suffix tokens communicate the **direction and role** of a signal, which is more durable than encoding a data type in the name.

| Token | Meaning | Written by |
| --- | --- | --- |
| `Cmd` | Command to a device or module | Sequence, HMI, upstream logic |
| `Sts` | Status reported by a device or module | Device or module logic |
| `Fbk` | Feedback from the field | Physical input |
| `Cfg` | Configuration parameter (rarely changed) | Engineer or recipe |
| `Sp` | Setpoint | Operator, recipe, or control logic |
| `Pv` | Process value | Measurement or scaled input |
| `Out` | Output demand | Control logic |
| `Alm` | Alarm (condition requiring action) | Alarm logic |
| `Warn` | Warning (advisory) | Alarm logic |
| `Perm` | Permissive (allows an action) | Interlock logic |
| `Intlk` | Interlock (forces a stop or blocks an action) | Interlock logic |
| `Ack` | Acknowledge | HMI |

Type prefixes (**Hungarian notation**, for example `bRun`, `rTemp`, `iCount`, `sName`) are used in some CODESYS and software-oriented environments. Modern IDEs display the type on hover, so the benefit is debated. If a project uses them, apply them uniformly and document them.

**Program element prefixes** (common in IEC-based projects):

| Element | Prefix | Example |
| --- | --- | --- |
| Function block | `FB_` | `FB_Motor` |
| Function | `F_` or `FC_` | `F_ScaleAnalog` |
| Program | `PRG_` | `PRG_Packaging` |
| User-defined type | `UDT_` or `ST_` | `UDT_Motor` |
| Enumeration | `E_` | `E_MixerState` |
| Interface (IEC 61131-3 object-oriented extensions) | `I_` | `I_Device` |
| Global variable list | `GVL_` | `GVL_Recipes` |

Reserve a distinct prefix such as `Io_` for the I/O mapping layer so raw signals are easy to recognize and isolate.

---

### Boolean and State Naming

| Avoid | Prefer | Reason |
| --- | --- | --- |
| `NotReady` | `Ready` | Avoids double negatives |
| `Valve_Open_Closed` | `Valve_OpenFbk`, `Valve_ClosedFbk` | Two separate feedbacks describe states unambiguously |
| `Flag1`, `Bit7` | `Batch_Complete` | Names should carry meaning |
| `Motor` | `Motor_Run_Cmd` | Bare noun does not state role |
| `Estop_NC` | `Estop_Healthy` | Names should describe the meaning of the logic level, not the wiring. Document wire polarity in the description |

Enumerations replace magic numbers for state machines:

```iecst
TYPE E_MixerState :
(
    Mixer_Idle     := 0,
    Mixer_Filling  := 1,
    Mixer_Mixing   := 2,
    Mixer_Draining := 3,
    Mixer_Faulted  := 99
);
END_TYPE
```

---

### Standard Abbreviation Dictionary

Maintain an approved list so the same word is always abbreviated the same way.

| Word | Abbrev. | Word | Abbrev. |
| --- | --- | --- | --- |
| Temperature | `Temp` (avoid alone) or `Tt` for instrument tags | Pressure | `Press` |
| Level | `Lvl` | Flow | `Flow` |
| Position | `Pos` | Speed | `Spd` |
| Current | `Curr` | Voltage | `Volt` |
| High / Low | `Hi` / `Lo` | High-high / Low-low | `HiHi` / `LoLo` |
| Overload | `Ovl` | Emergency stop | `Estop` |
| Automatic / Manual | `Auto` / `Man` | Enable | `Ena` |
| Counter | `Ctr` | Timer | `Tmr` |

**Instrument and equipment tags in process plants** often follow **ISA-5.1** (for example `FIC-101`: Flow Indicating Controller, loop 101). Plant-wide reference designation is standardized in **IEC 81346**. Where a plant already uses such tags, the PLC tag name should embed or map to the plant tag rather than invent a parallel scheme.

---

### Tag Organization

#### Hierarchical Structure

Organize tags so that the hierarchy in memory mirrors the hierarchy of the plant.

```mermaid
flowchart TD
    A["Plant"] --> B["Area: Pack"]
    B --> C["Line: Line01"]
    C --> D["Equipment Module: Conv01"]
    D --> E["Control Module: Motor"]
    E --> F["UDT Instance: Pack_Conv01_Motor"]
    F --> G["Cmd: Start, Stop, Reset"]
    F --> H["Sts: Running, Faulted, InAuto"]
    F --> I["Cfg: Speed limits, timeouts"]
    F --> J["Alm: Overload, FailToStart"]
    E --> K["Io_ layer: raw I/O aliases"]
```

The plant hierarchy above draws on ISA-88-style physical models. Names for control modules and equipment modules should be consistent across areas.

#### Structured Data with UDTs

Group everything that belongs to one device into a single UDT instead of scattering independent tags. The benefits are:

- One tested definition is reused everywhere.
- Changing the type updates all instances (behavior of online type edits varies by platform).
- HMI faceplates bind to one instance name and browse the members.
- Tag count is more manageable. If a UDT has $m$ members and there are $n$ instances, the flattened tag count for HMI or historian licensing is roughly:

$$N_{tags} = \sum_{k} n_k \cdot m_k$$

where $k$ indexes UDT types. For example, 40 motors with 25 members each contribute 1000 flattened tags. Licensing rules differ by product, so verify how a given SCADA counts structured tags.

**Example: Structured motor type and function block**

```iecst
TYPE UDT_MotorCmd :
STRUCT
    Start   : BOOL;   (* Request to run *)
    Stop    : BOOL;   (* Request to stop *)
    Reset   : BOOL;   (* Fault reset *)
END_STRUCT
END_TYPE

TYPE UDT_MotorSts :
STRUCT
    Running : BOOL;   (* Feedback confirms motor running *)
    Faulted : BOOL;   (* Latched fault *)
    InAuto  : BOOL;   (* Under automatic control *)
END_STRUCT
END_TYPE

TYPE UDT_Motor :
STRUCT
    Cmd : UDT_MotorCmd;
    Sts : UDT_MotorSts;
END_STRUCT
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    PermRun    : BOOL;   (* Permissive to run *)
    RunFbk     : BOOL;   (* Contactor auxiliary feedback *)
    OverloadOk : BOOL;   (* TRUE = overload healthy *)
END_VAR
VAR_IN_OUT
    Motor : UDT_Motor;
END_VAR
VAR_OUTPUT
    RunOut : BOOL;       (* Output demand to the contactor *)
END_VAR
VAR
    StartLatch : BOOL;
END_VAR

IF NOT OverloadOk THEN
    Motor.Sts.Faulted := TRUE;
ELSIF Motor.Cmd.Reset THEN
    Motor.Sts.Faulted := FALSE;
END_IF;

StartLatch := (Motor.Cmd.Start OR StartLatch)
              AND NOT Motor.Cmd.Stop
              AND PermRun
              AND NOT Motor.Sts.Faulted;

RunOut := StartLatch;
Motor.Sts.Running := RunFbk;
END_FUNCTION_BLOCK
```

Instantiation keeps raw I/O in a separate, clearly prefixed layer:

```iecst
PROGRAM PRG_Packaging
VAR
    Pack_Conv01      : FB_Motor;
    Pack_Conv01_Data : UDT_Motor;
END_VAR

Pack_Conv01(
    PermRun    := TRUE,
    RunFbk     := Io_Pack_Conv01_RunFbk,
    OverloadOk := Io_Pack_Conv01_OlOk,
    Motor      := Pack_Conv01_Data);

Io_Pack_Conv01_Run := Pack_Conv01.RunOut;
END_PROGRAM
```

Syntax details (for example how IN_OUT parameters are passed and whether nested structures are supported) vary by IDE and version.

#### Scope Management

| Scope | Use for | Risk if misused |
| --- | --- | --- |
| Global / controller | Data shared between programs, HMI-exposed data, I/O | Namespace pollution, accidental writes from anywhere |
| Program / task | Data private to one program | Hidden coupling when copied elsewhere |
| Local (routine or function block) | Temporary intermediates and internal state | Values lost on scan unless declared static |

Guidelines:

- Expose only the data that other programs or the HMI truly need.
- Prefer passing data through function block parameters over reaching into global tags.
- Keep intermediate working variables local so they cannot be modified externally.

#### Project Folder or Program Structure

A predictable layout lets any engineer find things quickly. Names and mechanisms differ per IDE (folders, tag groups, program organization units).

```plaintext
Project
├── 00_Common        (types, constants, enumerations, utilities)
├── 10_IO_Mapping    (Io_ tags, aliases, scaling of raw inputs)
├── 20_Equipment     (device function blocks and instances)
├── 30_Sequences     (state machines, batch or step logic)
├── 40_Alarms        (alarm logic and alarm data)
├── 50_HMI_Interface (tags exposed to HMI and OPC UA)
└── 90_Diagnostics   (heartbeat, communications health, scan time)
```

#### I/O Mapping Layer

- Give physical points an `Io_` name based on the *signal* (`Io_Pack_Conv01_RunFbk`), not the address.
- Use aliases or the vendor's I/O mapping feature so replacing a module changes only the mapping.
- Do scaling and inversion once in the mapping layer, then pass engineering-unit values to the rest of the logic.

---

### HMI, SCADA, and OPC UA Considerations

- HMI and SCADA bindings usually reference tag paths, so the path (`Pack_Conv01_Data.Sts.Running`) is effectively an interface contract.
- In OPC UA, the browse hierarchy is exposed to clients. Structured tags yield a tree such as `Pack > Conv01 > Motor > Sts > Running`. The node ID format (for example a string node ID in a given namespace index) is server-specific.
- Separate HMI-writable tags (`Cmd`, `Sp`) from read-only tags (`Sts`, `Pv`) so access rights can be assigned by group.
- Keep names within the shortest length limit of the PLC, HMI, historian, and alarm system.
- Alarm tags should carry a description that reads as a complete operator message.

---

### Documentation and Governance

1. **Tag description field:** Fill it in for every tag that crosses an interface (HMI, historian, other controllers).
2. **Engineering units and ranges:** Record them in the description or in a `Cfg` member.
3. **Tag master list:** Keep a spreadsheet or database as the single source of truth for I/O and interface tags, and generate PLC tag imports, HMI tags, and drawings from it. Export or import formats (CSV, XML, and vendor-specific formats) differ by platform.
4. **Naming standard document:** Include the pattern, abbreviation dictionary, prefixes, case rules, and worked examples.
5. **Change control:** Renames require updates to HMI, historian, reports, and OPC UA clients. Track renames in version control with the reason.
6. **Automated checks:** Validate names in a script during review or in a CI pipeline, so violations are caught before commissioning.

**Example: Naming validator**

```python
import re

NAME_RE = re.compile(r"^[A-Z][A-Za-z0-9]*(?:_[A-Z][A-Za-z0-9]*)+$")
MAX_LEN = 40
VAGUE = {"Temp", "Test", "Tmp", "Var", "New", "Flag"}

def validate(name):
    problems = []
    if len(name) > MAX_LEN:
        problems.append(f"length {len(name)} exceeds {MAX_LEN}")
    if not NAME_RE.match(name):
        problems.append("does not match Area_Equipment_Signal pattern")
    if "__" in name or name.endswith("_"):
        problems.append("contains double or trailing underscore")
    for token in name.split("_"):
        if token in VAGUE:
            problems.append(f"vague token '{token}'")
    return problems

names = [
    "Pack_Conv01_Run_Cmd",
    "conveyor_run",
    "Pack_Temp_Value",
    "Pack_Mixer01_Motor__Sts",
    "Packaging_Line01_Conveyor01_MainMotor_Run_Cmd",
]

for name in names:
    p = validate(name)
    print(f"{name}: {'OK' if not p else '; '.join(p)}")
```

**Output**



```
Pack_Conv01_Run_Cmd: OK
conveyor_run: does not match Area_Equipment_Signal pattern
Pack_Temp_Value: vague token 'Temp'
Pack_Mixer01_Motor__Sts: does not match Area_Equipment_Signal pattern; contains double or trailing underscore
Packaging_Line01_Conveyor01_MainMotor_Run_Cmd: length 45 exceeds 40
```

The 40-character limit in this example reflects a conservative cap chosen for compatibility, not a universal rule.

---

### Common Anti-Patterns

| Anti-pattern | Problem | Better approach |
| --- | --- | --- |
| Names based on addresses (`I0_0`, `M100`) | Meaningless, brittle when hardware changes | Signal-based names with an I/O mapping layer |
| Generic names (`Temp1`, `Flag2`) | Cannot be searched or understood | Descriptive role-based names |
| Inconsistent abbreviations (`Lvl`, `Level`, `Lev`) | Searches miss matches | Approved abbreviation dictionary |
| Over-long names | Exceed HMI or platform limits, cluttered code | Structured UDT members instead of long flat names |
| Flat tags for repeated devices | Duplicated logic, error-prone | UDTs and function block instances |
| Everything global | Hidden dependencies, accidental writes | Minimal global exposure, parameter passing |
| Names encoding current state (`Valve_Open`) on a command | Confuses command and feedback | Separate `Cmd` and `Fbk` tags |
| Renaming late without tracking | Broken HMI and historian bindings | Change control and cross-reference checks |
| Copy-pasted names with numbers changed by hand | Typos (`Conv01` copied as `Conv1`) | Generate from a master list |

---

### Implementation Checklist

1. Identify the strictest length and character limits across the PLC, HMI, SCADA, historian, and OPC UA tools.
2. Adopt or extend any existing plant standard (ISA-5.1, IEC 81346, or a customer specification) before creating a new one.
3. Define the name pattern, case style, role tokens, and abbreviation dictionary.
4. Define UDTs for each recurring device type with `Cmd`, `Sts`, `Cfg`, and `Alm` groupings.
5. Set the scope policy for global, program, and local data.
6. Establish the I/O mapping layer and its `Io_` prefix.
7. Set up the tag master list and import/export workflow.
8. Write the naming standard document with examples and counter-examples.
9. Add automated name validation to the review process.
10. Apply the convention to a pilot machine or area, then adjust before rolling out.

**Conclusion**

Naming conventions and tag organization are the foundation of readable, maintainable, and scalable PLC software. A structured name that encodes scope, equipment, function, and role, together with reusable UDTs, controlled scope, and a separate I/O mapping layer, keeps code understandable and makes the HMI, alarms, and enterprise integrations predictable. The convention matters most when it is written down, checked automatically, and applied uniformly across the whole project and team.

**Related Topics**

- IEC 61131-3 identifier rules and language features
- User-defined types, structures, and enumerations design
- Function block library design and reuse
- Alarm philosophy and alarm naming (ISA-18.2)
- ISA-88 physical model and equipment module naming
- ISA-5.1 instrument tag identification and IEC 81346 reference designation
- OPC UA information modeling and node organization
- Tag import/export and code generation workflows
- Version control and change management for PLC projects
- PLCopen coding guidelines
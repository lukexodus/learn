## FBD Documentation Practices


### Definition and Purpose

**FBD documentation** is the set of comments, naming rules, headers, diagrams, lists, and records that explain what a Function Block Diagram program does, why it was built that way, and how it was tested. It turns graphical logic into something that a different engineer, a maintenance technician, or an auditor can understand without the original author.

**Function Block Diagram (FBD)** is an IEC 61131-3 graphical language in which blocks are connected by wires and data flows from block outputs to block inputs. **Continuous Function Chart (CFC)** is a vendor extension of FBD-style programming with free block placement and explicit execution order numbers. Most practices below apply to both.

A graphical diagram looks self-explanatory, but it shows **what** is connected and rarely shows **why**. Intent, units, assumptions, safe states, and deliberate exceptions are not visible in block symbols, so they must be documented.

**Key Points**

- Documentation has two layers: **in-project** (comments, names, headers, descriptions) and **external** (specifications, loop sheets, cause-and-effect matrices, test records).
- The in-project layer travels with the code and is the most likely to stay accurate. The external layer must be kept synchronized through change control.
- Good documentation answers four questions: what does this unit do, why is it built this way, what are its inputs, outputs, and assumptions, and how was it verified.
- Editor features, comment elements, export formats, and documentation generators vary by platform and version, so verify them in the manufacturer's documentation.

---

### Documentation Layers

| Layer | Content | Where it lives | Audience |
| --- | --- | --- | --- |
| Specification | Control narrative, P&ID references, loop sheets, cause-and-effect matrix | Controlled external documents | Process engineers, operations, auditors |
| Architecture | Program structure, task map, library list, interface definitions | Design document and project tree | Controls engineers |
| POU header | Purpose, author, version, change history, interface notes | Comment block or POU description field | Maintainers |
| Declaration comments | Meaning, unit, range, and polarity of each variable | Variable declaration table | Maintainers, HMI engineers |
| Network and sheet comments | Intent of each network or region of the chart | Graphical editor | Anyone reading the logic |
| Element-level notes | Reason for a specific wire, order number, or parameter | Comment elements next to the item | Reviewers, commissioning staff |
| Test and release records | Test results, versions, approvals | Controlled external records | QA, auditors |

```mermaid
flowchart TD
    S["Specification (control narrative, loop sheets, C and E matrix)"] --> A["Architecture (task map, library list, interfaces)"]
    A --> P["POU documentation (header, declarations, network comments)"]
    P --> T["Test records (procedures, results, sign-off)"]
    T --> R["Release record (versions, order list, approvals)"]
    R -->|"change request"| S
```

---

### Naming Conventions

Consistent names make a diagram readable at a glance. A naming convention is a project decision, and the exact prefixes below are examples rather than a standard.

#### Identifier Patterns

| Item | Convention example | Example name |
| --- | --- | --- |
| Function block type | `FB_` prefix, PascalCase | `FB_PidLoop` |
| Function type | `FC_` or `F_` prefix | `FC_ScaleLinear` |
| Program | `PRG_` prefix | `PRG_TankStation` |
| FB instance | `fb` prefix plus tag or role | `fbLIC101_Pid` |
| Boolean | `x` or `b` prefix | `xPumpRun` |
| Integer | `i` prefix | `iRecipeStep` |
| Real | `r` prefix | `rLevelPct` |
| Time | `t` prefix | `tFeedbackTimeout` |
| Structure type | `ST_` prefix | `ST_MotorSts` |
| Constant | Upper case with underscores | `MAX_LEVEL_PCT` |

#### Naming Rules

1. Use **instrument tags** from the P&ID in instance and variable names, for example `LT101` for a level transmitter and `LIC101` for its controller, following the project's tag convention (ISA-5.1 gives tag identification letters).
2. Include the **unit** in a name only where it prevents errors, for example `rFlow_m3h`, and always document it in the comment.
3. Use **positive, unambiguous names** for Booleans. `xPumpRunning` is clearer than `xNotStopped`.
4. Encode **polarity** where it matters, for example `xEstop_OK` is TRUE when healthy, and `xHiLevel_Alm` is TRUE when in alarm.
5. Do not reuse a name with a different meaning in another unit.
6. Avoid abbreviations that only the author knows, and keep a project glossary for the ones that remain.
7. Keep names within the tool's length limits and character rules, which vary by platform.

**Example: Poor versus clear naming**

| Poor | Clear | Reason |
| --- | --- | --- |
| `Flag1` | `xTripLatched` | Purpose is visible |
| `Temp` | `rTankTemp_degC` | Unit is visible |
| `OK` | `xRunPermissive_OK` | Role and polarity are visible |
| `Timer3` | `tonFeedbackFail` | Function is visible |
| `X` | `rLevelFiltered_pct` | Signal stage is visible |

---

### POU Header Documentation

Every POU needs a header comment or a description field with the same information, so that a reader sees context before logic. Where the tool supports a structured description, use it. Otherwise place a comment block at the top of the declaration section.

**Example: Header template**

```iecst
(*==============================================================
  NAME        : FB_PidLoop
  LANGUAGE    : FBD
  PURPOSE     : Scale, filter, and control one analog loop with
                bumpless transfer and anti-windup.
  AUTHOR      : <name>
  CREATED     : <date>
  VERSION     : 1.2.0
  EXECUTION   : Call once per task cycle. Task period must equal
                the TS_S input value.
  DEPENDS ON  : FB_ScaleAI v1.0, FB_LagFilter v1.1
  INTERFACE   : See variable comments. PV and SP in engineering
                units. CV in percent (0-100).
  FAIL-SAFE   : On bad PV the block forces manual and holds the
                manual output value.
  NOTES       : Reverse acting by default.
  HISTORY     :
    1.2.0 <date> <name> Added tracking input. Ref CR-0142.
    1.1.0 <date> <name> Added derivative filter. Ref CR-0097.
    1.0.0 <date> <name> Initial release.
==============================================================*)
```

| Header field | Why it matters |
| --- | --- |
| Purpose | States the single responsibility of the unit |
| Language | Tells the reviewer which editor to open |
| Execution | Records the calling rule, such as every scan and the required task period |
| Depends on | Lets maintainers assess the impact of a library change |
| Fail-safe | Documents behavior on bad signals and fault conditions |
| History | Links each change to a change request |

---

### Variable and Interface Documentation

The declaration table is the contract of a function block. Each variable should carry a comment with its meaning, unit, range, and polarity.

**Example: Documented interface**

```iecst
FUNCTION_BLOCK FB_PidLoop
VAR_INPUT
    PV      : REAL;            // Process variable, engineering units
    SP      : REAL;            // Setpoint, engineering units
    MAN_OUT : REAL;            // Manual output, 0..100 %
    AUTO    : BOOL;            // TRUE = automatic mode requested
    REVERSE : BOOL := TRUE;    // TRUE = reverse acting (output rises as PV falls)
    KP      : REAL := 1.0;     // Proportional gain, dimensionless, > 0
    TI_S    : REAL := 10.0;    // Integral time, s, 0 disables integral action
    TS_S    : REAL := 0.1;     // Sample time, s, must equal task period
END_VAR
VAR_OUTPUT
    CV      : REAL;            // Control variable, 0..100 %
    SAT_HI  : BOOL;            // TRUE when CV is at upper limit
    SAT_LO  : BOOL;            // TRUE when CV is at lower limit
END_VAR
```

**Interface documentation checklist**

1. Meaning of the signal in one phrase.
2. Engineering unit and scaling, or "dimensionless".
3. Valid range and what happens outside it.
4. Polarity for Booleans (what TRUE means).
5. Default value and whether an unconnected input is safe.
6. Whether the variable is retentive.
7. Who writes it and who reads it (cross-reference).

---

### Diagram-Level Documentation

#### Layout Conventions

1. Draw signal flow **left to right**, with inputs on the left and outputs on the right.
2. Keep **one function per sheet or region**: for example, one loop, one device, or one interlock group.
3. Align blocks on a grid, and keep spacing even.
4. Minimize wire crossings, and avoid wires running behind blocks.
5. Use **connection markers** (named source and sink pairs) for long wires and for signals shared across regions, and name them consistently with the variable.
6. Place **inputs at the top left** of a sheet and **outputs at the bottom right** where the tool permits.
7. Use consistent block sizes for related elements so repeated structures look alike.

#### Network and Region Comments

Each network or region should begin with a short comment stating its **intent**, not a description of the blocks.

| Weak comment | Stronger comment |
| --- | --- |
| `AND block` | `Run permissive: all protective inputs healthy` |
| `Timer` | `Debounce low-level switch for 2 s to ignore slosh` |
| `Output` | `Heater command, forced to 0 when trip latch is set` |

A good network comment covers: the purpose, the source specification reference (for example a loop sheet or cause-and-effect row), and any non-obvious assumption.

#### Comments on Deliberate Exceptions

Mark anything that a reviewer would otherwise question:

- **Backward wires**, which deliver the previous-scan value and add one scan of delay.
- **Manually set execution order numbers**.
- **Bypasses** and forced values.
- **Unconnected inputs** that rely on a default.
- **Negated pins** where polarity is easy to misread.
- **Parameter values** chosen for a process reason, such as a debounce time or limit.

**Example: Annotation text for a backward wire**

```plaintext
NOTE W-03: Wire from LIMIT.SAT to PID.TRK is a deliberate backward wire.
PID reads the previous-scan saturation flag. This provides anti-windup
tracking. One scan of delay is acceptable (loop time constant > 50 x Ts).
Reference: design record DR-LIC101, section 4.2.
```

#### Execution Order Documentation

Where execution order is explicit (CFC, or any tool exposing order numbers), the order is part of the program's meaning. Record it.

| Order | Element | Role | Note |
| --- | --- | --- | --- |
| 1 | `fbLT101_Scale` | Input scaling | Reads raw analog value |
| 2 | `fbLT101_Filt` | Signal filter |  |
| 3 | `fbLIC101_Pid` | PID control | Reads previous-scan SAT (backward wire W-03) |
| 4 | `fbLIC101_Limit` | Output limiter |  |
| 5 | Output element `rLV101_Cmd` | Write valve command | Single writer |

Order numbers can change when elements are added or moved, so store the recorded list with the release and compare it to the project after edits.

---

### Visual Standards for Graphical Elements

| Element | Practice |
| --- | --- |
| Block titles | Show the instance name, and where the tool allows, a short description under it |
| Pin names | Do not hide pin labels. Show every pin that carries a connection |
| Constants | Label with units or meaning in a nearby comment |
| Colors | Use color only as a supplement. Documentation must remain readable in black and white |
| Line styles | Use a distinct style (for example dashed) for backward wires or special signals, and document the legend |
| Comments | Use a consistent style, size, and position relative to the item they describe |
| Page size and zoom | A sheet should be readable at normal zoom without scrolling in both directions |
| Sheet titles | Include a unique title and, where possible, a sheet number |

**Legend example**

| Style | Meaning |
| --- | --- |
| Solid line | Wire carrying a current-scan value |
| Dashed line | Backward wire carrying the previous-scan value |
| Circle on a pin | Negation |
| Boxed note with `W-nn` | Deliberate exception, see exception register |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 330" width="880" height="330" font-family="sans-serif" font-size="12">
<title>Annotated FBD Sheet Layout (svg_diagram)</title>
<text x="440" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Annotated FBD Sheet Layout (svg_diagram)</text>
<rect x="10" y="35" width="860" height="285" rx="4" fill="none" stroke="currentColor" stroke-width="1" />
<text x="20" y="53" font-size="11" fill="currentColor">Sheet LIC101-01 | Level loop LIC101 | Rev 1.2.0 | Spec: Loop sheet LS-101</text>
<line x1="10" y1="60" x2="870" y2="60" stroke="currentColor" stroke-width="1" />

<text x="20" y="82" font-size="11" fill="currentColor">NOTE: Signal conditioning. Live-zero fault forces BAD = TRUE.</text>

<text x="85" y="130" text-anchor="end" fill="currentColor">iLT101_Raw</text>

<line x1="90" y1="126" x2="130" y2="126" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowD)" />

<rect x="130" y="95" width="110" height="65" rx="4" fill="none" stroke="currentColor" stroke-width="2" />

<text x="185" y="120" text-anchor="middle" font-weight="bold" fill="currentColor">fbLT101_Scale</text>

<text x="185" y="138" text-anchor="middle" font-size="11" fill="currentColor">0-27648 to 0-100 %</text>

<line x1="240" y1="126" x2="300" y2="126" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowD)" />
<rect x="300" y="95" width="110" height="65" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="355" y="120" text-anchor="middle" font-weight="bold" fill="currentColor">fbLT101_Filt</text>
<text x="355" y="138" text-anchor="middle" font-size="11" fill="currentColor">Tf = 2 s</text>
<line x1="410" y1="126" x2="470" y2="126" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowD)" />
<rect x="470" y="95" width="120" height="65" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="530" y="120" text-anchor="middle" font-weight="bold" fill="currentColor">fbLIC101_Pid</text>
<text x="530" y="138" text-anchor="middle" font-size="11" fill="currentColor">reverse acting</text>
<line x1="590" y1="126" x2="650" y2="126" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowD)" />
<rect x="650" y="95" width="110" height="65" rx="4" fill="none" stroke="currentColor" stroke-width="2" />
<text x="705" y="120" text-anchor="middle" font-weight="bold" fill="currentColor">fbLIC101_Limit</text>
<text x="705" y="138" text-anchor="middle" font-size="11" fill="currentColor">0-100 %</text>
<line x1="760" y1="126" x2="830" y2="126" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrowD)" />
<text x="835" y="130" fill="currentColor">rLV101_Cmd</text>
<polyline points="760,150 780,150 780,210 500,210 500,160" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arrowD)" />
<rect x="520" y="222" width="250" height="40" rx="3" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="2 2" />
<text x="530" y="239" font-size="11" fill="currentColor">W-03: deliberate backward wire (SAT to TRK).</text>
<text x="530" y="254" font-size="11" fill="currentColor">Previous-scan value, anti-windup. See DR-LIC101.</text>

<text x="20" y="300" font-size="11" fill="currentColor">Order: 1 Scale, 2 Filt, 3 Pid, 4 Limit, 5 Output. Legend: dashed = backward wire. Single writer for rLV101_Cmd.</text>

</svg>

---

### External Documents

#### Loop Sheet (Per Control Loop)

| Field | Content |
| --- | --- |
| Loop tag | `LIC101` |
| Service | Tank T-101 level control |
| Measurement | `LT101`, 0-100 %, 4-20 mA |
| Final element | `LV101`, fail-closed valve |
| Controller action | Reverse acting |
| Tuning | `Kp`, `Ti`, `Td`, sample time |
| Limits | Output 0-100 %, setpoint 10-90 % |
| Alarms | `LAL101`, `LAH101`, `LAHH101` with limits and delays |
| Interlocks | References to the cause-and-effect matrix |
| Modes | Manual, automatic, cascade, with initial mode on start-up |
| Fail-safe behavior | Action on bad signal and on controller fault |
| FBD reference | POU name, sheet number, version |

#### Cause-and-Effect Matrix

| Cause | Effect: stop P-101 | Effect: close XV-101 | Effect: block start | Alarm priority |
| --- | --- | --- | --- | --- |
| E-stop circuit open | X | X | X | Critical |
| P-101 overload | X |  | X | High |
| T-101 level low-low | X |  | X | High |
| T-101 level high-high |  | X |  | High |

Each row should link to the network or POU that implements it, and the diagram comment should cite the matrix row.

#### Traceability Matrix

A traceability matrix connects requirements to implementation and tests.

| Requirement ID | Description | Implemented in | Test case | Result |
| --- | --- | --- | --- | --- |
| REQ-014 | Pump stops on low-low level | `FB_PumpIlk`, network 3 | TC-014 | Pass |
| REQ-021 | Reset requires healthy interlocks | `FB_PumpIlk`, network 4 | TC-021 | Pass |
| REQ-033 | Analog fault forces manual | `FB_PidLoop`, mode logic | TC-033 | Pass |

#### Other Records

- **I/O list**: tag, description, address, signal type, range, unit, polarity, and the variable name used in the program.
- **Alarm list**: tag, limit, delay, priority, and operator action (alarm rationalization follows ISA-18.2 and IEC 62682 practice).
- **Task and cycle-time record**: task name, period, priority, measured execution time at full load.
- **Library register**: library name, version, and the POUs used from it.
- **Exception register**: every deliberate backward wire, manual order change, bypass, force, and unusual parameter, each with an ID, reason, and approver.

---

### Self-Documenting Design

Documentation stays accurate longer when the design itself carries meaning.

| Technique | Effect |
| --- | --- |
| Use function blocks with clear interfaces | The interface is the documentation of behavior |
| Use structures for command, status, and parameters | Wires and declarations read as named groups |
| Expose diagnostic outputs (why a start is blocked, first-out code) | Reduces reliance on external explanation |
| Use named constants | Replaces magic numbers with explained values |
| Keep one function per POU | Header purpose stays short and true |
| Prefer explicit variables for deliberate delays | A stored previous value is visible, while a backward wire is easy to miss |

**Example: Named constants instead of magic numbers**

```iecst
VAR CONSTANT
    LEVEL_HH_PCT      : REAL := 90.0;     // High-high trip limit, % of span
    LEVEL_HYST_PCT    : REAL := 2.0;      // Reset hysteresis, % of span
    LEVEL_TRIP_DELAY  : TIME := T#2s;     // Debounce for slosh, see HAZOP action 14
END_VAR
```

---

### Documentation Workflow

```mermaid
flowchart TD
    A["Change request raised"] --> B["Update specification (loop sheet, C and E matrix)"]
    B --> C["Modify logic and in-project comments"]
    C --> D["Update header history and version"]
    D --> E["Update exception register and order list"]
    E --> F["Peer review of logic and documentation"]
    F --> G{"Review passed?"}
    G -->|"No"| C
    G -->|"Yes"| H["Execute tests and record results"]
    H --> I["Release: archive project, library versions, records"]
```

**Practical rules**

1. **Update documentation in the same change** as the logic. A change is not complete until the comments, header history, and external records match.
2. **Review documentation as part of code review.** Check that comments state intent, that names follow the convention, and that every exception is recorded.
3. **Remove obsolete comments and dead logic.** Commented-out blocks and abandoned networks mislead readers.
4. **Do not comment the obvious.** A comment should add information the symbol does not show.
5. **Store the project in version control** where the tool supports it, and use meaningful commit messages that cite change request IDs.
6. **Archive complete release packages**: project file, library versions, order list, configuration, and test records.

---

### Change History and Version Control

| Practice | Detail |
| --- | --- |
| Semantic version numbers | Use major.minor.patch. A change to a POU interface increments the major version, because every caller is affected |
| Per-POU history | Keep the history in the header, with date, author, change request, and a one-line summary |
| Project-level release notes | List all changed POUs per release and the reason |
| Compare tools | Use the engineering tool's graphical or text comparison where available, and review changed order numbers and parameter values explicitly |
| Export for text-based review | Some tools export projects in text or PLCopen XML form. Graphical layout and order information may not survive export, so test the round trip before relying on it |
| Branching and merging | Graphical projects merge poorly in many tools, so agree on ownership of POUs to avoid simultaneous edits |
| Online change records | Record every online change, because the running program may differ from the archived project until the project is re-saved |

---

### Commissioning and As-Built Documentation

Commissioning produces the final truth about the logic, and the documentation must be updated to match.

1. Mark up the loop sheets and cause-and-effect matrix with actual tuning values, limits, and times.
2. Record scaling verification results (zero, mid, span) for each analog input.
3. Record interlock test results against each cause-and-effect row.
4. Record the measured task execution time and the margin to the period.
5. Remove all forces and record that no forces remain.
6. Save an **as-built archive** of the final project, and verify that the archived project matches the controller by using the tool's compare or checksum feature where available.
7. Hand over operations and maintenance documentation, including interlock lists, alarm lists, and bypass procedures.

---

### Documentation Quality Checklist

| Item | Check |
| --- | --- |
| Header | Purpose, language, version, history, and execution rule present |
| Declarations | Every variable has meaning, unit, range, and polarity |
| Names | Follow the convention and use project tags |
| Networks | Each network or region has an intent comment |
| Exceptions | Backward wires, order changes, bypasses, and defaults are marked and registered |
| Order | Execution order list recorded and matches the project |
| Writers | Each output has a single documented writer |
| Layout | Left-to-right flow, few crossings, connection markers used |
| External records | Loop sheets, cause-and-effect matrix, I/O list, alarm list current |
| Traceability | Every requirement maps to logic and a test |
| Tests | Results recorded with versions and sign-off |
| Cleanup | No dead logic, no obsolete comments, no leftover forces |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Comments that restate the symbol (`AND block`) | Noise, with no added information | Comment intent, assumptions, and references |
| Outdated comments | Readers trust false information | Update comments in the same change as the logic |
| Undocumented backward wires | Reviewers misread a deliberate delay as a bug or miss it entirely | Mark and register every one |
| Unrecorded execution order | Order drifts silently after edits | Store the order list with each release |
| Magic numbers in parameters | Nobody knows why a value was chosen | Use named constants with comments and references |
| Names that hide polarity | Misread interlocks, unsafe wiring decisions | Encode polarity in the name and comment |
| Documentation only in external files | Drawings and documents diverge | Keep intent in the project and cross-reference the external records |
| Dense sheets with long crossing wires | Review errors | Use connection markers, sub-charts, or user-defined function blocks |
| No change history | Cannot trace why logic changed | Maintain header history and release notes |
| Forces left on after testing | Hidden bypasses of logic | Record and clear all forces |
| Library versions not recorded | Behavior changes after a library update | Track the library register with each release |
| Documentation treated as a final step | Incomplete or inaccurate records | Write it alongside the logic and review it with the logic |

---

### Standards and Related Frameworks

- **IEC 61131-3** defines the FBD language, POU structure, and variable declarations, including comment syntax for textual parts.
- **PLCopen Coding Guidelines** give naming, structure, and documentation recommendations for IEC 61131-3 projects.
- **ISA-5.1** defines instrumentation symbols and tag identification used in loop naming and P&ID references.
- **ISA-5.2** defines binary logic diagrams, commonly used to specify interlocks before programming.
- **ISA-18.2 and IEC 62682** govern alarm management documentation, including alarm rationalization and records.
- **IEC 61511 and IEC 61508** place documentation and verification requirements on logic that implements safety functions, which standard-PLC documentation practice alone does not satisfy.
- **ISO 9001 and site quality systems** often define the change control and record retention rules that project documentation must follow.

**Conclusion**

FBD documentation practice records intent, not just structure. Effective documentation combines clear naming, a standard POU header, commented declarations, intent-level network comments, and a registry of every deliberate exception, such as backward wires, manual order changes, and bypasses. It ties the logic to loop sheets, cause-and-effect matrices, and traceable tests, and it is updated in the same change as the logic, reviewed with it, and archived with each release. Because editor features and export formats differ by platform, confirm what your tool supports and keep the essential information inside the project as well as in external records.

**Related Topics**

- PLCopen coding guidelines and project naming standards
- Execution order management and review in CFC editors
- Cause-and-effect matrices and ISA-5.2 binary logic diagrams
- Loop sheets, I/O lists, and instrument index development
- Alarm rationalization and documentation (ISA-18.2 / IEC 62682)
- Version control and release management for PLC projects
- Peer review and code inspection procedures for graphical logic
- Test specifications, factory acceptance testing (FAT), and site acceptance testing (SAT) records
- As-built documentation and handover packages
- Automated documentation generation and cross-reference reports
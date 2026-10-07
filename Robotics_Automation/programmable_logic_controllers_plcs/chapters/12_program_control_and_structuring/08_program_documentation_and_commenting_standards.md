## Program Documentation and Commenting Standards


Program documentation and commenting standards define how a Programmable Logic Controller (PLC) application is described, annotated, and recorded so that engineers, technicians, and future maintainers can understand what the software does, why it does it, and how to change it safely. Documentation exists at several levels: **external documents** (functional specifications, I/O lists, network diagrams, state diagrams), **in-project descriptions** (tag descriptions, routine and block descriptions, rung comments), and **in-code comments** (line and block comments in Structured Text and other languages). A **standard** is an agreed set of rules for naming, commenting, structure, and change recording, applied consistently across a project, a team, or an organization. Good documentation shortens troubleshooting, reduces commissioning errors, supports audits and regulatory compliance, and preserves knowledge when personnel change.

Comment syntax, description fields, documentation export features, and change-tracking tools vary by manufacturer, platform, and software version. Always verify against the documentation for the specific engineering software in use. Documentation supports, but does not replace, correct design, testing, and hardwired safety measures.

### Goals of Documentation

| Goal | Meaning | Practical benefit |
| --- | --- | --- |
| Comprehension | Reader can understand intent without the author | Faster troubleshooting and onboarding |
| Traceability | Requirements link to code, tests, and changes | Audit readiness, controlled change |
| Maintainability | Modifications can be made confidently | Lower lifecycle cost |
| Consistency | Same conventions across all code | Predictable reading and searching |
| Communication | Shared understanding among controls, mechanical, electrical, operations | Fewer misunderstandings |
| Compliance | Evidence for quality and regulatory requirements | Validation and inspection support |
| Knowledge retention | Design rationale survives staff turnover | Reduced dependency on individuals |

### Documentation Hierarchy

```mermaid
flowchart TD
    A[PLC Program Documentation] --> B[External Documents]
    A --> C[Project-Level Documentation]
    A --> D[Code-Level Documentation]
    A --> E[Change and Version Records]
    B --> B1[Functional specification]
    B --> B2[I/O list and wiring references]
    B --> B3[State and sequence diagrams]
    B --> B4[Alarm and interlock matrices]
    B --> B5[Test procedures and records]
    C --> C1[Program and routine descriptions]
    C --> C2[Tag and data type descriptions]
    C --> C3[Task and module configuration notes]
    D --> D1[Rung and network comments]
    D --> D2[Structured Text comments]
    D --> D3[Header comments]
    E --> E1[Revision history]
    E --> E2[Change log]
    E --> E3[Backups and archives]
```

| Level | Typical content | Owner |
| --- | --- | --- |
| External documents | Requirements, design intent, diagrams, test evidence | Project team |
| Project-level | Descriptions attached to programs, routines, blocks, tags, and data types | Programmer |
| Code-level | Comments describing logic purpose and non-obvious decisions | Programmer |
| Records | Revision history, change log, archives | Project owner / configuration manager |

### What to Document

| Item | Content |
| --- | --- |
| Project overview | Machine or process description, scope, controller and software versions, network layout |
| Program structure | Tasks, programs, routines, their purpose, periods, and priorities |
| Modes and sequences | Operating modes, state definitions, transitions, and fault behavior |
| Interfaces | Parameters of functions and function blocks, communications data maps, HMI tag interfaces |
| Data | Tag purpose, units, range, scaling, retention, and ownership |
| Interlocks and alarms | Conditions, severity, reset behavior, and required operator response |
| Startup and restart | Initialization behavior, retained data, and recovery procedures |
| Assumptions and limits | Timing assumptions, hardware dependencies, known constraints |
| Safety-related logic | Identification of safety functions and their verification status |
| Tests | Test cases, expected results, and recorded outcomes |

### Commenting Principles

#### 1. Explain Why, Not Just What

Code shows **what** happens; a comment should capture **why** it happens, especially for non-obvious choices.



```
(* Poor: restates the code *)
counter := counter + 1;       (* add 1 to counter *)

(* Better: states the reason *)
counter := counter + 1;       (* count each good part after the reject gate so the batch total excludes rejects *)
```

#### 2. Keep Comments Accurate and Current

An outdated comment is worse than no comment because it misleads. Update comments in the same edit that changes the code, and review comments during code review.

#### 3. Be Concise and Specific

Use short, precise statements. Avoid vague words such as "stuff," "misc," or "temp fix" without explanation.

#### 4. Do Not Comment Around Bad Code

If a section needs long explanation because it is confusing, first consider restructuring it, renaming tags, or splitting it into a well-named block. Comments should supplement clear code, not compensate for unclear code.

#### 5. Avoid Redundancy and Noise

Do not repeat the tag name or instruction type. Do not leave commented-out code without a stated reason and a removal plan.

| Comment quality | Example |
| --- | --- |
| Poor | `(* motor *)` |
| Poor | `(* set output *)` |
| Acceptable | `(* Run request for Pump 1 *)` |
| Good | `(* Pump 1 runs only if suction valve is proven open, to prevent dry running *)` |

### Comment Syntax by Language

| Language / platform | Single-line | Block / multi-line | Other notes |
| --- | --- | --- | --- |
| IEC 61131-3 Structured Text | `// comment` (widely supported) | `(* comment *)` | `/* ... */` also accepted on some platforms; nesting of `(* *)` may not be supported |
| Instruction List | `(* comment *)` | `(* comment *)` | Comments as bracketed text |
| Ladder Diagram | Rung comment field | Rung comment field | Attached to rungs or networks in the editor |
| Function Block Diagram | Network comment or text box | Network comment or text box | Free-form text objects |
| Sequential Function Chart | Step and transition comments | Action-level comments | Descriptions per step |
| Rockwell Logix ST | `//` | `(* *)` or `/* */` | Rung comments, tag descriptions, routine descriptions |
| Siemens SCL | `//` | `(* *)` | Network titles and comments in LAD/FBD |

[Unverified] Comment delimiters and supported nesting differ by platform; confirm in the vendor manual.

### Header Comments for Programs, Routines, and Blocks

Every routine, function, function block, or Add-On Instruction should begin with a standard header.

**Example (Structured Text Header)**



```
(*==================================================================
  Name        : FB_Motor
  Description : Controls one motor with start/stop, interlocks,
                feedback supervision, and fault latching.
  Version     : 1.2.0
  Author      : J. Smith
  Created     : 2025-03-14
  Modified    : 2026-05-02 by A. Lee - added feedback timeout option
  Task        : Any periodic or continuous task (one instance per task)

  Inputs
    Enable   BOOL  TRUE = block active; FALSE = outputs off, faults reset
    Cmd      UDT_MotorCmd  Start, Stop, Reset, Manual commands
    Cfg      UDT_MotorCfg  StartDelay, FeedbackTimeout, HasFeedback
    Permit   BOOL  Interlock permissive (TRUE = allowed to run)
    FbRun    BOOL  Running feedback from contactor or drive

  Outputs
    OutRun   BOOL  Run command to output mapping layer
    Sts      UDT_MotorSts  Running, Faulted, Ready, State

  Behavior
    - Stop and loss of Permit have priority over Start.
    - Fault latches when feedback is missing after FeedbackTimeout.
    - Reset clears the fault on a rising edge if the cause has cleared.

  Notes / Limitations
    - Not for safety-related shutdown; use hardwired safety circuits.
==================================================================*)
```

| Header field | Purpose |
| --- | --- |
| Name and description | Identifies the unit and states its purpose |
| Version and dates | Ties the text to a release |
| Author and modifier | Identifies who to consult |
| Inputs and outputs | Interface documentation with types, units, and meaning |
| Behavior | Normal, disabled, fault, and restart behavior |
| Notes and limitations | Assumptions, constraints, and safety statements |

### Ladder Diagram Commenting

- Give each rung a **rung comment** describing the rung's purpose and, where useful, its conditions.
- Use short **section comments** (empty rungs containing only a comment) as headings dividing the routine into logical groups.
- Add comments for non-obvious interlocks, timing values, and workaround logic.

**Example**



```
Rung 10 comment:
  "Conveyor 2 runs only when Conveyor 3 downstream is running and not
   faulted, to prevent product buildup at the transfer point."
```

**Key Points**

- Where the software supports it, use rung comments rather than tag descriptions alone, because a tag description follows the tag everywhere but does not explain the logic on a particular rung.
- Keep rung comments to a few sentences; place longer discussions in the design document and reference it.

### Structured Text Commenting

**Example**



```
// ---- Section: Mode selection --------------------------------------
// Auto mode is entered only from Stop with no active faults to ensure
// the machine starts from a known state.
IF ModeReq_Auto AND (State = ST_STOPPED) AND NOT AnyFault THEN
    Mode := MODE_AUTO;
END_IF;

CASE State OF
    ST_IDLE:      // waiting for start command
        ...
    ST_FILL:      // fill valve open until level high or timeout
        ...
END_CASE;
```

**Key Points**

- Use section-divider comments to break long routines into readable parts.
- Comment each `CASE` branch or state with its purpose.
- Comment the end of long nested blocks (for example, `END_IF; // NOT Fault`) only where the nesting is hard to follow.
- Avoid trailing comments that push lines beyond the editor width.

### Tag and Variable Descriptions

Tag descriptions are searchable, appear in cross-references, and often flow to the HMI or SCADA.

| Item | Guidance |
| --- | --- |
| Purpose | State what the tag represents, not its data type |
| Units | Include engineering units (for example, `bar`, `degC`, `L/min`) |
| Range | Give valid minimum and maximum values where relevant |
| Active state | State meaning of TRUE and FALSE for BOOL tags |
| Source / destination | Identify the device, module, or routine that owns the tag |
| Retention | Note if the value is retentive and any reset behavior |

**Example**

| Tag | Description |
| --- | --- |
| `Tank1_Level_Pct` | Tank 1 level, 0 to 100 percent, scaled from LT101 (4 to 20 mA) |
| `Pump1_Run_Cmd` | Pump 1 run command; TRUE = run; from FB_Motor, mapped to %Q0.0 |
| `Cfg_FillTimeout` | Maximum fill time before fault; TIME; range 10 s to 10 min; retentive |

**Key Points**

- Consistent, descriptive tag names reduce the need for comments. Use both together.
- Keep descriptions in the same language and format across the project.
- On platforms where descriptions are stored separately from code, confirm they are included in backups and exports.

### Naming Conventions

Naming conventions are part of documentation because good names document themselves.

| Item | Suggested convention | Example |
| --- | --- | --- |
| Programs and routines | Prefix indicating type and purpose | `P_Line1`, `R_Auto_Sequence` |
| Function blocks / AOIs | `FB_` or `AOI_` prefix | `FB_Motor` |
| Functions | `FC_` prefix or verb-based | `FC_Scale` |
| User-defined types | `UDT_` prefix | `UDT_Valve` |
| Inputs / outputs of blocks | Direction prefix (optional) | `i_Start`, `q_Run` |
| Commands / status | `Cmd_`, `Sts_` | `Cmd_Start`, `Sts_Fault` |
| Configuration | `Cfg_` | `Cfg_StartDelay` |
| Alarms and faults | `Alm_`, `Flt_` | `Alm_HighLevel` |
| Constants | Upper case with underscores | `MAX_RECIPES` |
| Equipment tags | Follow the plant tagging standard (for example, ISA-5.1 style) | `LT101`, `P201` |

**Key Points**

- The specific convention matters less than applying one consistently. Document the convention in the project standard.
- Avoid abbreviations that are not defined in a project glossary.
- Where the plant uses an instrument tag standard, use the same identifiers in the program, drawings, and HMI so that a device can be traced across all documents.

### Project-Level Standards Document

A written programming standard gives every contributor the same rules. Typical contents:

| Section | Content |
| --- | --- |
| Scope and applicability | Which projects and platforms the standard covers |
| Program structure | Task layout, routine organization, execution order |
| Naming | Conventions for tags, routines, blocks, and types |
| Commenting | Required headers, rung comments, tag descriptions, language and style |
| Data handling | Use of user-defined types, scope rules, retention, and units |
| Language use | When to use ladder, FBD, ST, or SFC |
| Error and alarm handling | Standard alarm structure and reset behavior |
| Libraries | Approved blocks and version rules |
| Testing | Required tests and evidence |
| Change control | Revision, approval, and backup procedures |
| Review checklist | Items checked during code review |

Industry guidelines such as the PLCopen coding guidelines provide a starting point for organizations that lack a standard of their own. [Unverified] Confirm the current edition and applicability for the target platform.

### Version Control and Revision History

| Element | Practice |
| --- | --- |
| Revision identifier | Use a scheme such as `Major.Minor.Patch` or a date-based revision |
| Revision history table | Record date, version, author, description of change, and approver |
| Change log | Keep a running log with the reason and affected routines |
| Backup and archive | Store dated copies of the project, ideally in a version control system or controlled repository |
| Online change record | Record any edits made online, then update the offline master |
| Compare tools | Compare the controller program with the archived project before and after changes |
| Release tagging | Label the exact version delivered or commissioned |

**Example (Revision History Table)**

| Version | Date | Author | Change | Approved by |
| --- | --- | --- | --- | --- |
| 1.0.0 | 2025-03-14 | J. Smith | Initial release | M. Jones |
| 1.1.0 | 2025-09-02 | A. Lee | Added feedback timeout option | M. Jones |
| 1.1.1 | 2026-01-20 | A. Lee | Fixed reset edge handling | M. Jones |

**Key Points**

- Every change should be traceable to a reason, such as a defect, a change request, or a new requirement.
- Do not rely on the controller as the only copy of the program. Keep an archived master and confirm that the controller program matches it.
- Some platforms provide project comparison, audit trail, or built-in version control features. [Unverified] Availability depends on the software edition.

### Inline Change Marking

For short-term traceability, some organizations mark modified code with a tagged comment.



```
// 2026-05-02 AL CR-0142: added feedback timeout check (see change request)
```

**Key Points**

- Tie each mark to a change request number or ticket so that the reason is recoverable.
- Remove or consolidate temporary markers when the change is released, and rely on the revision history instead, to avoid cluttering the code.

### Commented-Out Code and Temporary Code

| Practice | Guidance |
| --- | --- |
| Commented-out code | Avoid leaving it in the released program; if retained, state why, who, and when to remove it |
| Temporary bypasses and forces | Document each with reason, owner, date, and removal plan; track in a forces/bypass register |
| TODO markers | Use a consistent tag such as `TODO:` with initials and date, and review before release |
| Debug logic | Isolate in clearly marked sections and remove before release |

Bypasses of interlocks or safety-related functions need formal authorization under the site's management-of-change process.

### Documenting Interfaces and Communications

| Interface | Documentation needed |
| --- | --- |
| Function block / AOI | Parameter table: name, type, direction, units, range, default, meaning |
| HMI / SCADA | Tag list with descriptions, scaling, and access rights |
| PLC-to-PLC or device communications | Address maps, data types, byte and word order, update rates, handshaking |
| Recipes and data tables | Layout, indexing base, valid ranges, ownership |
| Drives and instruments | Parameter settings, telegram or register definitions |

**Example (Communications Map Excerpt)**

| Register | Type | Direction | Description | Units | Scaling |
| --- | --- | --- | --- | --- | --- |
| 40001 to 40002 | REAL (word order AB CD) | Read | Flow rate | m3/h | None |
| 40003 | UINT | Read | Status word | Bits | See status bit table |
| 40010 | INT | Write | Speed setpoint | 0.1 Hz | Raw = Hz x 10 |

### Documenting Sequences and State Machines

State machines are best documented by a diagram and a table, then referenced from the code.

```mermaid
flowchart TD
    S0[State 0: Idle] -->|Start and ready| S10[State 10: Fill]
    S10 -->|Level high| S20[State 20: Heat]
    S20 -->|Temp reached| S30[State 30: Hold]
    S30 -->|Timer done| S40[State 40: Drain]
    S40 -->|Level low| S0
    S10 -->|Fault| S99[State 99: Fault]
    S20 -->|Fault| S99
    S30 -->|Fault| S99
    S40 -->|Fault| S99
    S99 -->|Reset acknowledged| S0
```

**State table**

| State | Name | Outputs active | Exit condition | Next state |
| --- | --- | --- | --- | --- |
| 0 | Idle | None | Start and ready | 10 |
| 10 | Fill | Fill valve | Level high or timeout | 20 or 99 |
| 20 | Heat | Heater | Temperature at setpoint or timeout | 30 or 99 |
| 30 | Hold | Heater (cycling) | Hold timer done | 40 |
| 40 | Drain | Drain valve | Level low | 0 |
| 99 | Fault | None | Reset acknowledged | 0 |

Use named constants for state numbers in code (for example, `ST_FILL := 10`) and include the state number and name in comments.

### Documenting Alarms and Interlocks

| Item | Content |
| --- | --- |
| Alarm ID | Unique identifier |
| Description | What condition is detected |
| Trigger and clear conditions | Setpoints, delays, deadbands |
| Severity | Information, warning, fault, or critical |
| Action | Automatic response and required operator action |
| Reset behavior | Auto-clear, acknowledge, or manual reset |

An **interlock matrix** lists each device against the conditions that permit or inhibit it, giving a single reference for logic reviewers and testers.

### Generated and Exported Documentation

| Output | Use |
| --- | --- |
| Cross-reference report | Where each tag is read or written |
| Tag database export | Review, import to HMI, and documentation |
| Program listing / printout | Design review and archives |
| I/O configuration report | Verification against electrical drawings |
| Block interface reports | Documentation of function blocks and AOIs |
| Documentation generated from structured comments | Some tools extract header or description fields into documents |

**Key Points**

- Printouts and exports are snapshots. Record the program version and date on each one.
- Generated documents are only as good as the descriptions and comments entered in the project.
- [Unverified] Available report types, export formats, and automation features vary by platform.

### Documentation Across the Project Lifecycle

| Phase | Documentation activities |
| --- | --- |
| Specification | Functional specification, I/O list, modes, interlocks, safety requirements |
| Design | Program structure, state diagrams, interface definitions, data model |
| Implementation | Headers, comments, tag descriptions, revision entries |
| Verification | Test procedures, results, defect records |
| Commissioning | As-built updates, tuning values, forced or bypassed items removed and recorded |
| Handover | Final archive, backup, documentation package, training material |
| Maintenance | Change requests, revision history updates, periodic backup checks |

**Key Points**

- Update the documentation to the **as-built** state at commissioning, because site changes commonly alter the design.
- Confirm that the archived program matches the running controller and record the comparison result.

### Documentation Review and Quality Checks

**Review checklist**

1. Each routine, function, and block has a header with purpose, version, and interface.
2. Rungs and code sections have comments that explain intent and non-obvious decisions.
3. Every tag has a description with units and ranges where applicable.
4. Names follow the project convention.
5. Comments match the current code.
6. No unexplained commented-out code, temporary bypasses, or debug logic remains.
7. Interfaces (HMI, communications, drives) are documented and consistent with the code.
8. State diagrams and interlock matrices agree with the implementation.
9. Revision history and change log are up to date, and the archive matches the controller.
10. Safety-related logic is identified and its verification is recorded.

Peer review is an effective way to check whether the documentation is understandable to someone who did not write it.

### Common Errors and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Comments contradict the code | Code changed without updating comments | Update comments in the same change; include in code review |
| Tags have blank descriptions | No standard or enforcement | Require descriptions; use export and check for empty fields |
| Documentation lost after upload | Descriptions or comments not stored in the controller | Keep the offline master with full comments; confirm what is uploaded from the controller |
| Program on controller differs from archive | Undocumented online edits | Use compare tools; update the master after every online change |
| Inconsistent names across the project | No naming standard | Adopt a standard and refactor incrementally |
| Cannot trace why logic exists | Rationale not recorded | Comment reasons; link to change requests and specifications |
| Bypass left in place | No bypass register | Track each bypass with owner, reason, and removal date |
| Interface mismatch with HMI | HMI tags and PLC descriptions maintained separately | Generate one from the other or maintain a shared tag list |
| Excessive comments obscure logic | Noise comments and redundancy | Remove redundant comments; improve naming |
| Different comment language or style | Multiple authors with no standard | Set the language, tone, and format in the standard |

### Best Practices

- Adopt a written programming and documentation standard and apply it to every project.
- Describe **why** decisions were made, not just what the code does.
- Provide a standard header for every program, routine, function, and function block, including the interface.
- Give every tag a meaningful name and a description with units, range, and active state.
- Use rung and section comments to divide long logic into readable parts.
- Keep comments short, accurate, and updated in the same edit as the code.
- Use consistent naming and terminology, tied to plant tag standards and drawings.
- Document state machines with diagrams and tables, and use named constants for states.
- Record revisions, change reasons, and approvals, and keep controlled archives.
- Track temporary bypasses, forces, and debug code in a register, and remove them before release.
- Update documentation to as-built at commissioning and verify that the archive matches the controller.
- Review documentation as part of code review and factory and site acceptance testing.
- Identify safety-related logic clearly, and keep hardwired and certified safety functions documented separately under the applicable standards.

**Conclusion**

Program documentation and commenting standards make PLC software understandable, traceable, and maintainable throughout its life. Effective documentation combines external design documents, descriptive tags and headers, purposeful comments that explain intent, consistent naming, and disciplined revision control. Comments should stay accurate and concise, interfaces and state machines should be recorded in tables and diagrams, and temporary code and bypasses must be tracked and removed. Because comment syntax, description storage, and change-tracking tools differ by vendor, engineers should confirm platform-specific behavior, define a project standard, and verify through review that the documentation matches the delivered and running program.

**Related Topics**

- Structured programming principles for PLC applications
- Modular and reusable code design
- User-defined function blocks and Add-On Instructions
- Naming conventions and tag standards (ISA-5.1, plant tagging)
- PLCopen coding guidelines and company programming standards
- Version control and change management for PLC software
- Management of change (MOC) and bypass control
- Functional specifications, I/O lists, and interlock matrices
- Factory and site acceptance testing documentation
- Alarm management and documentation (ISA-18.2)
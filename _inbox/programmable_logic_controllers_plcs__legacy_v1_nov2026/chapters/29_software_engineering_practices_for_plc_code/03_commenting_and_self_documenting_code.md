## Commenting and Self Documenting Code


### Overview

**Commenting** is the practice of adding human-readable explanatory text to PLC source code, and **self-documenting code** is the practice of structuring names, types, and logic so that the code explains *what* it does without needing extra text. In PLC engineering, the two are complementary: self-documenting techniques carry the *what* and *how*, and comments carry the *why*, the constraints, and the context that code alone cannot express.

PLC programs have characteristics that raise the stakes for good documentation:

- They control physical machinery, so a misunderstanding can cause equipment damage, product loss, or injury.
- They are maintained for decades, often by technicians working online at 3 a.m. during a line-down event.
- They are written in several languages (Ladder Diagram, Structured Text, Function Block Diagram, Sequential Function Chart, Instruction List) with different commenting mechanisms.
- Logic is frequently modified in the field, so comments drift out of sync with behavior.

**Key Points**

- Prefer code that needs no comment; add comments for intent, rationale, assumptions, and hazards.
- A comment that contradicts the code is worse than no comment. Treat comments as part of the code and review them in the same change.
- Comment *why*, not *what*. Restating the instruction adds noise.
- Documentation lives at several levels: project, program, routine/block, rung/section, and tag. Each level has a different job.
- Comment mechanisms, character limits, and display behavior vary by platform and software version. Verify against your vendor's documentation.

### Philosophy: Comments Versus Self-Documenting Code

| Aspect | Self-documenting code | Comments |
| --- | --- | --- |
| Primary job | Convey what and how | Convey why, context, constraints, warnings |
| Stays in sync with logic | Yes, because it *is* the logic | Only if maintained deliberately |
| Visible online | Always | Platform-dependent |
| Cost of staleness | Low | High, since a stale comment misleads |
| Captures history and rationale | Poorly | Well |
| Captures regulatory or process intent | Poorly | Well |

A useful guideline is a three-step ordering of effort:

1. **Rename or restructure first.** If a comment is needed to explain a cryptic name, fix the name.
2. **Extract next.** If a block needs a comment to explain its purpose, move it into a named function, function block, or Add-On Instruction.
3. **Comment last.** Use comments for what remains: intent, rationale, assumptions, and warnings.

```mermaid
flowchart TD
    A["Reader is confused by a piece of logic"] --> B{"Is the confusion about a name?"}
    B -- Yes --> C["Rename the tag or variable"]
    B -- No --> D{"Is the confusion about a block of logic?"}
    D -- Yes --> E["Extract into a named routine, FB, or AOI"]
    D -- No --> F{"Is the confusion about WHY?"}
    F -- Yes --> G["Add a rationale comment"]
    F -- No --> H["Add an assumption, units, or warning comment"]
    C --> I["Re-read: is it now clear?"]
    E --> I
    G --> I
    H --> I
    I -- No --> A
    I -- Yes --> J["Done"]
```

### Self-Documenting Techniques

#### 1. Descriptive, Convention-Based Names

A name should convey meaning, role, and (where helpful) units. A **tag naming convention** is a documented rule set governing how names are composed (area, equipment, function, role). Names built from such a convention document themselves.

| Cryptic | Self-documenting | What improved |
| --- | --- | --- |
| `B3:0/1` | `Fill_Vlv01_Open_Cmd` | Function and role are visible |
| `T4:3` | `Fill_Seq_StepTimeout_Tmr` | Purpose is visible |
| `N7:5` | `Mix_Tank01_Level_SP_Pct` | Role and unit are visible |
| `Flag2` | `Pack_Line_Starved` | Meaning, not a number |
| `Temp` | `Oven01_Zone2_Tmp_PV_degC` | Source, role, and unit are visible |

Include engineering units in a suffix or a documented property (`_ms`, `_degC`, `_bar`, `_Pct`). Unit confusion (seconds versus milliseconds, bar versus psi) is a classic source of commissioning errors.

#### 2. Named Constants Instead of Magic Numbers

A **magic number** is an unexplained literal embedded in logic.

**Example**

Poor:

```iecst
IF Tank_Level_PV > 87.5 THEN
    Inlet_Vlv_Close_Cmd := TRUE;
END_IF;

Delay_Tmr(IN := Pump_Run_Cmd, PT := T#4S500MS);
```

Self-documenting:

```iecst
VAR CONSTANT
    c_Level_InletClose_Pct : REAL := 87.5;   // Close inlet before overflow switch at 95 %
    c_Pump_PrimeTime       : TIME := T#4S500MS;   // Seal flush time per pump datasheet
END_VAR

IF Tank_Level_PV > c_Level_InletClose_Pct THEN
    Inlet_Vlv_Close_Cmd := TRUE;
END_IF;

Delay_Tmr(IN := Pump_Run_Cmd, PT := c_Pump_PrimeTime);
```

Constants make intent searchable, allow one-place changes, and give a natural home for the rationale comment.

#### 3. Enumerations Instead of Coded Integers

An **enumeration (enum)** is a named set of integer-backed values.

Poor:

```iecst
CASE Machine_State OF
    0: ;
    1: Start_Seq();
    2: Run_Seq();
    9: Fault_Handler();
END_CASE;
```

Self-documenting:

```iecst
TYPE E_MachineState :
(
    State_Idle    := 0,
    State_Starting := 1,
    State_Running := 2,
    State_Faulted := 9
);
END_TYPE

CASE Machine_State OF
    E_MachineState.State_Idle:     ;
    E_MachineState.State_Starting: Start_Seq();
    E_MachineState.State_Running:  Run_Seq();
    E_MachineState.State_Faulted:  Fault_Handler();
END_CASE;
```

Enum syntax differs between platforms. Some environments use plain `DINT` constants or a dedicated enumeration type. Check your platform.

#### 4. Intermediate Boolean Variables for Complex Conditions

Name sub-conditions so the final condition reads like a sentence.

Poor:

```iecst
IF (Pump_Fb AND NOT Pump_Flt AND Press_PV > 2.0 AND NOT Estop_Active AND Mode = 2) THEN
    Valve_Open_Cmd := TRUE;
END_IF;
```

Self-documenting:

```iecst
Pump_Is_Healthy := Pump_Fb AND NOT Pump_Flt;
Pressure_Is_Adequate := Press_PV > c_MinPressure_bar;
Machine_In_Auto := Mode = E_Mode.Auto;
Safe_To_Open := Pump_Is_Healthy AND Pressure_Is_Adequate AND Machine_In_Auto AND NOT Estop_Active;

IF Safe_To_Open THEN
    Valve_Open_Cmd := TRUE;
END_IF;
```

Intermediate variables also help online debugging, because each named condition can be monitored individually.

#### 5. Small, Single-Purpose Blocks

A function block, function, or AOI that does one thing and is named for it (`FB_Valve2Pos`, `FC_ScaleAnalog`) replaces paragraphs of explanation. A reader sees the call and understands the intent; the internals are documented once, in the block header.

#### 6. Types That Carry Meaning

Use **user-defined types (UDTs)** or structures to group related data (`Cmd`, `Sts`, `Cfg` members). The structure itself documents which values are commands, which are statuses, and which are configuration.

#### 7. Consistent Structure

Use the same routine order, same section layout, and same block template everywhere. Predictable structure lets a reader find the interlock logic or the alarm section without reading everything.

### Types of Comments

| Type | Purpose | Example |
| --- | --- | --- |
| Header / banner | Identify a program, routine, or block, with purpose and interface | Block description and parameter table |
| Section | Divide a long routine into labeled regions | `// ---- Interlocks ----` |
| Rung / network | Explain the intent of one logical unit | "Starts feed pump when tank is below low level and supply valve is proven open" |
| Inline | Clarify one line or one expression | `// 0.0689476 converts psi to bar` |
| Rationale | Record why a decision was made | "Delay avoids contactor chatter on weak supply" |
| Warning | Flag a hazard or a non-obvious side effect | "WARNING: forcing this output bypasses the guard interlock" |
| Assumption | State what the logic relies on | "Assumes sensor is wired normally closed" |
| TODO / FIXME | Mark known incomplete work | `// TODO(JS, 2025-03): add feedback timeout` |
| Change log | Record modifications | Date, author, reason, reference |
| Tag description | Describe a variable's meaning and units | "Tank 1 level, 0 to 100 percent of calibrated span" |

### Good Versus Poor Comments

| Poor (restates the code) | Better (adds information) |
| --- | --- |
| `// Set Pump_Run to TRUE` | `// Run pump only after discharge valve is proven open to avoid deadheading` |
| `// Add 1 to counter` | `// Count only rising edge of case-present sensor to avoid double counts on bounce` |
| `// Timer` | `// 3 s debounce, matches photoeye datasheet recovery time` |
| `// Check level` | `// Level above 95 % trips the independent overflow switch; stop filling at 87.5 %` |
| `// Fault bit` | `// Latched until operator reset; does not clear automatically on feedback recovery` |

**What a comment should answer**

- Why does this exist?
- Why this value, this order, this delay?
- What would break if it were changed?
- What does it assume about the machine or the wiring?
- What is the unit?

### Documentation Levels

```mermaid
flowchart TB
    A["Project level: README, architecture, I/O list, naming standard"]
    B["Program / task level: purpose, scan class, interfaces"]
    C["Routine / block level: header comment, parameters, behavior"]
    D["Rung / network / section level: intent of each logical unit"]
    E["Line / expression level: units, constants, edge cases"]
    F["Tag level: description, units, scaling, ranges"]
    A --> B --> C --> D --> E
    C --> F
```

#### Project Level

Keep a short document (kept in version control next to the project) covering:

- Purpose and process overview
- Controller and network topology
- Task and scan configuration
- Naming convention and abbreviation dictionary
- Program and routine map
- Operating modes and state model
- Known limitations and deviations from standards
- Contact and ownership information

#### Block or Routine Header Template

A consistent header is the single most valuable commenting practice for reusable code.

**Example**

```iecst
(*==============================================================================
 BLOCK     : FB_Valve2Pos
 PURPOSE   : Control a two-position (open/close) valve with limit switch feedback
             and travel-time supervision.
 CONTEXT   : Used for all on/off process valves in Fill and Mix areas.

 INPUTS
   i_Cmd_Open      : BOOL   TRUE requests the valve to open; FALSE requests close.
   i_Fb_Open       : BOOL   TRUE when open limit switch is made.
   i_Fb_Closed     : BOOL   TRUE when closed limit switch is made.
   i_Ok_Interlock  : BOOL   TRUE when all interlocks permit opening.
   i_Cmd_Reset     : BOOL   Rising edge clears a latched travel fault.

 OUTPUTS
   o_Do_Open       : BOOL   Solenoid output; energized to open (spring return).
   o_Sts_Open      : BOOL   Valve confirmed fully open.
   o_Sts_Closed    : BOOL   Valve confirmed fully closed.
   o_Sts_Faulted   : BOOL   Travel time exceeded; latched until reset.

 PARAMETERS
   c_TravelTime    : TIME   Maximum time allowed for travel (default T#5S).

 BEHAVIOR
   - Output energizes only while command and interlock are both TRUE.
   - Loss of interlock closes the valve immediately.
   - A travel fault de-energizes the output and holds until reset.

 ASSUMPTIONS
   - Limit switches are wired normally open and close when the target position
     is reached.
   - Solenoid is spring-return (fail-closed).

 CHANGE LOG
   Rev  Date        Author  Description
   1.0  2025-01-14  AB      Initial release.
   1.1  2025-03-02  CD      Added travel-time supervision (ref CR-0412).
==============================================================================*)
```

Keep the change log short and meaningful. If the project is under version control, the commit history is the authoritative log and the header need only reference change request identifiers.

### Language-Specific Commenting

#### Structured Text (ST)

IEC 61131-3 defines two comment forms:

```iecst
// Single-line comment (widely supported; not defined in the base standard text,
// but implemented by most vendors)

(* Block comment, may span
   several lines *)
```

Behavior note: in the IEC standard text, the `(* ... *)` form is the defined comment syntax. Other forms such as `//` and `/* ... */` are common vendor extensions. Nested block comments are handled differently by different compilers, so avoid nesting.

Best practices for ST:

- Use `//` for short end-of-line notes and `(* *)` for headers.
- Align end-of-line comments in a column for readability.
- Separate logical paragraphs with a blank line and a one-line section comment.
- Do not comment out large blocks of dead code and leave them in. Delete them and rely on version control.

```iecst
// ---- Permissives ----------------------------------------------------
Pump_Permissive := Suction_Valve_Open_Fb      // proven open, not just commanded
                   AND NOT Tank_Level_LoLo    // dry-run protection
                   AND Motor_Ready;           // breaker closed, no overload

// ---- Run command ----------------------------------------------------
Pump_Run_Cmd := Sequence_Run_Req AND Pump_Permissive;
```

#### Ladder Diagram (LD)

Ladder is graphical, and commenting is usually done through **rung comments** (text attached above a rung), **instruction or contact comments**, and **tag descriptions**. The exact features differ by platform.

Guidelines for ladder:

- Give every rung that is not trivial a rung comment describing intent in plain language.
- Describe the rung's purpose, not each element ("Start fill when permissives are met and operator requests fill").
- Use rung comments to describe sequence logic in the order a process engineer would describe it.
- Keep one idea per rung. A rung that needs a paragraph to explain should be split.
- Prefer meaningful tag names and descriptions so contacts and coils label themselves on screen.
- Place section-header rungs or dedicated comment-only rungs where the platform supports them, to divide a routine into regions.

Rung comment example:

```plaintext
Rung 12:  Fill valve 01 open command
  Opens the fill valve when the fill sequence is in the FILLING step, the tank
  is below the high-level setpoint, and all fill interlocks are satisfied.
  Closes immediately if any interlock drops. Overfill is also protected by an
  independent hardwired level switch.

  --[ Seq_Fill_Step_Filling ]--[ Tank01_Level_BelowHigh ]--[ Fill_Interlocks_Ok ]--( Fill_Vlv01_Open_Cmd )--
```

#### Function Block Diagram (FBD)

- Label each block instance with a meaningful name.
- Add comment boxes or text annotations near groups of blocks that form a function (for example, "Pressure loop with output clamp").
- Avoid crossing wires; use named connectors or variables to carry signals between distant parts, and name them clearly.
- Document each block's parameter values where they are not obvious (for example, PID tuning parameters and their units).

#### Sequential Function Chart (SFC)

- Name each step for the process state it represents (`Step_Filling`, `Step_Draining`), not by number.
- Name each transition for the condition that triggers it (`Tran_LevelHigh`).
- Add a comment to each transition stating the physical condition and any timeout.
- Document the actions associated with each step, including entry, active, and exit behavior.

#### Instruction List (IL)

Instruction List is deprecated in the current edition of IEC 61131-3 [Inference: based on the standard's third edition; confirm against the edition your platform supports], but legacy IL still exists in the field. Comment generously, because IL has the least inherent readability. Comment every group of instructions and the purpose of each register or accumulator use.

### Tag Descriptions and Metadata

Many platforms store a **description** per tag and surface it in the editor, in cross-references, in HMI/SCADA tag browsers, and in exports. A good tag description is short, specific, and consistent.

| Element | Example |
| --- | --- |
| Meaning | "Mixing tank 01 level" |
| Units and range | "0 to 100 percent of calibrated span" |
| Source | "From LT-101 via AI card" |
| Behavior notes | "Held at last good value for 5 s on sensor fault" |

Description template: `<What> (<unit>, <range>) [<source or note>]`

Example: `Tank 01 level (Pct, 0-100) [LT-101, 4-20 mA]`

Do not duplicate the tag name in the description ("Pump 1 run command" for `Pump01_Run_Cmd` adds nothing). Add the information the name cannot carry: unit, range, source, behavior, and safety note.

### Commenting Safety-Related and Critical Logic

Logic that protects people, equipment, or product deserves the most careful documentation.

- State the hazard being mitigated and the reference (risk assessment, safety requirement specification, standard clause).
- Document the expected safe state of each output on loss of power, loss of signal, and fault.
- Document any bypass, override, or maintenance mode, who may use it, and how it is cleared.
- Mark logic that must not be modified without re-validation.
- Record references to proof-test and validation records.

```iecst
(* SAFETY NOTE: This interlock prevents the agitator starting while the
   access hatch is open (risk assessment RA-014, hazard H-07).
   The hardwired guard switch is the primary protection; this logic is
   a secondary, non-safety-rated permissive.
   Changes to this logic require review by the safety engineer. *)
Agit_Start_Permissive := Hatch_Closed_Fb AND NOT Estop_Active;
```

Comments are documentation, not a substitute for a validated safety design. Safety-rated functions must follow the applicable functional safety standards (for example IEC 61508, IEC 62061, ISO 13849) and the controller's safety programming rules.

### Comments and Change Management

Comments should evolve with the code.

- **Update comments in the same change as the logic.** Make "Are the comments still true?" a code review checklist item.
- **Remove dead code instead of commenting it out.** Version control preserves history.
- **Avoid dated "was/is" narratives in code** (`// changed from 5 s to 8 s on 2024-06-02`). Put history in the commit message or change log.
- **Link to external records** using identifiers (change request number, ticket number, drawing number) rather than copying long text into code.
- **Use consistent markers** (`TODO`, `FIXME`, `HACK`, `NOTE`, `WARNING`) so they can be searched.

| Marker | Meaning |
| --- | --- |
| `TODO` | Planned work not yet done |
| `FIXME` | Known defect needing correction |
| `HACK` | Workaround that should be revisited |
| `NOTE` | Important clarification |
| `WARNING` | Hazard or dangerous side effect |

### Comment Density and Style Rules

There is no universal "correct" comment density. [Inference] Dense logic and safety logic generally warrant more comments, and straightforward, well-named logic warrants fewer. A practical rule set:

1. Every program, routine, and block has a header.
2. Every non-trivial rung, network, or paragraph has a statement of intent.
3. Every constant and configuration parameter has a unit and a rationale.
4. Every workaround, bypass, or non-obvious ordering has a rationale comment.
5. Trivial logic with clear names has no comment.
6. Write comments as complete, precise sentences in a single agreed language, with consistent terminology (use the same term for the same thing).
7. Keep comment lines to a reasonable length so they do not wrap or scroll off the editor.
8. Avoid humor, blame, opinions about the original author, and obscure jargon.
9. Do not comment with names of individuals as the sole explanation; reference tickets or roles.
10. Use only characters the platform and downstream tools handle reliably (plain ASCII is safest for exports and version-control diffs).

### Worked Example: Before and After

**Example**

A conveyor jam-detection routine written with no discipline:

```iecst
IF I1 AND NOT I2 THEN
    T1(IN := TRUE, PT := T#3S);
ELSE
    T1(IN := FALSE);
END_IF;
IF T1.Q THEN
    M5 := TRUE;
END_IF;
IF I9 THEN
    M5 := FALSE;
END_IF;
Q4 := NOT M5 AND M1;
```

The same logic after applying self-documenting techniques and purposeful comments:

```iecst
(* ---------------------------------------------------------------------------
   Conveyor 01 jam detection
   A jam is declared when the motor is commanded on, the infeed photoeye has
   been blocked, but the discharge photoeye has not seen product within the
   allowed transit time. The jam latches until the operator resets it, so
   the conveyor cannot restart unattended.
--------------------------------------------------------------------------- *)

VAR CONSTANT
    c_JamDetectTime : TIME := T#3S;   // Transit time at rated speed + 1 s margin
END_VAR

// Product entered but has not arrived at discharge
Conv01_Product_InTransit := Conv01_Infeed_Blocked_Fb AND NOT Conv01_Discharge_Blocked_Fb;

Conv01_JamDetect_Tmr(IN := Conv01_Product_InTransit, PT := c_JamDetectTime);

// Latch the jam. Latched (not momentary) so the stop is not lost if product
// shifts and clears the sensors by itself.
IF Conv01_JamDetect_Tmr.Q THEN
    Conv01_Jam_Latched := TRUE;
END_IF;

// Operator reset from the local panel clears the latch
IF Conv01_Reset_PB_Pressed THEN
    Conv01_Jam_Latched := FALSE;
END_IF;

// Run only when requested and not jammed
Conv01_Motor_Run_Cmd := Conv01_Run_Req AND NOT Conv01_Jam_Latched;
```

The improved version needs fewer comments to explain *what* happens, because names carry that, and uses the comments that remain for rationale (latched on purpose, margin on the timer, restart protection).

### Tooling and Automation

| Tooling | Use |
| --- | --- |
| Editor tag-description and rung-comment views | Review comments alongside logic |
| Export to text or XML (platform-dependent) | Enables scripted checks and documentation generation |
| Static analysis / code linting tools | Detect missing headers, magic numbers, unused tags, naming violations (capabilities vary by tool and vendor) |
| Version control (Git or similar) with text-based exports | Track comment changes and review diffs |
| Documentation generators | Produce reference documents from structured block headers |
| Pre-commit hooks / CI scripts | Enforce comment rules automatically |

**Example**

A minimal script to find magic numbers and missing block headers in exported Structured Text files:

```python
import re
import sys
from pathlib import Path

HEADER = re.compile(r"^\s*\(\*[=\-]*\s*\n?.*(BLOCK|PURPOSE)", re.IGNORECASE | re.DOTALL)
MAGIC = re.compile(r"(?<![\w.])(?!0\b|1\b)\d+(\.\d+)?(?![\w.])")
CONST_LINE = re.compile(r":=\s*[\d.]+\s*;.*//")  # constants with a trailing comment


def check_file(path: Path):
    text = path.read_text(encoding="utf-8", errors="replace")
    issues = []

    if not HEADER.search(text[:1500]):
        issues.append("no block header comment found near top of file")

    in_const = False
    for n, line in enumerate(text.splitlines(), start=1):
        stripped = line.strip()
        if stripped.startswith("VAR CONSTANT"):
            in_const = True
            continue
        if in_const and stripped.startswith("END_VAR"):
            in_const = False
            continue
        if in_const or stripped.startswith("//") or stripped.startswith("(*"):
            continue
        code = stripped.split("//")[0]
        if "T#" in code:
            issues.append(f"line {n}: literal time value in logic -> use a named constant")
        elif MAGIC.search(code) and ":=" in code:
            issues.append(f"line {n}: possible magic number -> {stripped}")
    return issues


def main(folder):
    total = 0
    for p in sorted(Path(folder).rglob("*.st")):
        for issue in check_file(p):
            print(f"{p}: {issue}")
            total += 1
    print(f"{total} issue(s) found")
    sys.exit(1 if total else 0)


if __name__ == "__main__":
    main(sys.argv[1])
```

This is a heuristic starting point. It will produce false positives and negatives, and real exports vary by vendor, so adapt the patterns to your environment.

### Common Anti-Patterns

| Anti-pattern | Problem | Better practice |
| --- | --- | --- |
| Comment restates code | Noise; doubles maintenance | Explain intent or remove |
| Stale comment | Misleads the reader | Update with the logic; review comments in code review |
| Commented-out code left in place | Clutters, confuses intent | Delete; use version control |
| No comments on complex logic | Reader must reverse-engineer | Header and rationale comments |
| Over-commenting every line | Hides important comments | Comment by exception |
| Cryptic names plus long comments | Fixes the symptom, not the cause | Rename and restructure |
| Magic numbers | Hidden meaning, hard changes | Named constants with units |
| Blame or humor comments | Unprofessional, ages poorly | Neutral, factual statements |
| Comments only in one person's native language with no agreed standard | Barrier for the wider team | Agree on one language and terminology |
| History written as prose in code | Becomes outdated | Use change log and version control |
| Documentation only in a separate file | Drifts from the code | Keep key documentation next to the code |
| Undocumented overrides or bypasses | Safety and maintenance hazard | Warn, justify, and reference procedure |

### Review Checklist

- [ ] Does every program, routine, and reusable block have a header describing purpose, interface, and assumptions?
- [ ] Are names descriptive and convention-based, with units where relevant?
- [ ] Are magic numbers replaced by named constants with a rationale?
- [ ] Are coded integers replaced by enumerations or named constants?
- [ ] Are complex conditions broken into named intermediate variables?
- [ ] Does every non-trivial rung, network, or section state its intent?
- [ ] Do comments explain *why*, not just *what*?
- [ ] Are all comments consistent with the current logic?
- [ ] Is commented-out code removed?
- [ ] Are bypasses, forces, overrides, and safety-relevant logic clearly marked and referenced?
- [ ] Do tags that surface in HMI, alarms, or historians have descriptions with units and range?
- [ ] Are TODO and FIXME markers tracked and not left indefinitely?
- [ ] Are change records captured in version control or the change log?

**Conclusion**

Good PLC documentation is built in layers. Self-documenting techniques (descriptive names, named constants, enumerations, intermediate variables, small single-purpose blocks, structured types) make the code explain *what* it does and stay correct as it changes. Comments then supply what code cannot: why a design choice was made, which assumptions it relies on, what hazards surround it, and what units apply. Together with consistent headers, tag descriptions, and project-level documentation, they let a maintainer who has never seen the project diagnose and change it safely. Comment syntax and editor features differ across platforms and versions, so confirm the specifics for your environment and encode the team's rules into templates, code review checklists, and automated checks.

**Related Topics**

- Tag Naming Conventions
- Program Structure and Modularity
- Function Block and Add-On Instruction Library Design
- User-Defined Data Types and Structured Data Design
- Code Review Checklists and Peer Review Practices
- Static Analysis and Linting for PLC Code
- Version Control and Change Management for PLC Projects
- Functional Specifications and Design Documentation
- Safety Logic Documentation and Validation (IEC 61508, ISO 13849)
- Automatic Documentation Generation from PLC Projects
- I/O List and Drawing Cross-Referencing
- Operator and Maintenance Handover Documentation
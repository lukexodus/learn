## Rung Comments and Documentation


### Overview

**Rung comments and documentation** are the human-readable layers that explain *why* a ladder program does what it does. The ladder instructions tell the controller what to execute. Comments, tag descriptions, naming conventions, and external documents tell the next person (a maintenance technician at 3 a.m., a commissioning engineer, an auditor, or the original author returning after two years) what the logic is *intended* to do, what assumptions it makes, and what must not be changed carelessly.

Good documentation is not decoration. It reduces troubleshooting time, prevents unsafe edits, supports regulatory and quality requirements, and makes handover between teams practical.

This reference covers:

- The documentation hierarchy (project, program, routine, rung, instruction, tag).
- Rung comment content, style, and templates.
- Tag naming conventions and tag/address descriptions.
- Section, routine, and program headers.
- Documenting rung-order dependencies, dominance, and safety-related logic.
- Revision history and change management.
- External documentation: I/O lists, cause-and-effect matrices, functional specifications, and operator references.
- Platform behavior: where comments are stored, whether they download to the controller, import/export, and printing.
- Common mistakes and a review checklist.

**Key Points**

- A comment should explain **intent and reasoning** (the *why*), not repeat what the contacts and coils already show (the *what*).
- Documentation exists at multiple levels. Rung comments, tag descriptions, routine headers, and external documents each serve a different reader and purpose.
- Consistent **naming conventions** carry a large share of the documentation burden, so a good tag name often replaces a comment.
- **Rung-order dependencies, set/reset dominance, one-shot usage, timing assumptions, and safety-related logic** are the highest-value things to document because they are invisible in the ladder graphic.
- A stale or wrong comment is worse than no comment. Comments must be updated in the same change as the logic they describe.
- Where comments live varies by platform: some are stored in the project file and download to the controller, some are stored only in the offline project, and some can be stripped or lost on upload. Verify behavior for your platform and keep the offline project as the master copy.
- Documentation should be treated as a controlled deliverable, with version control, review, and a defined update process.

### Prerequisite Refreshers

- **Rung:** One horizontal line of ladder logic containing input conditions (contacts) on the left and one or more output instructions (coils, timers, data operations) on the right. Rungs are the unit that rung comments attach to.
- **Tag (symbol):** A named reference to a memory location or I/O point (for example `Pump1_Run_Cmd`). Tags can carry a description and, on many platforms, other metadata such as units or engineering ranges.
- **Cross-reference:** A report listing every place in the program where a tag is read or written. It is the primary tool for verifying that documentation matches actual usage.
- **Routine / Program Organization Unit (POU) / Block:** A named container of logic (subroutine, function block, or organization block, depending on platform).
- **Offline vs online project:** The offline project is the file on an engineering workstation. The online project is the program currently running in the controller. Comments may or may not exist in both.

### The Documentation Hierarchy

Documentation works best as a set of layers, each answering a different question for a different reader.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-label="Documentation hierarchy (svg_diagram)">
<title>Documentation Hierarchy (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="monospace" font-size="15" fill="currentColor">Documentation Hierarchy (svg_diagram)</text>
<g fill="none" stroke="currentColor" stroke-width="2">
<rect x="40" y="45" width="680" height="40" rx="5" />
<rect x="80" y="95" width="600" height="40" rx="5" />
<rect x="120" y="145" width="520" height="40" rx="5" />
<rect x="160" y="195" width="440" height="40" rx="5" />
<rect x="200" y="245" width="360" height="40" rx="5" />
</g>
<g font-family="monospace" font-size="12" fill="currentColor" text-anchor="middle">
<text x="380" y="70">Project level: functional spec, I/O list, revision history</text>
<text x="380" y="120">Program / Routine level: purpose, scope, owner, called-by</text>
<text x="380" y="170">Section level: banner comments grouping related rungs</text>
<text x="380" y="220">Rung level: intent, assumptions, ordering, hazards</text>
<text x="380" y="270">Tag level: name, description, units, range, owner</text>
</g>
</svg>

| Level | Reader's question | Typical content |
| --- | --- | --- |
| Project | What does this system do, and how is it organized? | Functional description, I/O list, network map, revision log |
| Program / routine | What is this unit responsible for? | Purpose, inputs and outputs, callers, owner, revision |
| Section | Which rungs belong together? | Banner comment naming the function (permissives, commands, outputs) |
| Rung | Why is this logic written this way? | Intent, conditions, special behavior, ordering notes |
| Tag | What is this signal exactly? | Description, engineering units, normal state, source, writer |

### Rung Comments

#### Purpose of a Rung Comment

A rung comment attaches text to a single rung (or a small group of rungs). It should answer questions the ladder graphic cannot:

1. **What is this rung's job** in the process or machine?
2. **Why** is a condition present (especially a non-obvious one)?
3. **What assumptions** does it make (timing, scan order, field wiring)?
4. **What must be preserved** if someone edits it?

#### What to Write and What to Avoid

| Weak comment (restates the logic) | Strong comment (explains intent) |
| --- | --- |
| `Start button AND not stop = motor` | `Seal-in start/stop for Pump 1. Stop is wired NC, so a broken wire stops the pump (fail-safe).` |
| `Timer 5 seconds` | `5 s on-delay lets the discharge valve fully open before the pump starts. Valve stroke time measured at 3.5 s during commissioning.` |
| `Latch fault` | `Latch no-feedback fault. Reset requires cause cleared AND a fresh reset pulse, so a held reset button cannot mask a recurring fault.` |
| `One-shot` | `Rising-edge pulse used by the counter and the alarm log. Must stay ABOVE both consumers (see Rung Order note).` |
| `Compare level` | `Hysteresis: start filling at or below Low_SP, stop at or above High_SP. Deadband prevents short-cycling.` |

#### Elements of a Good Rung Comment

A useful comment is short, specific, and written for a reader who has not seen the design discussions. Consider including, when relevant:

- **Function:** a one-line statement of what the rung accomplishes.
- **Rationale:** the reason for any condition that is not self-evident.
- **Assumptions:** field device behavior, wiring convention (NC or NO), response times.
- **Dependencies:** rung order, one-shot pairing, other routines that write or read the same tags.
- **Warnings:** hazards, safety relevance, or "do not modify without review".
- **Reference:** a pointer to a drawing, functional spec section, or change request number.

#### Rung Comment Template

```text
FUNCTION : <one-line purpose>
WHY      : <reason for non-obvious conditions>
ASSUMES  : <timing, wiring, field behavior>
DEPENDS  : <rung order, shared tags, other routines>
WARNING  : <hazards, safety relevance>
REF      : <drawing / spec section / change request>
```

Not every rung needs every field. Most need only `FUNCTION`, and the rest are added where they add information.

#### Example: Documented Seal-In Rung

```text
 Rung 12
 Comment:
   FUNCTION : Run command for Transfer Pump 1 (seal-in, stop-dominant).
   WHY      : Stop_OK and OL_OK are in series AFTER the start/seal branch, so
              any of them dropping the rung releases the seal-in.
   ASSUMES  : Stop pushbutton wired normally closed (broken wire = stop).
   WARNING  : Do not move Stop_OK inside the start branch; stop would only
              work while Start is held.
   REF      : P&ID 1204-B, Spec 4.2.1

     +--[ Start_PB ]--+
 ----+                +--[ Stop_OK ]--[ OL_OK ]--[ Run_Permit ]--( P1_Run_Cmd )--
     +--[ P1_Run_Cmd ]+
```

#### Example: Documenting Rung-Order Dependencies

Rung order changes behavior because rungs execute sequentially. Where a design depends on order, say so explicitly.

```text
 Rung 3
 Comment:
   FUNCTION : Rising-edge pulse for the Part_Sensor.
   DEPENDS  : MUST stay above Rungs 4 and 5 (counter and reject logic).
              Both consumers must see the pulse in the same scan.

 --[ Part_Sensor ]--[ONS ONS_Part]-----------------( Part_Pulse )--

 Rung 4
 Comment:
   FUNCTION : Count good parts.
   DEPENDS  : Reads Part_Pulse written by Rung 3.

 --[ Part_Pulse ]----------------------------------( CTU Part_Cnt  PRE=12 )--
```

#### Example: Documenting Set/Reset Dominance

```text
 Rung 20
 Comment:
   FUNCTION : Latch High-High level fault.
   DEPENDS  : Reset in Rung 21 is intentionally LATER, making this flag
              reset-dominant when both conditions are true in one scan.

 --[ HH_Level_Qualified ]--------------------------(L Fault_HH )--

 Rung 21
 Comment:
   FUNCTION : Reset High-High fault.
   WHY      : Requires the cause to be cleared AND a fresh pulse, so a held
              reset button cannot mask a standing fault.

 --[ Reset_Pulse ]--[/HH_Level_Qualified ]---------(U Fault_HH )--
```

#### Example: Documenting a Timing Assumption

```text
 Rung 31
 Comment:
   FUNCTION : Feedback watchdog for Pump 1 contactor.
   WHY      : 3 s preset exceeds the measured contactor pull-in plus VFD ramp
              (about 1.8 s). Preset must be raised if the drive is replaced
              with a slower model.
   REF      : Commissioning record CR-2291

 --[ P1_Run_Cmd ]--[/P1_Run_FB ]-------------------( TON P1_NoFB_Tmr  PRE=3s )--
```

Recording the *basis* for a number (a measurement, a vendor specification, a process requirement) lets the next engineer decide whether it is still valid.

### Section and Routine Headers

#### Banner Comments

A banner comment, usually placed on the first rung of a group, divides a long routine into scannable sections.

```text
 Rung 10
 Comment:
   ================================================================
   SECTION 2 : PUMP 1 PERMISSIVES
   Collects every condition that allows Pump 1 to run.
   Outputs: P1_Run_Permit
   ================================================================
```

A consistent set of section names also reinforces the layered structure of a well-organized program: input conditioning, permissives, commands, faults and alarms, and output mapping.

#### Routine or Program Header Template

```text
================================================================
ROUTINE     : R20_Pump1_Control
PURPOSE     : Start/stop control, permissives, feedback watchdog,
              and fault handling for Transfer Pump 1.
CALLED BY   : MainRoutine (every scan)
INPUTS      : P1_Auto_Req, P1_Hand_PB, P1_Stop_PB, P1_OL_OK, P1_Run_FB
OUTPUTS     : P1_Run_Cmd, P1_Fault, P1_Running
OWNER       : Controls Engineering (A. Rivera)
STANDARD    : Plant motor-control standard MC-004
LAST REVIEW : 2026-11-06
CHANGE LOG  : See revision table below
================================================================
```

Header fields to consider: purpose, calling relationship, interface (inputs, outputs, parameters), owner, applicable standards, and revision reference.

### Tag Names and Descriptions

#### Naming Conventions as Documentation

A good tag name states what the signal is, which device it belongs to, and what it does. When naming is consistent, a technician can understand `P1_Run_FB` without opening a comment.

A common pattern is:

```text
<Device>_<Function>_<Qualifier>
```

| Tag | Meaning |
| --- | --- |
| `P1_Run_Cmd` | Pump 1 run command from logic |
| `P1_Run_FB` | Pump 1 run feedback from the starter |
| `P1_OL_OK` | Pump 1 overload healthy (true = OK) |
| `P1_NoFB_Tmr` | Pump 1 no-feedback timer |
| `Tank1_Lvl_PV` | Tank 1 level process value |
| `Tank1_Lvl_SP` | Tank 1 level setpoint |

#### Naming Guidelines

1. **Be consistent.** Choose one convention for the whole project and publish it.
2. **Name the true state, not the wire.** Prefer `Guard_Closed` to `Guard_Sw_1`. Encode polarity in the name (`_OK`, `_Fault`, `_NC`) so there is no guessing about whether true is healthy.
3. **Use standard suffixes** for roles, for example `_Cmd` (command), `_FB` (feedback), `_Req` (request), `_Permit` (permissive), `_Pulse` (one-scan edge), `_Tmr` (timer), `_Cnt` (counter), `_SP` (setpoint), `_PV` (process value).
4. **Avoid ambiguous abbreviations** and similar-looking names (`Pump1` vs `Pump_1`).
5. **Show ownership** with prefixes or suffixes where several sources touch a tag (for example `HMI_` for HMI-written request bits versus `Cmd_` for logic-owned commands).
6. **Respect platform limits** on length and allowed characters, and on case sensitivity.
7. **Do not reuse a tag** for two meanings, even at different times.

#### Tag Description Fields

Most programming environments allow a description on each tag or address. A well-written description adds information the name cannot carry.

| Field | Example |
| --- | --- |
| Name | `Tank1_Lvl_PV` |
| Description | `Tank 1 level, scaled from LT-101 (4-20 mA)` |
| Units | `%` |
| Range | `0.0 to 100.0` |
| Normal state (discrete) | `1 = healthy, 0 = tripped` |
| Writer | `Scaling routine R05 only` |
| Source | `Slot 3, Channel 0` |

The **writer** field supports the single-writer rule and helps reviewers spot a double coil.

#### Physical I/O Documentation

For every physical point, record the following and keep it in sync between the I/O list and the tag database:

| Item | Example |
| --- | --- |
| Rack/slot/channel or address | `Local:3:I.Pt02` |
| Tag name | `P1_Stop_OK` |
| Field device and location | `Pump 1 stop pushbutton, MCC-3` |
| Wiring state | `Normally closed, 24 VDC` |
| Wire/terminal reference | `TB4-12` |
| Drawing reference | `E-2201 sheet 6` |

### Documenting Special Logic

Some logic categories deserve explicit documentation every time.

| Logic category | What to document |
| --- | --- |
| One-shots | Which storage bit is used, who consumes the pulse, ordering requirement |
| Latches (`OTL`/`OTU`) | Dominance, retentivity, what clears it, power-up behavior |
| Timers and counters | Basis of the preset, reset conditions, units |
| Sequencers | State number table, transition conditions, timeouts, fault state |
| Interlocks | Which hazard or damage it prevents, whether hardware backup exists |
| Overrides, forces, bypasses | Who authorized it, why, expiry or removal condition |
| Safety-related logic | That it is not a safety function (or which safety system it relates to), standards reference |
| Setpoints and tuning constants | Source, units, allowed range, who may change them |
| Retentive and initialized values | Power-up value and rationale |
| Indirect (array-indexed) addressing | Index range and which elements are used |
| Network and peer data | Owner of each tag, handshake protocol, update rate |

#### Documenting Sequencer States

```text
State  Name            Entry condition             Actions            Exit condition       Timeout
-----  --------------  --------------------------  -----------------  -------------------  -------
  0    Idle            Reset or cycle complete     All off            Start_Req & Permit   n/a
 10    Fill            State 0 and start           Fill_Valve_Cmd     Level_High           120 s
 20    Mix             Level_High reached          Mixer_Cmd, timer   Mix_Tmr.DN (30 s)    45 s
 30    Drain           Mix complete                Drain_Valve_Cmd    Level_Low            120 s
 99    Fault           Any fault or timeout        All off, alarm     Reset & cleared      n/a
```

Pair the table with a state diagram.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Fill : Start and Permit
    Fill --> Mix : Level_High
    Mix --> Drain : Mix_Tmr_Done
    Drain --> Idle : Level_Low
    Fill --> Fault : Timeout
    Mix --> Fault : Timeout or Motor_Fault
    Drain --> Fault : Timeout
    Fault --> Idle : Reset and Cleared
```

#### Documenting Overrides and Temporary Changes

Temporary bypasses are a frequent source of incidents when they are forgotten. Document them at the point of use and in a tracking log.

```text
 Rung 44
 Comment:
   WARNING  : TEMPORARY BYPASS of Tank1 high-level interlock for sensor
              replacement.
   AUTH     : Work order WO-88412, approved by Operations 2026-11-06.
   REMOVE BY: 2026-11-10 or when LT-101 replacement is verified.
   ACTION   : Delete this rung and restore the original permissive.
```

Forced I/O should be treated similarly: record each force, the reason, and the person responsible, and review forces regularly. Safety-related bypasses should follow the site's formal management-of-change and bypass procedures.

### Revision History and Change Management

#### Revision Table

Keep a revision table in the project or main routine header.

| Rev | Date | Author | Description | Reference |
| --- | --- | --- | --- | --- |
| A | 2026-03-02 | J. Chen | Initial release | Spec v1.0 |
| B | 2026-06-18 | A. Rivera | Added Pump 2 and lead/lag alternation | CR-2144 |
| C | 2026-11-06 | A. Rivera | Raised feedback watchdog to 3 s for new drive | CR-2291 |

#### Change Marking Practices

- Add a short dated note on rungs that were modified (for example `[Rev C 2026-11-06 AR] watchdog preset 2 s to 3 s`).
- Remove obsolete notes when they no longer help, but keep the history in the revision table or version control.
- Never leave commented-out or disabled logic without a note explaining why it exists and when it can be removed.
- Update affected tag descriptions, drawings, and the I/O list in the same change as the logic.

#### Version Control and Backup

1. Store project files in a version-controlled repository or a controlled file share, with meaningful commit or revision messages.
2. Keep the **offline project as the master**, and compare online and offline versions before and after changes using the platform's compare tool.
3. Save a dated archive before each commissioning session or major change.
4. For text-exportable formats (for example, vendor export formats or IEC 61131-3 XML), version-control the exported text so differences are visible line by line. Availability and fidelity of export vary by platform.

### Where Comments Live: Platform Considerations

Storage and handling of documentation is platform-specific. Verify these points for your software and firmware.

| Question | Why it matters |
| --- | --- |
| Are rung comments stored in the controller or only in the offline project? | Determines whether comments survive an upload from the controller |
| Do tag descriptions download with the program? | A bare upload may return tags with no descriptions |
| Is there a memory or size cost for comments? | Some small controllers limit comment storage |
| Can comments be exported and imported (CSV, XML, text)? | Enables bulk editing, translation, and review |
| Are comments language-specific or multilingual? | Some environments support multiple languages per project |
| Do comments print with the ladder? | Needed for audits and paper records |
| Is there a limit on comment length or characters? | Affects template and symbol choices |
| How are comments handled during online edits? | Some edits can orphan or lose comments |

[Inference] Some legacy and compact controllers store only the symbol table, not full rung comments, in the device, so a program uploaded from the controller may look uncommented even if the original project was well documented. This is why the offline project and its backups are the authoritative documentation.

### External Documentation

Rung comments cannot carry the whole system description. A complete documentation package normally includes the following.

| Document | Purpose |
| --- | --- |
| Functional specification | Required behavior in plain language, operating modes, setpoints |
| Control narrative | Step-by-step description of normal, abnormal, and startup operation |
| I/O list | Every physical point with tag, address, device, wiring state, and drawing reference |
| Cause-and-effect matrix | Which inputs or conditions cause which actions or trips |
| P&IDs and electrical drawings | Process and wiring context, cross-referenced to tags |
| Alarm list | Alarm tag, priority, setpoint, delay, consequence, operator action |
| Sequence descriptions | State tables and diagrams |
| Network and communications map | Devices, addresses, data ownership, update rates |
| Test records | FAT, SAT, and commissioning results, including loop checks |
| Operator and maintenance guide | Normal operation, common faults, reset procedures |
| Revision and change log | History of changes and approvals |

A **cause-and-effect matrix** example:

| Cause \ Effect | Pump 1 stop | Fill valve close | Horn | Log event |
| --- | --- | --- | --- | --- |
| Tank high-high level | X | X | X | X |
| Pump 1 overload | X |  | X | X |
| Pump 1 no feedback | X |  | X | X |
| E-stop pressed (hardwired) | X | X | X | X |

Where the program implements a hardwired or safety function, state clearly that the PLC logic mirrors or monitors it rather than performs it.

### Documenting the Reasoning Behind Calculations

Where a rung or routine contains a calculation (scaling, flow, averaging), document the formula, units, and range so the engineer can verify it.

Scaling from raw counts to engineering units:

$$EU = EU_{min} + (Raw - Raw_{min}) \cdot \frac{EU_{max} - EU_{min}}{Raw_{max} - Raw_{min}}$$

Example comment:

```text
 Rung 52
 Comment:
   FUNCTION : Scale LT-101 raw input to percent level.
   FORMULA  : EU = Raw x 100.0 / 32767   (4-20 mA mapped to 0-32767; confirm
              against the input module's documented range)
   RANGE    : 0.0 to 100.0 percent
   QUALITY  : Raw below 6400 counts flags wire-break (bad quality bit).
```

[Inference] The wire-break threshold depends on the specific module's scaling and on the site's chosen alarm limit, so record the actual value used and its source.

### Comment Quality and Style Guidelines

1. **Write for the reader who is not the author.** Avoid private shorthand and unexplained abbreviations.
2. **Explain why, then what, only if needed.** Skip comments that duplicate the visible logic.
3. **Keep comments short and scannable.** A few lines per rung is typical. Move long explanations to the functional spec and refer to it.
4. **Use consistent structure** (the template fields above) so readers know where to look.
5. **Use units and numbers** with their basis (for example, `3 s, measured pull-in 1.8 s`).
6. **State polarity** (true = healthy or true = tripped) wherever it is not obvious.
7. **Be precise about conditionals** (`only when`, `unless`, `while`) and mention edge versus level behavior.
8. **Update comments with logic.** Treat a comment mismatch as a defect, to be found in review.
9. **Avoid jokes, blame, and personal remarks.** The comments are a permanent technical record.
10. **Use a single language** and terminology consistent with the plant's, unless the platform's multilingual support is deliberately used.
11. **Do not store secrets** such as passwords or private network details in comments, since comments can be viewed or exported with the project.
12. **Mark open items** with a standard tag such as `TODO` or `OPEN`, with an owner and date, and resolve them before release.

### Documentation Workflow

```mermaid
flowchart TD
    A[Requirements: functional spec, I/O list] --> B[Design: structure, naming, state tables]
    B --> C[Write logic with rung comments and tag descriptions]
    C --> D[Peer review: logic and documentation together]
    D --> E[Test and commission: record results and measured values]
    E --> F[Release: baseline, archive, revision table]
    F --> G[Change request]
    G --> H[Update logic, comments, drawings, I/O list together]
    H --> D
```

Documentation should be produced **while** the logic is written, not after. Retroactive documentation tends to describe what the code does rather than why, and details are already forgotten.

### Common Mistakes

| Mistake | Consequence | Remedy |
| --- | --- | --- |
| Comment restates the instruction | No added value, clutter | Explain intent and assumptions |
| Stale comment after a logic change | Misleads troubleshooters | Update comments in the same change; review for mismatches |
| No comment on rung-order dependency | Rung moved during an edit, silent behavior change | Add `DEPENDS` note, keep producers before consumers |
| Cryptic tag names (`B3:1/4`, `Tmp1`) with no description | Slow troubleshooting | Descriptive names and descriptions |
| Polarity not stated | Wrong assumptions about healthy state | Use `_OK` or `_Fault` suffixes and descriptions |
| Commented-out logic left behind | Confusion about what is active | Delete it, or note why and when it can be removed |
| Temporary bypass undocumented | Forgotten defeated protection | Document, authorize, and set removal date |
| Documentation only in the controller | Lost on upload or replacement | Keep master offline project and backups |
| Comments disagree with drawings | Conflicting information | Update all artifacts together, cross-check at review |
| Overlong narrative in a rung | Hard to read, rarely maintained | Move detail to the spec and reference it |
| Magic numbers with no basis | Cannot be validated or tuned | Record source and units |
| Inconsistent naming across routines | Hard to search and cross-reference | Publish and enforce a naming standard |
| No ownership note for shared tags | Double coils, HMI conflicts | Record the single writer in tag descriptions |

### Review Checklist

1. Does every routine have a header with purpose, interface, owner, and revision?
2. Are sections divided by banner comments that match the program structure?
3. Does each rung that is non-obvious have a comment that explains intent rather than restating logic?
4. Are rung-order dependencies, one-shot pairings, and latch dominance documented?
5. Do tag names follow the published convention, with polarity visible in the name?
6. Does every tag have a description, and do physical points record device, address, and wiring state?
7. Are timer and counter presets and setpoints documented with units and basis?
8. Is every sequencer documented with a state table, a state diagram, and timeouts?
9. Are interlocks documented with the hazard they address and any hardware backup?
10. Are overrides, forces, and bypasses recorded, authorized, and given a removal condition?
11. Is safety-related logic clearly identified, with the actual safety function referenced to its safety system?
12. Are comments free of stale statements, personal remarks, and sensitive information?
13. Do the I/O list, drawings, alarm list, and functional spec match the program?
14. Is the revision table current, and is the project baselined in version control?
15. Can the documentation be printed or exported in a form suitable for audit?
16. Has someone other than the author read the documentation and confirmed it is understandable?

### Practice Exercises

1. Take a seal-in start/stop rung with an overload permissive and write a complete rung comment using the template, including the wiring assumption and a warning about the stop contact's position.
2. Given a three-rung program with a one-shot above a counter and a latch, write the `DEPENDS` notes that would prevent a maintainer from reordering the rungs.
3. Design a tag naming convention for a facility with pumps, valves, and tanks, then name and describe ten tags including polarity and units.
4. Write a state table and a state diagram for a four-state batch sequence, including a timeout for each waiting state.
5. Review a program that has no comments and list the ten highest-value places to add documentation, ranked by risk.
6. Create a temporary-bypass comment and a tracking log entry for an interlock being defeated during a sensor replacement, and define the removal criteria.
7. Draft a cause-and-effect matrix for a pump station with level, overload, and E-stop conditions, and mark which effects are hardwired and which are in the PLC.

**Conclusion**

Rung comments and documentation turn a ladder program from something that merely runs into something that can be understood, verified, safely changed, and supported. The most valuable documentation explains **intent, assumptions, dependencies, and hazards** rather than restating contacts and coils, is supported by **consistent tag naming** and **tag descriptions**, and is backed by **external records** such as I/O lists, functional specifications, and cause-and-effect matrices. Keeping comments synchronized with logic, controlling revisions, documenting rung-order and latch-dominance dependencies, and recording every override with an owner and expiry turn documentation into a maintained engineering asset rather than an afterthought.

**Related Topics**

- Tag naming conventions and tag database design
- Cross-reference and program-analysis tools
- Common ladder design patterns
- Common mistakes: double coils, rung order, race conditions
- Version control and management of change for PLC projects
- Functional specifications and control narratives
- I/O lists and loop check procedures
- Cause-and-effect matrices and alarm management documentation
- Sequential Function Chart and state-machine documentation
- Add-on instructions, function blocks, and reusable module documentation
- Commissioning records, FAT and SAT documentation
- Functional safety documentation and safety validation records
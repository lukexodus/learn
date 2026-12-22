## Technical Writing and Documentation Skills


### Purpose and Scope

Technical writing in PLC work is the discipline of turning control-system knowledge into documents that other people can act on safely. Documentation is part of the product: a machine that runs but cannot be maintained, audited, or modified is an incomplete deliverable. Good documentation shortens commissioning, reduces downtime during troubleshooting, supports regulatory and quality audits, and preserves design intent after the original engineer has moved on.

This topic covers:

- Principles of clear technical writing and plain language
- Audience analysis and document planning
- The standard document set in PLC projects (specifications, I/O lists, narratives, manuals, test records)
- Writing requirements and procedures that are testable and unambiguous
- Code documentation and commenting
- Diagrams, tables, and visual communication
- Document control, revision management, and review
- Tools, templates, and docs-as-code workflows
- Safety-related wording, accessibility, and common pitfalls

**Key Points**

- Write for the reader's task, not for the writer's convenience. Ask what the reader must do after reading.
- Prefer precise, testable statements over vague adjectives such as "fast," "robust," or "user-friendly."
- Keep one authoritative source for each fact (for example, the I/O list), and reference it elsewhere rather than copying it.
- Treat documents as controlled deliverables with owners, revisions, and review records.
- Documentation that disagrees with the as-built system is a hazard. Update it as part of every change.

### Audience Analysis

Every document should be written for a defined reader. A single system usually needs several documents, each tuned to a different audience.

| Audience | Needs to do | Preferred style | Typical documents |
| --- | --- | --- | --- |
| Operator | Run, stop, and recover the machine | Short imperative steps, screenshots, warnings | Operator manual, quick reference card |
| Maintenance technician | Diagnose and repair faults | Symptom-to-cause tables, drawings, I/O references | Troubleshooting guide, alarm list, drawings |
| Controls engineer / integrator | Modify and extend the program | Precise technical detail, standards references | Software design description, annotated code |
| Project manager / client | Confirm scope, schedule, and acceptance | Summaries, traceable requirements, milestones | Functional specification, test reports |
| Quality / safety auditor | Verify compliance and process | Complete, controlled, traceable records | Validation records, risk assessments, change logs |
| Future you | Understand decisions months later | Rationale and assumptions stated explicitly | Design notes, lessons learned |

A practical technique is to write a one-line reader profile before drafting: "A night-shift maintenance technician with electrical training but no knowledge of this program, standing at the panel with a laptop."

### Core Principles of Technical Writing

| Principle | Description | Weak example | Strong example |
| --- | --- | --- | --- |
| Clarity | One idea per sentence, familiar words | "Utilization of the reset functionality is required." | "Press Reset." |
| Precision | Quantities, units, and conditions stated | "The tank should not overfill." | "The inlet valve shall close when level reaches 280 mm." |
| Conciseness | Remove words that add no meaning | "In order to be able to start the pump..." | "To start the pump..." |
| Consistency | Same term for the same thing throughout | Mixing "E-Stop," "emergency button," and "ESTOP" | Defining and using "Emergency Stop (E-Stop)" |
| Active voice | Makes the actor explicit | "The valve is closed by the PLC." | "The PLC closes the valve." |
| Parallel structure | Lists follow the same grammatical form | Mixed verbs and nouns | All items begin with imperative verbs |
| Logical order | Information in the order the reader needs it | Background before the required action | Warning, action, expected result |

#### Plain Language Rules of Thumb

- Prefer short sentences, often under about 25 words, and short paragraphs.
- Use the imperative mood for procedures ("Close the isolation valve").
- Define acronyms at first use and keep a glossary for the document set.
- Use numerals for measurements and always include units (`15 s`, `4 bar`, `24 VDC`).
- Avoid ambiguous words: "approximately," "etc.," "as needed," "quickly," "appropriate."
- Avoid stacking nouns ("fill valve open command timeout fault flag") without structure.
- Write what the system does, then why, then exceptions.

### Writing Testable Requirements

Requirements are the backbone of PLC project documentation. A requirement is testable if an independent person could design a pass/fail test from it.

#### Keyword Convention

Many standards and specifications use consistent modal verbs. Define the convention in the document.

| Keyword | Meaning |
| --- | --- |
| shall | Mandatory requirement |
| should | Recommended, deviation needs justification |
| may | Permitted, optional |
| will | Statement of fact or future intent, not a requirement |

#### Anatomy of a Good Requirement

A useful pattern is: **[Condition] + [Actor] + shall + [Action] + [Measurable criterion]**.

| Quality | Poor requirement | Improved requirement |
| --- | --- | --- |
| Ambiguous | "The pump should start quickly." | "WHEN the Start command is received, the pump shall start within 2 s." |
| Untestable | "The system shall be reliable." | "The system shall resume automatic sequencing within 10 s after a power cycle without operator action." |
| Compound | "The valve shall close and an alarm shall be raised and logged." | Split into three numbered requirements |
| Implementation-bound | "Use a TON timer to detect timeout." | "A fill timeout fault shall be raised if the fill exceeds 8 s." |
| Missing condition | "The motor shall stop." | "WHEN the Stop pushbutton is pressed, the motor shall stop and remain stopped until a new Start command." |

#### Requirement Attributes

| Attribute | Purpose |
| --- | --- |
| ID (REQ-xx) | Unique, stable reference for traceability |
| Text | The requirement statement |
| Priority | Must-have, should-have, nice-to-have |
| Source | Client, standard, hazard analysis, or design decision |
| Verification method | Test, inspection, analysis, or demonstration |
| Status | Draft, approved, implemented, verified |

### The PLC Project Document Set

| Document | Purpose | Key contents |
| --- | --- | --- |
| User Requirement Specification (URS) | Capture what the user needs | Needs, constraints, acceptance expectations |
| Functional Design Specification (FDS) | Define how the system will meet the requirements | Modes, sequences, interlocks, alarms, interfaces |
| Control narrative / sequence of operations | Describe behavior in prose | Startup, normal operation, shutdown, fault response |
| I/O list | Single source of truth for field signals | Tag, address, type, range, units, description |
| Network and architecture diagrams | Show topology and addressing | Devices, protocols, IP scheme, redundancy |
| Electrical schematics and P&IDs | Show wiring and process | Terminals, cable IDs, instruments, valves |
| Software design description | Explain program structure | Tasks, program organization units, data types, memory map |
| Annotated source code | Implement and explain logic | Header blocks, rung comments, change history |
| Alarm list and cause-and-effect matrix | Define diagnostic and protective responses | Alarm ID, setpoint, priority, action |
| Test plan, FAT, and SAT records | Prove the system works | Test cases, expected and actual results, signatures |
| Operator manual | Support daily operation | Start/stop, HMI navigation, alarm response |
| Maintenance and troubleshooting guide | Support repair | Fault tables, checks, spare parts, backup and restore |
| Change log and revision history | Show controlled evolution | What changed, why, who approved |

The following diagram shows how these documents relate and which feed which.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 360" width="100%" role="img" aria-label="PLC project document relationships (svg_diagram)">
<title>PLC Project Document Relationships (svg_diagram)</title>
<rect x="0" y="0" width="800" height="360" rx="10" fill="#ffffff" stroke="#cbd5e1" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">PLC Project Document Relationships (svg_diagram)</text>
<rect x="300" y="50" width="200" height="44" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="400" y="77" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">User Requirement Spec (URS)</text>
<rect x="300" y="120" width="200" height="44" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="400" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Functional Design Spec (FDS)</text>
<line x1="400" y1="94" x2="400" y2="120" stroke="#334155" stroke-width="2" marker-end="url(#a2)" />
<rect x="40" y="210" width="150" height="50" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="115" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">I/O List and</text>
<text x="115" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Drawings</text>
<rect x="225" y="210" width="150" height="50" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="300" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Control Narrative</text>
<text x="300" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">and State Diagrams</text>
<rect x="425" y="210" width="150" height="50" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="500" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Software Design</text>
<text x="500" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Description</text>
<rect x="610" y="210" width="150" height="50" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="685" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Alarm List and</text>
<text x="685" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Cause and Effect</text>
<line x1="360" y1="164" x2="115" y2="210" stroke="#334155" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="385" y1="164" x2="300" y2="210" stroke="#334155" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="415" y1="164" x2="500" y2="210" stroke="#334155" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="440" y1="164" x2="685" y2="210" stroke="#334155" stroke-width="1.5" marker-end="url(#a2)" />
<rect x="150" y="290" width="200" height="44" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="250" y="317" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Annotated PLC Code and HMI</text>
<rect x="450" y="290" width="200" height="44" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="550" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Test Plan, FAT/SAT,</text>
<text x="550" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Operator and Maintenance Manuals</text>
<line x1="115" y1="260" x2="220" y2="290" stroke="#334155" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="300" y1="260" x2="270" y2="290" stroke="#334155" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="500" y1="260" x2="320" y2="290" stroke="#334155" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="300" y1="260" x2="500" y2="290" stroke="#334155" stroke-width="1.5" marker-end="url(#a2)" />
<line x1="685" y1="260" x2="600" y2="290" stroke="#334155" stroke-width="1.5" marker-end="url(#a2)" />
</svg>

### The Writing Process

```mermaid
flowchart TD
    A[Define audience and purpose] --> B[Gather source material]
    B --> C[Outline structure]
    C --> D[Draft content]
    D --> E[Add diagrams, tables, examples]
    E --> F[Self-edit for clarity and consistency]
    F --> G[Technical peer review]
    G -->|Comments| D
    G -->|Approved| H[Release with revision control]
    H --> I[Maintain and update with changes]
    I --> G
```

| Stage | Activities | Output |
| --- | --- | --- |
| Plan | Identify reader, purpose, scope, and constraints | One-paragraph brief |
| Research | Review drawings, code, vendor manuals, interview staff | Source list |
| Outline | Create the heading structure before writing | Skeleton document |
| Draft | Write sections without polishing | First draft |
| Edit | Check accuracy, clarity, consistency, grammar | Revised draft |
| Review | Subject-matter expert and a reader from the target audience | Review comments log |
| Release | Apply document control, approvals, distribution | Controlled document |
| Maintain | Update with every change to the system | New revision |

### Document Structure and Templates

#### Standard Front Matter and Control Block

| Field | Example |
| --- | --- |
| Document ID | CV-FDS-001 |
| Title | Conveyor Line Functional Design Specification |
| Revision | C |
| Date | 2026-11-24 |
| Author / Reviewer / Approver | Names or roles |
| Status | Draft, In Review, Released, Superseded |

Include a revision history table, a table of contents for longer documents, and a glossary of terms and abbreviations.

| Rev | Date | Description of change | Author | Approved by |
| --- | --- | --- | --- | --- |
| A | 2026-10-05 | Initial draft | R. Cruz |  |
| B | 2026-10-19 | Added jam detection requirement (REQ-14) | R. Cruz | M. Reyes |
| C | 2026-11-24 | Updated speed limits after drive selection | R. Cruz | M. Reyes |

#### Recommended Section Layout for an FDS

1. Introduction (purpose, scope, definitions, references)
2. System overview (architecture, equipment list, operating modes)
3. Functional requirements (numbered)
4. Control sequences and state descriptions
5. Interlocks and permissives
6. Alarms and faults
7. HMI requirements
8. Interfaces (communications, upstream and downstream systems)
9. Performance and timing requirements
10. Verification and acceptance criteria
11. Appendices (I/O list reference, drawings, calculations)

### Writing a Control Narrative

A control narrative describes behavior in prose, organized by mode and function. Use consistent tag names that match the I/O list and program.

**Example**

> **3.2 Conveyor Start Sequence**
>
> When the operator selects Automatic mode and presses `I_StartPB`, the PLC shall verify that no fault is latched and that `I_GuardClosed` is TRUE. If both conditions are met, the PLC shall energize `Q_Horn` for 3 s, then energize `Q_ConveyorRun`. If `I_ConveyorSpeedOK` is not TRUE within 5 s of `Q_ConveyorRun` energizing, the PLC shall de-energize `Q_ConveyorRun` and raise alarm AL-210 (Conveyor Failed to Reach Speed).

Characteristics of a strong narrative:

- Uses exact tag names so that the reader can find the signal in the code and drawings.
- States conditions, actions, timings, and failure responses.
- Separates normal behavior from abnormal behavior.
- Avoids describing code mechanics ("the rung sets the bit") in favor of behavior ("the PLC starts the conveyor").

### Writing Procedures

Procedures guide humans through physical or HMI tasks. Safety-critical steps need special care.

#### Procedure Structure

| Element | Guidance |
| --- | --- |
| Title | Task-oriented ("Restarting the Line After an E-Stop") |
| Purpose and applicability | One or two sentences |
| Prerequisites | Required permissions, tools, and conditions |
| Warnings and cautions | Placed before the step they apply to |
| Numbered steps | One action per step, imperative mood |
| Expected result | What the reader should see after key steps |
| Troubleshooting | What to do if the expected result does not occur |
| Completion criteria | How to confirm that the task is finished |

**Example**

> **Restarting the Line After an Emergency Stop**
>
> **WARNING:** Confirm that all personnel are clear of the conveyor before restoring power. Unexpected motion can cause injury.
>
> 1. Identify and correct the cause of the E-Stop.
> 2. Twist the E-Stop pushbutton to release it.
> 3. Press the blue **Safety Reset** button on the panel. The Safety OK lamp turns on.
> 4. On the HMI, press **Fault Reset**. The red beacon turns off.
> 5. Select **Auto** and press **Start**.
>
> **Expected result:** The horn sounds for 3 s, then the conveyor starts.

#### Warning Hierarchy

Signal words are often defined by safety-labeling standards such as ANSI Z535 and ISO 3864. Confirm which standard your organization or client requires.

| Signal word | Typical meaning |
| --- | --- |
| DANGER | Imminent hazard that will cause death or serious injury if not avoided |
| WARNING | Hazard that can cause death or serious injury |
| CAUTION | Hazard that can cause minor or moderate injury or equipment damage |
| NOTICE | Important information not related to personal injury |

Place a warning immediately before the step it concerns, make it visually distinct, and state the hazard, the consequence, and how to avoid it.

### Documenting Code

Code documentation exists on several levels, each serving a different reader.

| Level | Content | Location |
| --- | --- | --- |
| Project | Architecture, task structure, memory map | Software design description or README |
| Program organization unit (POU) | Purpose, interface, requirements links, version | Header comment block |
| Network or rung | What the logic does and why | Rung title and comment |
| Line or statement | Non-obvious intent, constants, workarounds | Inline comment |
| Variable | Meaning, units, range | Variable comment or description field |

#### Header Block Template

```pascal
(*==============================================================
  Block        : FB_PumpControl
  Type         : Function Block (IEC 61131-3 Structured Text)
  Version      : 2.1.0
  Author       : R. Cruz
  Created      : 2026-09-14
  Last change  : 2026-11-24 (see change log)
  Purpose      : Start/stop and supervise one centrifugal pump.
  Requirements : REQ-20 to REQ-27 (CV-FDS-001 rev C)
  Interlocks   : Low suction pressure, motor overload, E-Stop
  Fail state   : Output de-energized (fail-safe stop)
  Notes        : Timeout values come from the vendor datasheet.
==============================================================*)
```

#### Good and Poor Comments

| Poor comment | Why it is poor | Better comment |
| --- | --- | --- |
| `// set bit` | Restates syntax | `// REQ-22: latch run request until Stop or fault` |
| `// timer` | Names the object, not the purpose | `// Allow 5 s for pump to reach rated pressure before alarming` |
| `// 8` | Magic number unexplained | `// 8 s fill timeout, from process engineering note PN-14` |
| `// fix` | No context | `// Fix: debounce photoeye to prevent double count (INC-0042)` |
| Stale comment that contradicts code | Misleads the reader | Update or delete the comment |

#### Ladder Logic Rung Documentation

Give each rung a short title and a description when the purpose is not obvious. A useful convention is: **title** (what it does), **description** (why and under which conditions), and **reference** (requirement or alarm ID).

```text
Rung 12 Title      : Pump Run Permissive
Rung 12 Description: Run is permitted only when suction pressure is healthy,
                     the overload is not tripped, and no fault is latched.
Rung 12 Reference  : REQ-21, AL-150
```

#### Tag and Variable Documentation

Maintain descriptions inside the PLC project where the platform supports it, so that the information travels with the program and appears in online monitoring. Use consistent descriptions between the I/O list, the tag database, and the HMI.

| Tag | Type | Unit | Range | Description |
| --- | --- | --- | --- | --- |
| `rTankLevel_mm` | REAL | mm | 0–300 | Scaled level from transmitter LT-101 |
| `xPumpRunCmd` | BOOL | — | — | Run command to contactor K1 |
| `tFillTimeout` | TIME | s | T#1S–T#30S | Fill supervision limit |

### Diagrams and Visual Communication

Visuals often communicate PLC behavior more efficiently than prose. Choose the diagram type to match the message.

| Diagram | Best used for |
| --- | --- |
| Block diagram | System architecture and signal flow |
| Network diagram | Devices, protocols, addressing, segmentation |
| State machine / SFC / GRAFCET | Sequential behavior and transition conditions |
| Flowchart | Decision logic and procedures |
| Timing diagram | Signal relationships over time, handshakes, debounce |
| P&ID | Process equipment and instrumentation |
| Cause-and-effect matrix | Which inputs trigger which outputs and alarms |
| Screenshots with annotations | HMI navigation and procedures |

#### Diagram Practices

- Give every diagram a number, a caption, and a reference in the text.
- Use standard symbols: ISA-5.1 for instrumentation, IEC 60617 for electrical symbols, IEC 60848 for GRAFCET.
- Keep one message per diagram, and split dense diagrams into layers.
- Label signals with the same tag names used in code and drawings.
- Do not rely on color alone. Add labels, line styles, or patterns for readers with color-vision deficiency or monochrome printouts.
- Include a legend when symbols are not universally known.

#### Timing Diagram Example

A text-based timing diagram can clarify a handshake or debounce behavior.

```text
xStart       ____/‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾\______
xHorn        ______/‾‾‾‾‾‾‾\__________________
xConveyorRun ____________________/‾‾‾‾‾‾‾‾‾‾‾‾
|<-- 3 s -->|
```

### Tables and Matrices

Tables are efficient for reference information. A cause-and-effect matrix is a classic PLC documentation tool.

**Example**

| Cause (input / condition) | Fill valve | Conveyor | Red beacon | Alarm ID |
| --- | --- | --- | --- | --- |
| Emergency Stop pressed | Close | Stop | On | AL-001 |
| Level out of range | Close | Hold | On | AL-102 |
| Fill timeout | Close | Hold | On | AL-101 |
| Bottle removed during fill | Close | Hold | On | AL-103 |

Use a troubleshooting table to map symptoms to causes and checks.

| Symptom | Probable cause | Check |
| --- | --- | --- |
| Conveyor will not start | Guard open or fault latched | Verify `I_GuardClosed` and clear faults |
| Fill aborts at 8 s | Low supply pressure or stuck valve | Inspect valve and supply line |
| Level reads 0 mm constantly | Transmitter loop open | Measure loop current, check wiring and power |

### Quantitative Content in Documents

When documents include calculations, show the formula, the inputs with units, and the result.

**Example: Analog scaling.** A transmitter outputs 4–20 mA for 0–300 mm, and the analog module reports raw counts from 0 to 27648 over that range (a common convention on some modules; verify against the datasheet). The engineering value is:

$$EU = EU_{min} + \frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}} \times (EU_{max} - EU_{min})$$

For $Raw = 13824$: $EU = 0 + \frac{13824}{27648} \times 300 = 150$ mm.

**Example: Timer selection.** If a conveyor travels at $v = 0.5$ m/s and the sensor spacing is $d = 2$ m, the nominal transit time is:

$$t = \frac{d}{v} = \frac{2}{0.5} = 4 \text{ s}$$

A supervision timeout is often set above the nominal value with a stated margin, for example 6 s, and the rationale should be written next to the value.

### Document Control and Review

#### Versioning Rules

| Practice | Description |
| --- | --- |
| Unique ID | Every document has a stable identifier |
| Revision scheme | Letters (A, B, C) for released revisions, numbers for drafts, or semantic versions for docs-as-code |
| Change description | Each revision states what changed and why |
| Approval | Named reviewers and approvers with dates |
| Superseded copies | Marked clearly and removed from circulation |
| Linkage | Document revision recorded alongside the PLC software version it describes |

#### Review Types

| Review | Focus |
| --- | --- |
| Self-review | Spelling, formatting, completeness |
| Peer technical review | Accuracy, completeness, feasibility |
| Reader review | Can the intended audience follow the document? |
| Formal approval | Authorization and sign-off |

#### Document Review Checklist

| Area | Check |
| --- | --- |
| Accuracy | Tag names, addresses, and values match the I/O list and code |
| Completeness | All required sections are present, no unresolved placeholders |
| Consistency | Terms, units, and formats are uniform |
| Clarity | Sentences are short, active, and unambiguous |
| Traceability | Requirements map to design, code, and tests |
| Safety | Warnings are correct, visible, and positioned before the step |
| Control | ID, revision, date, approver, and change history are present |

### Tools and Docs-as-Code

Tool capabilities and file formats vary by vendor and version; verify in your environment.

| Need | Common tools |
| --- | --- |
| Word processing and templates | Microsoft Word, LibreOffice Writer |
| Plain-text documentation | Markdown with a static site generator or document converter |
| Diagrams | Draw.io (diagrams.net), Visio, Mermaid, PlantUML |
| Electrical CAD | EPLAN, AutoCAD Electrical, other vendor CAD tools |
| PLC project documentation | Built-in cross-reference and documentation printing in vendor IDEs |
| Requirements management | Spreadsheets, Jira, dedicated requirements tools |
| Version control | Git, with Git LFS for large binaries |
| Review and collaboration | Pull requests, tracked changes, comment threads |

#### Docs-as-Code Workflow

Docs-as-code treats documentation like source code: written in plain text, stored in version control, reviewed through pull requests, and built automatically into deliverables.

```mermaid
flowchart LR
    A[Edit Markdown source] --> B[Commit to Git]
    B --> C[Pull request and review]
    C --> D[Automated checks: links, spelling, formatting]
    D --> E[Build PDF or HTML]
    E --> F[Release with PLC software tag]
```

Benefits: readable diffs, traceable history, consistent templates, and the ability to tie a documentation release to a specific software release. Limitations: non-technical stakeholders may prefer word-processor formats, so many teams export to PDF or Word for formal sign-off.

#### Suggested Repository Layout

```text
project-docs/
├── README.md
├── CHANGELOG.md
├── glossary.md
├── requirements/
│   └── fds.md
├── design/
│   ├── architecture.md
│   ├── control-narrative.md
│   └── diagrams/
├── io/
│   └── io-list.csv
├── testing/
│   ├── test-plan.md
│   └── results/
├── manuals/
│   ├── operator.md
│   └── maintenance.md
└── templates/
```

### Documenting Changes and Maintaining the As-Built Record

PLC programs change over their lifetime. Without discipline, documentation drifts from reality.

| Practice | Description |
| --- | --- |
| Management of change (MOC) | A formal process for proposing, reviewing, approving, and recording changes |
| Change request record | Description, reason, impact, approvals, test evidence |
| Update trigger | Any code, I/O, or setpoint change triggers a documentation check |
| As-built markup | Record final field wiring and program state after commissioning |
| Backup with notes | Store program backups with date, version, and a short description |
| Release notes | Summarize functional changes per release for maintenance staff |

**Example**

| Field | Entry |
| --- | --- |
| Change ID | CR-2026-014 |
| Description | Increase fill timeout from 8 s to 10 s |
| Reason | Slower viscous product caused nuisance AL-101 alarms |
| Impact | REQ-04, TC-04, AL-101 text, operator manual section 6.2 |
| Verification | TC-04 re-run, result Pass, 2026-11-24 |
| Approved by | M. Reyes |

### Technical Communication Beyond Documents

Professional practice also includes shorter, time-sensitive communication.

#### Email and Messaging

- Put the request or decision in the first sentence, then supply context.
- Use specific subject lines ("Line 3: Approval needed for fill timeout change").
- Number questions so the reader can reply item by item.
- Attach or link the controlled document revision, not an unlabeled copy.

#### Incident and Fault Reports

| Section | Content |
| --- | --- |
| Summary | What happened, when, and the impact |
| Timeline | Sequence of events with timestamps |
| Evidence | Alarm log, trend captures, photographs |
| Root cause | Verified cause, or "under investigation" if not confirmed |
| Corrective action | What was done, and what will prevent recurrence |
| Follow-up | Owner and due date |

Separate observed facts from hypotheses. Label unverified causes clearly.

#### Shift Handover Notes

Handover notes should list system state, active alarms, temporary changes or bypasses, and pending actions. Record temporary overrides with who authorized them and when they must be removed.

### Accessibility and Inclusive Writing

- Provide alt text for diagrams and screenshots that carry meaning.
- Use sufficient color contrast and avoid color-only encoding.
- Use headings and lists for structure so that screen readers and search tools can navigate.
- Consider translation: short sentences, consistent terminology, and avoiding idioms improve machine and human translation. Safety-critical text for multilingual sites should be reviewed by qualified translators.
- Use a readable font size on printed manuals used on the plant floor, and consider laminated quick-reference cards in harsh environments.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Writing for yourself | Reader cannot follow the document | Define the audience first |
| Vague requirements | Disputes at acceptance | Use measurable criteria and shall-statements |
| Duplicated facts in multiple documents | Inconsistencies after changes | Keep one source of truth and reference it |
| Inconsistent tag names | Confusion during troubleshooting | Generate documents from a single tag list where possible |
| Documenting after the project ends | Missing rationale, errors | Write incrementally during design and commissioning |
| Overlong prose without structure | Reader skips important content | Use headings, tables, and numbered steps |
| Warnings buried in paragraphs | Safety risk | Place warnings before the relevant step, visually distinct |
| Comments that restate syntax | Noise without value | Comment intent and reasons |
| Skipping peer review | Undetected errors | Require independent review before release |
| Unlabeled temporary changes | Hidden bypasses remain active | Log and tag every temporary override with an expiry |

### Self-Assessment Rubric

| Criterion | Developing | Proficient | Strong |
| --- | --- | --- | --- |
| Audience focus | Single generic document | Documents differentiated by role | Reader profiles drive structure and tone |
| Requirements | Informal statements | Numbered and testable | Numbered, testable, traced to design and tests |
| Clarity | Long, ambiguous sentences | Mostly clear and consistent | Concise, plain, parallel, and unambiguous |
| Code documentation | Sparse comments | Headers and meaningful comments | Requirement-linked, units stated, reviewed |
| Visuals | Text only | Relevant diagrams | Standards-based diagrams with captions and legends |
| Document control | None | IDs and revisions | Full control, approvals, change linkage |
| Maintenance | Written once | Updated on request | Updated as part of every change |

### Practice Exercises

1. Rewrite the following vague statement as three testable requirements: "The mixer should run well and stop safely when something is wrong."
2. Produce an I/O list excerpt for a motor starter with start, stop, overload, and run-feedback signals, including tag, address, type, and description.
3. Write a 150-word control narrative for a two-pump lead/lag sequence with alternation and failure response.
4. Add a header block and rung comments to a latching start/stop circuit, linking each rung to a requirement.
5. Draft a five-step operator procedure for resetting a latched fault, including a correctly placed warning.
6. Review a colleague's one-page specification using the review checklist and record your comments as a table.
7. Create a change request record for increasing a conveyor speed limit and list every document that would need updating.

### Conclusion

Technical writing for PLC work combines clear language, precise requirements, structured documents, and disciplined change control. Strong documentation follows the reader's task, uses consistent tag names and units, links requirements to code and tests, and uses diagrams and tables where they communicate faster than prose. Treating documentation as a living, reviewed, version-controlled deliverable keeps it aligned with the as-built system and reduces risk during operation, maintenance, and audit.

### Related Topics

- Functional Design Specification and control narrative writing
- Requirements engineering and traceability management
- Alarm management documentation (ISA-18.2) and HMI standards (ISA-101)
- Version control and docs-as-code workflows for automation projects
- Factory and Site Acceptance Test documentation
- Safety documentation and risk assessment records (ISO 12100, ISO 13849-1)
- Cybersecurity documentation (IEC 62443)
- Presenting technical work: slide decks, demos, and interviews
- Writing maintenance manuals and training materials
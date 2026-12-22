## Portfolio Documentation and Presentation


### Purpose and Scope

A PLC portfolio is a curated, evidence-backed collection of control-system projects. It shows that you can specify, design, program, test, document, and communicate an automation solution. Code alone rarely proves this. Reviewers want to see how requirements became logic, how the logic was verified, and how a maintenance technician could operate and troubleshoot the result.

This topic covers:

- Selecting and structuring portfolio projects
- Producing the standard documentation package for a PLC project
- Documenting code, I/O, alarms, tests, and safety considerations
- Using version control and exports
- Quantifying results honestly
- Presenting through written case studies, slide decks, demo videos, and interviews

**Key Points**

- Documentation is evidence. Every claim ("robust", "optimized", "safe") should link to an artifact such as a test record, a log, or a diagram.
- Present information in layers: a one-page summary first, then a case study, then the full technical package.
- Distinguish simulated results from measured results on real hardware, and never imply certification you do not hold.
- Treat the portfolio as a maintained deliverable with revisions, not a one-time upload.

### Audience Analysis

Different readers look for different things. Design each layer of the portfolio for a specific audience.

| Audience | Primary question | What to give them | Typical depth |
| --- | --- | --- | --- |
| Recruiter / HR screener | Is this person relevant to the role? | One-page summary, tech stack list, outcome statements | Seconds to minutes [Inference] |
| Controls lead / technical interviewer | Is the design sound and standards-aware? | Architecture diagram, state machines, code excerpts, test evidence | 10–30 minutes |
| Client / stakeholder | Does it meet the requirements and is it operable? | Functional specification, acceptance results, operator guide | Requirement-level |
| Instructor / assessor | Are all rubric criteria demonstrated? | Traceability matrix, full package, reflection | Complete |
| Maintenance technician | How do I diagnose a fault? | I/O list, alarm list, troubleshooting guide, drawings | Task-level |

### Portfolio Architecture

Use progressive disclosure, so a reader can stop at any layer and still understand your work.

| Layer | Content | Format | Length |
| --- | --- | --- | --- |
| L0: Landing page | Name, skills matrix, project tiles, contact | Web page or PDF cover | 1 page |
| L1: Project summary | Problem, solution, key result, stack, one image | README top section | Half page |
| L2: Case study | Requirements, architecture, design decisions, results, lessons | PDF or Markdown | 2–4 pages |
| L3: Technical package | FDS, I/O list, drawings, code, test records, exports | Repository folder | Complete |
| L4: Media | Demo video, HMI screenshots, hardware photos | MP4, PNG | 2–3 min video |

### Selecting Projects

Three to five well-documented projects usually beat ten thin ones. Choose them for breadth of competency:

| Competency | Example project theme |
| --- | --- |
| Discrete sequencing and state machines | Bottle filling and capping, pick-and-place cell |
| Analog control and tuning | Tank level or temperature loop with PID |
| Motion and drives | Conveyor with VFD speed control, servo positioning |
| Communications and integration | Modbus TCP, OPC UA, EtherNet/IP, or PROFINET data exchange |
| HMI/SCADA and alarms | Operator interface with ISA-18.2-style alarm design |
| Diagnostics and maintainability | Fault codes, first-out alarm logic, runtime counters |
| Safety awareness | Documented safety concept with risk assessment (scope clearly stated) |

### Standards and References Worth Citing

Referencing recognized standards shows professional awareness. Cite a standard only where you actually applied it.

| Standard | Relevance to portfolio documentation |
| --- | --- |
| IEC 61131-3 | PLC programming languages (LD, FBD, ST, IL, SFC) and program organization units |
| IEC 60848 (GRAFCET) | Sequential behavior specification diagrams |
| IEC 60617 | Graphical symbols for electrical diagrams |
| ISA-5.1 | Instrumentation symbols and identification for P&IDs |
| ISA-88 | Batch control models, states, and terminology |
| ISA-101 | HMI design philosophy |
| ISA-18.2 | Alarm management lifecycle and rationalization |
| IEC 81346 | Reference designation of plant components |
| IEC 60204-1 / NFPA 79 | Electrical equipment of machines (panel design) |
| ISO 12100 / ISO 13849-1 | Risk assessment and safety-related control performance levels |
| IEC 62443 | Industrial cybersecurity |

### The Project Documentation Package

The diagram below shows the lifecycle phases, the artifacts each phase produces, and the cross-cutting practices that apply throughout.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="100%" role="img" aria-label="Portfolio documentation lifecycle (svg_diagram)">
<title>Portfolio Documentation Lifecycle (svg_diagram)</title>
<rect x="0" y="0" width="800" height="330" rx="10" fill="#ffffff" stroke="#cbd5e1" />
<text x="400" y="32" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Portfolio Documentation Lifecycle (svg_diagram)</text>
<rect x="31" y="60" width="108" height="50" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<rect x="157" y="60" width="108" height="50" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<rect x="283" y="60" width="108" height="50" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<rect x="409" y="60" width="108" height="50" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<rect x="535" y="60" width="108" height="50" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<rect x="661" y="60" width="108" height="50" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="85" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">1. Requirements</text>
<text x="211" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">2. Design</text>
<text x="337" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">3. Implementation</text>
<text x="463" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">4. Verification</text>
<text x="589" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">5. Delivery</text>
<text x="715" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#0f172a">6. Presentation</text>
<line x1="139" y1="85" x2="157" y2="85" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="265" y1="85" x2="283" y2="85" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="391" y1="85" x2="409" y2="85" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="517" y1="85" x2="535" y2="85" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="643" y1="85" x2="661" y2="85" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<rect x="31" y="120" width="108" height="72" rx="4" fill="#f8fafc" stroke="#e2e8f0" />
<rect x="157" y="120" width="108" height="72" rx="4" fill="#f8fafc" stroke="#e2e8f0" />
<rect x="283" y="120" width="108" height="72" rx="4" fill="#f8fafc" stroke="#e2e8f0" />
<rect x="409" y="120" width="108" height="72" rx="4" fill="#f8fafc" stroke="#e2e8f0" />
<rect x="535" y="120" width="108" height="72" rx="4" fill="#f8fafc" stroke="#e2e8f0" />
<rect x="661" y="120" width="108" height="72" rx="4" fill="#f8fafc" stroke="#e2e8f0" />
<g font-family="Arial, sans-serif" font-size="10" fill="#1e293b" text-anchor="middle">
<text x="85" y="142">Scope &amp; goals</text>
<text x="85" y="159">Functional spec</text>
<text x="85" y="176">I/O list draft</text>
<text x="211" y="142">P&amp;ID / layout</text>
<text x="211" y="159">Network diagram</text>
<text x="211" y="176">Control narrative</text>
<text x="337" y="142">PLC code (ST/LD)</text>
<text x="337" y="159">UDTs &amp; blocks</text>
<text x="337" y="176">HMI screens</text>
<text x="463" y="142">Test cases</text>
<text x="463" y="159">Simulation logs</text>
<text x="463" y="176">FAT/SAT records</text>
<text x="589" y="142">Backups &amp; exports</text>
<text x="589" y="159">Git repo + tags</text>
<text x="589" y="176">Handover pack</text>
<text x="715" y="142">Demo video</text>
<text x="715" y="159">Slide deck</text>
<text x="715" y="176">README + summary</text>
</g>
<rect x="31" y="215" width="738" height="40" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="400" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#78350f">Version control, change log, and document revision tracking span every phase</text>
<rect x="31" y="265" width="738" height="40" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="400" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#7f1d1d">Sanitize credentials, IP addresses, client data, and licensed content before publishing</text>
</svg>

#### Core Artifact Catalog

| # | Artifact | Purpose | Minimum content |
| --- | --- | --- | --- |
| 1 | Project summary | Orient the reader fast | Problem, approach, stack, outcome, role |
| 2 | Requirements and Functional Design Specification (FDS) | Define what the system must do | Numbered requirements (REQ-xx), operating modes, constraints, assumptions |
| 3 | System architecture | Show hardware and network topology | PLC, remote I/O, drives, HMI, switches, protocols, addressing scheme |
| 4 | I/O list | Single source of truth for field signals | Tag, address, type, description, range/units, wiring notes |
| 5 | Electrical and process drawings | Show how signals are wired and what the process is | Schematic excerpts, P&ID or process sketch, panel layout (or logical diagrams for simulation-only projects) |
| 6 | Control narrative / sequence of operations | Describe behavior in prose | Modes, startup, normal run, stop, fault handling, interlocks |
| 7 | State and sequence diagrams | Make behavior unambiguous | State machine, SFC, or GRAFCET with transition conditions |
| 8 | Software design description | Explain program structure | Task configuration, program organization units (POUs), data types, naming convention, memory map |
| 9 | Annotated source and exports | Provide the actual logic | Commented code, exported project files, library list |
| 10 | HMI/SCADA design | Show the operator experience | Screen hierarchy, navigation, color/symbol conventions, screenshots |
| 11 | Alarm and interlock matrix | Show the safety and diagnostic intent | ID, condition, priority, consequence, operator action |
| 12 | Test plan and results | Prove it works | Test cases, expected vs actual, evidence, pass/fail |
| 13 | Operation and troubleshooting guide | Make it maintainable | Start/stop procedure, common faults, diagnostic steps |
| 14 | Revision history and lessons learned | Show engineering maturity | Change log, defects found, design trade-offs, future work |
| 15 | Safety and cybersecurity notes (if applicable) | Show risk awareness | Hazards considered, safeguards, scope limits, access control approach |

### Document Control

Even portfolio documents benefit from a consistent control block. It signals professional habits and makes revisions traceable.

| Field | Example |
| --- | --- |
| Document ID | BF-FDS-001 |
| Title | Bottle Filling Station Functional Design Specification |
| Revision | B |
| Date | 2026-11-24 |
| Author / Reviewer | A. Santos / peer reviewer |
| Status | Draft / Reviewed / Released |

Maintain a revision table at the end of each document:

| Rev | Date | Description of change | Author |
| --- | --- | --- | --- |
| A | 2026-11-10 | Initial release | A. Santos |
| B | 2026-11-24 | Added transmitter range-fault requirement (REQ-05) | A. Santos |

### Worked Example: Bottle Filling and Capping Station

The following example shows how the artifacts connect. The project is a simulated or bench-built station that fills a bottle to a level setpoint, applies a cap, and reports faults.

#### Requirements Excerpt

| ID | Requirement |
| --- | --- |
| REQ-01 | The station shall start sequencing only when enabled and no fault is latched. |
| REQ-02 | The fill valve shall open only when a bottle is detected at the fill position. |
| REQ-03 | The fill valve shall close when the measured level reaches the setpoint. |
| REQ-04 | A fill-timeout fault shall be raised if the fill exceeds 8 s, and the valve shall close. |
| REQ-05 | A level transmitter range fault shall be raised if the scaled level is outside 0–300 mm, and the valve shall close. |
| REQ-06 | A latched fault shall require an operator reset before the sequence resumes. |
| REQ-07 | Removing the enable command shall return the station to idle with the valve closed. |

#### I/O List Excerpt

Addresses are placeholders. Use the actual addressing scheme of your platform.

| Tag | Address | Type | Description | Notes |
| --- | --- | --- | --- | --- |
| I_StartPB | %IX0.0 | DI | Start pushbutton | Normally open contact |
| I_StopPB | %IX0.1 | DI | Stop pushbutton | Normally closed wiring; TRUE means healthy, so a wire break reads as a stop |
| I_BottlePE | %IX0.2 | DI | Bottle presence photoeye | Document the sensor's light/dark-operate setting |
| I_SafetyOK | %IX0.3 | DI | Safety relay status feedback | Monitoring only; not part of the safety function |
| Q_FillValve | %QX0.0 | DO | Fill solenoid valve | 24 VDC; fail-closed on de-energization |
| Q_Conveyor | %QX0.1 | DO | Conveyor run command | Via contactor or VFD |
| Q_BeaconGrn | %QX0.2 | DO | Green beacon (running) |  |
| Q_BeaconRed | %QX0.3 | DO | Red beacon (fault) |  |
| AI_Level | %IW0 | AI | Level transmitter, 4–20 mA | 0–300 mm range |

The raw analog value is converted to engineering units by linear scaling:

$$EU = EU_{min} + \frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}} \times (EU_{max} - EU_{min})$$

For an analog input where $Raw_{min} = 0$ and $Raw_{max} = 27648$ map to 4–20 mA (a common convention on some analog modules; verify against the module datasheet), a raw value of 13824 gives $EU = 0 + 0.5 \times 300 = 150$ mm.

Document the signal-quality policy as well. Many 4–20 mA transmitters follow NAMUR NE 43, which treats currents roughly below 3.6 mA or above 21 mA as failure indications. Verify the exact thresholds for your device and describe how your code reacts to them.

#### Behavior Diagram

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> WaitBottle: xEnable TRUE
    WaitBottle --> Filling: xBottlePresent TRUE
    Filling --> Done: level at or above setpoint
    Filling --> Fault: timeout, range error, or bottle removed
    Done --> WaitBottle: bottle removed
    Fault --> Idle: reset rising edge
    note right of Idle : Any non-fault state returns to Idle when xEnable is FALSE
```

#### Annotated Structured Text Source

Structured Text (ST) is the IEC 61131-3 textual language, similar in style to Pascal. The block below uses a header comment for traceability, intent-focused inline comments, and a state machine implemented with `CASE`. Syntax for enumerations, qualified member access, and edge-detection instances varies by vendor and dialect, so verify against your target compiler.

```pascal
(*==============================================================
  Block        : FB_FillStation
  Type         : Function Block (IEC 61131-3 Structured Text)
  Version      : 1.2.0
  Author       : A. Santos
  Purpose      : Controls the fill sequence for one bottle position.
  Requirements : REQ-01 to REQ-07 (document BF-FDS-001 rev B)
  Dependencies : E_FillState (enumeration)
  Design notes : Fill valve is fail-closed; every fault path
                 de-energizes the valve output.
==============================================================*)
FUNCTION_BLOCK FB_FillStation
VAR_INPUT
    xEnable        : BOOL;   // Station enabled by line supervisor
    xBottlePresent : BOOL;   // TRUE when photoeye detects a bottle
    rLevel_mm      : REAL;   // Scaled level transmitter value [mm]
    rLevelSP_mm    : REAL;   // Fill level setpoint [mm]
    xReset         : BOOL;   // Operator fault reset
END_VAR
VAR_OUTPUT
    xFillValve     : BOOL;   // Fill solenoid command
    xBusy          : BOOL;   // Fill in progress
    xDone          : BOOL;   // Fill complete for current bottle
    xFault         : BOOL;   // Latched fault indication
    eState         : E_FillState;
END_VAR
VAR
    tonFillTimeout : TON;    // REQ-04: 8 s fill supervision
    rtReset        : R_TRIG; // Rising edge of reset, REQ-06
END_VAR

rtReset(CLK := xReset);
tonFillTimeout(IN := (eState = E_FillState.Filling), PT := T#8S);

// REQ-07: loss of enable returns to Idle unless a fault is latched
IF NOT xEnable AND (eState <> E_FillState.Fault) THEN
    eState := E_FillState.Idle;
END_IF;

CASE eState OF
    E_FillState.Idle:
        xFillValve := FALSE;
        xBusy      := FALSE;
        xDone      := FALSE;
        xFault     := FALSE;
        IF xEnable THEN                       // REQ-01
            eState := E_FillState.WaitBottle;
        END_IF;

    E_FillState.WaitBottle:
        xFillValve := FALSE;
        xBusy      := FALSE;
        xDone      := FALSE;
        IF xBottlePresent THEN                // REQ-02
            eState := E_FillState.Filling;
        END_IF;

    E_FillState.Filling:
        xFillValve := TRUE;
        xBusy      := TRUE;
        // REQ-04 and REQ-05: timeout, implausible level, or lost bottle
        IF tonFillTimeout.Q
           OR (rLevel_mm < 0.0) OR (rLevel_mm > 300.0)
           OR NOT xBottlePresent THEN
            eState := E_FillState.Fault;
        ELSIF rLevel_mm >= rLevelSP_mm THEN   // REQ-03
            eState := E_FillState.Done;
        END_IF;

    E_FillState.Done:
        xFillValve := FALSE;
        xBusy      := FALSE;
        xDone      := TRUE;
        IF NOT xBottlePresent THEN
            eState := E_FillState.WaitBottle;
        END_IF;

    E_FillState.Fault:
        xFillValve := FALSE;                  // Fail-closed
        xBusy      := FALSE;
        xFault     := TRUE;
        IF rtReset.Q THEN                     // REQ-06
            eState := E_FillState.Idle;
        END_IF;
END_CASE;
```

#### Requirements Traceability Matrix

| Req ID | Design element | Code location | Test case |
| --- | --- | --- | --- |
| REQ-01 | State Idle to WaitBottle transition | `FB_FillStation`, Idle branch | TC-01 |
| REQ-02 | Bottle-presence permissive | WaitBottle branch | TC-02 |
| REQ-03 | Level comparison | Filling branch, `ELSIF` | TC-03 |
| REQ-04 | 8 s supervision timer | `tonFillTimeout` | TC-04 |
| REQ-05 | Range plausibility check | Filling branch, fault condition | TC-05 |
| REQ-06 | Edge-triggered reset | Fault branch, `rtReset` | TC-06 |
| REQ-07 | Global enable check | Pre-`CASE` guard | TC-07 |

Requirement coverage can be reported as:

$$Coverage = \frac{N_{verified}}{N_{total}} \times 100\%$$

#### Test Plan and Results

**Output**

| TC | Stimulus | Expected result | Actual | Pass/Fail | Evidence |
| --- | --- | --- | --- | --- | --- |
| TC-01 | Set xEnable TRUE with no fault | State becomes WaitBottle | As expected | Pass | Trend screenshot |
| TC-02 | Assert xBottlePresent | xFillValve TRUE, state Filling | As expected | Pass | Watch-table capture |
| TC-03 | Ramp level to setpoint | Valve FALSE, xDone TRUE | As expected | Pass | Trend screenshot |
| TC-04 | Hold level below setpoint for more than 8 s | Fault state, valve FALSE | As expected | Pass | Log excerpt |
| TC-05 | Force scaled level to 350 mm | Fault state, valve FALSE | As expected | Pass | Watch-table capture |
| TC-06 | Pulse xReset in Fault | State returns to Idle, xFault FALSE | As expected | Pass | Log excerpt |
| TC-07 | Drop xEnable during Filling | Idle, valve FALSE | As expected | Pass | Trend screenshot |

Record the software version, firmware or runtime version, test date, and whether tests ran on simulation or physical hardware.

#### Alarm Rationalization Excerpt

Alarm management practice (ISA-18.2) asks that every alarm be justified, prioritized, and tied to an operator action.

| Alarm ID | Condition | Priority | Consequence if ignored | Operator action |
| --- | --- | --- | --- | --- |
| AL-101 | Fill exceeds 8 s | Medium | Product loss, possible overflow | Inspect valve and bottle position, then reset |
| AL-102 | Level signal out of range | High | Fill control is blind to level | Check transmitter wiring and power, then reset |
| AL-103 | Bottle removed during fill | Medium | Spillage | Clear area, reposition bottle, then reset |

### Code Documentation Standards

#### Naming Convention

Publish your convention in the repository so reviewers can read your code consistently.

| Element | Convention | Example |
| --- | --- | --- |
| BOOL variable | `x` prefix | `xBottlePresent` |
| INT / DINT | `i` / `di` prefix | `iPartCount` |
| REAL | `r` prefix | `rLevel_mm` |
| TIME | `t` prefix | `tFillTime` |
| Function block | `FB_` prefix | `FB_FillStation` |
| Enumeration | `E_` prefix | `E_FillState` |
| Structure / UDT | `ST_` or `UDT_` prefix | `UDT_Alarm` |
| Physical input / output | `I_` / `Q_` prefix | `I_StartPB`, `Q_FillValve` |
| Alarm | `AL_` prefix | `AL_FillTimeout` |

Include engineering units in names or comments (`_mm`, `_degC`, `_bar`).

#### Commenting Principles

- Comment the intent and the reason, not the syntax. "REQ-04: supervise fill to prevent overflow" helps more than "start timer".
- Put a header block on every POU with purpose, version, requirement links, and design notes.
- In Ladder Logic, give every network or rung a title and a short description.
- Document non-obvious constants (timeouts, scaling limits) and where each value came from.
- Remove dead code, or isolate it and mark it clearly. Commented-out logic with no explanation lowers perceived quality.
- Keep comments synchronized with code. A stale comment is worse than none.

#### Structure and Maintainability Practices

- Use reusable function blocks and parameterized instances instead of copy-pasted logic.
- Separate concerns: input conditioning, sequencing, output mapping, and diagnostics.
- Centralize output writes so each physical output is driven from one place.
- Provide diagnostic outputs (state number, fault code) that the HMI can display.

### Version Control and Exports

Version control shows professional workflow and makes your history reviewable. Many PLC project files are binary or proprietary, so a text-friendly export matters for readable diffs. Export capability and format details vary by platform and software version; verify them for your toolchain.

| Platform family | Commonly used text-friendly artifact | Notes |
| --- | --- | --- |
| Rockwell Studio 5000 | L5X (XML) export | Human-readable but verbose; useful for diffs and archival |
| Siemens TIA Portal | SCL/other source files; XML export via the Openness API | Availability depends on version and licensing |
| Beckhoff TwinCAT 3 | XML-based project and POU files | Generally diff-friendly |
| CODESYS-based runtimes | PLCopen XML export | Standardized interchange; fidelity can vary |
| OpenPLC | `.st` source and PLCopen XML | Open-source tooling suits public portfolios |

#### Recommended Repository Layout

```text
bottle-filling-station/
├── README.md
├── LICENSE
├── CHANGELOG.md
├── docs/
│   ├── 01-summary.md
│   ├── 02-requirements-fds.md
│   ├── 03-architecture.md
│   ├── 04-io-list.csv
│   ├── 05-control-narrative.md
│   ├── 06-alarm-matrix.md
│   ├── 07-test-plan-and-results.md
│   ├── 08-operation-and-troubleshooting.md
│   └── images/
├── drawings/
│   ├── schematics/
│   └── pid/
├── plc/
│   ├── source/            (ST/LD exports, text-friendly)
│   ├── project-archive/   (native project, via Git LFS if large)
│   └── libraries/
├── hmi/
│   ├── screens/
│   └── screenshots/
├── tests/
│   ├── test-cases.csv
│   └── evidence/
└── media/
    └── demo.mp4
```

#### Commit Conventions

```text
feat(fill): add level transmitter range check (REQ-05)
fix(hmi): correct alarm color for AL-102
docs(fds): add REQ-05 and update traceability matrix
test: record TC-05 evidence
chore: export PLCopen XML for release v1.2.0
```

Tag releases (`v1.0.0`, `v1.1.0`) and note the matching documentation revisions in `CHANGELOG.md`.

#### Ignore Rules

```text
# Adapt per vendor; verify which files are regenerated automatically
*.bak
*.tmp
*.log
~$*
.vs/
Backups/

# Never commit secrets
*.pfx
*.key
.env
```

**Key Points**

- Use Git LFS or release assets for large binary project archives.
- Record software, firmware, and library versions in the README so the project can be reopened.
- Review diffs of your own exports before committing to make sure nothing sensitive (passwords, IP addresses, serial numbers) is included.

### Evidence, Metrics, and Honest Reporting

Quantified outcomes make a case study memorable, but each number must be defensible. Label whether it was measured on hardware, on a simulator, or calculated.

#### Scan Time Documentation

Report the observed scan or cycle time and the method used to measure it. A simple model is:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{svc}$$

where $T_{in}$ is input update, $T_{prog}$ is program execution, $T_{out}$ is output update, and $T_{svc}$ is communications and housekeeping overhead. Many platforms expose last, minimum, and maximum scan time diagnostics. Quote the maximum as well as the average, since worst-case behavior is what matters for deterministic control.

#### Overall Equipment Effectiveness Example

Overall Equipment Effectiveness (OEE) combines availability, performance, and quality:

$$OEE = A \times P \times Q$$

with:

$$A = \frac{T_{run}}{T_{planned}}, \quad P = \frac{T_{ideal} \times N_{total}}{T_{run}}, \quad Q = \frac{N_{good}}{N_{total}}$$

**Example**

A hypothetical simulated shift has 480 min of planned production time and 48 min of downtime, so run time is 432 min. The ideal cycle time is 2 s per bottle, and the station produced 11,664 bottles, of which 11,081 were good.

- $A = 432 / 480 = 0.90$
- $P = (2 \times 11664) / (432 \times 60) = 23328 / 25920 = 0.90$
- $Q = 11081 / 11664 \approx 0.95$
- $OEE = 0.90 \times 0.90 \times 0.95 \approx 0.77$, or about 77%

If these numbers come from a simulation, say so in the case study.

#### Evidence Types

| Evidence | What it proves |
| --- | --- |
| Trend or oscilloscope-style capture | Dynamic behavior (response, overshoot, timing) |
| Watch-table or online-monitor screenshot | Logic state at a known moment |
| Test log with timestamps | Repeatability |
| Before/after comparison | Impact of a design change |
| Peer or instructor review notes | Independent validation |

### Ethics, Confidentiality, and Safety Claims

- **Sanitize** client or employer work. Remove proprietary code, drawings, process parameters, customer names, IP addresses, serial numbers, and credentials. Obtain written permission when in doubt.
- **Respect licensing.** Vendor libraries, sample programs, and templates may not be redistributable. Check each license, and choose a license for your own work deliberately (for example, a permissive code license and an attribution license for documentation).
- **Represent your role accurately.** State what you personally designed, coded, tested, and commissioned versus what a team did.
- **Do not overstate safety.** Safety functions (emergency stop, guarding, safe torque off) are normally implemented with certified safety components and validated according to standards such as ISO 13849-1 or IEC 62061. A portfolio project can document hazards considered, the risk assessment method, and the intended safety architecture, but should state clearly that it is not a certified safety system.
- **Show security awareness.** Describe access control, network segmentation, and password handling at the concept level without revealing real credentials or topology of live systems. IEC 62443 provides a framework to reference.

### README Template

```markdown
# Project Title

One-sentence value statement: what the system does and why it matters.

## Overview
Problem, context, and scope. State whether the project was simulated, bench-built, or deployed.

## My Role
What I designed, programmed, tested, and documented.

## Technology Stack
- PLC platform and software version: <platform> <version>
- Languages: Structured Text, Ladder Diagram
- HMI/SCADA: <tool and version>
- Network/protocols: <protocols>
- Simulation: <tool>

## System Architecture
Embed the architecture diagram and a short description.

## Key Design Decisions
1. Decision, alternatives considered, rationale.

## Verification
Link to the test plan and traceability matrix. Summarize coverage and results.

## Results
Quantified outcomes, clearly labeled as simulated or measured.

## Repository Guide
Folder map and where to find the I/O list, FDS, and code.

## How to Run or Reproduce
Software versions, import steps, and simulation setup.

## Lessons Learned and Future Work

## License and Acknowledgments
```

### Documentation Review Workflow

```mermaid
flowchart TD
    A[Complete project build] --> B[Sanitize IP, credentials, and client data]
    B --> C[Generate exports and documents]
    C --> D[Peer review against checklist]
    D -->|Gaps found| C
    D -->|Passes| E[Publish repository and PDF case study]
    E --> F[Record demo and prepare slides]
    F --> G[Rehearse and collect feedback]
    G --> H[Iterate on portfolio]
    H --> C
```

### Presentation Strategy

#### Choosing Formats

| Format | Best for | Notes |
| --- | --- | --- |
| Repository with README | Technical reviewers | Link directly from résumé or profile |
| PDF case study | Offline sharing, applications | Add bookmarks, embed key diagrams, keep to 2–4 pages per project |
| Slide deck | Interviews, defenses, presentations | One message per slide |
| Demo video | Showing behavior without hardware | 2–3 minutes, with captions or narration |
| Live demo | Technical interviews and defenses | Always have a recorded fallback |

#### Slide Deck Structure (10-Minute Technical Presentation)

| Slide | Content | Time |
| --- | --- | --- |
| 1 | Title and one-line value statement | 0:30 |
| 2 | Problem and context | 1:00 |
| 3 | Requirements and constraints | 1:00 |
| 4 | System architecture diagram | 1:00 |
| 5 | Control strategy and state machine | 1:30 |
| 6 | Code highlights (one or two short excerpts) | 1:30 |
| 7 | HMI and alarm design | 1:00 |
| 8 | Verification evidence | 1:00 |
| 9 | Results and lessons learned | 1:00 |
| 10 | Next steps and questions | 0:30 |

Slide design guidelines:

- One idea per slide, with a headline stating the takeaway ("Fill timeout prevents overflow", not "Timers").
- Prefer diagrams and screenshots to bullet text.
- Keep code excerpts to about 10–15 lines at a readable size, with the key lines highlighted.
- Use a consistent palette and font, and do not rely on color alone to convey meaning.
- Put detail in an appendix, not on the main slides.

#### Demo Video Script (2–3 Minutes)

| Time | Content |
| --- | --- |
| 0:00–0:15 | Context: what the system is and what you will show |
| 0:15–0:45 | Normal sequence: start, bottle detection, fill, completion |
| 0:45–1:30 | Fault injection: timeout, range error, reset behavior |
| 1:30–2:15 | Code and state-machine walkthrough tied to requirement IDs |
| 2:15–2:45 | Results, lessons learned, and repository link |

Record at a readable resolution, show the HMI and the online code view together if possible, and keep cursor movement deliberate. Add captions for accessibility.

#### Live Demo Risk Management

- Rehearse on the same machine and software version you will present on.
- Prepare a saved starting state and a reset script or procedure.
- Keep a recorded video fallback and offline copies of all documents.
- Avoid network dependencies, license-server dependencies, and last-minute updates.
- Decide in advance which fault you will inject and what the audience should see.

#### Telling the Story in Interviews

Use the STAR structure (Situation, Task, Action, Result) and keep each answer to roughly two minutes.

**Example**

> **Situation:** A bottle filling station overflowed whenever the level transmitter reading was lost.
>
> **Task:** Ensure the valve always fails to a safe state and the operator gets an actionable alarm.
>
> **Action:** I added a range plausibility check, an 8 s fill supervision timer, and a fail-closed output policy. I traced each to a numbered requirement and wrote test cases for them.
>
> **Result:** In simulation, all seven test cases passed, and injected transmitter failures closed the valve within one scan.

#### Preparing for Questions

Expect questions such as:

- Why did you choose a state machine over ladder-style latching logic?
- How did you handle a failed sensor or a lost communications link?
- How would you scale this to ten identical stations?
- What would you change if this ran on real hardware?
- How did you verify timing, and what was the maximum scan time?

Prepare short answers, and be candid about limitations and trade-offs. Saying "I did not test that, and here is how I would" is stronger than bluffing.

### Quality Checklist

Use this list before publishing a project.

| Area | Check |
| --- | --- |
| Completeness | Summary, FDS, I/O list, architecture, narrative, code, tests, and lessons are all present |
| Consistency | Tag names match across I/O list, code, HMI, and documents |
| Traceability | Every requirement maps to design, code, and a test |
| Accuracy | Results are labeled simulated or measured; no unsupported claims |
| Readability | Consistent headings, templates, and revision control blocks |
| Reproducibility | Software and firmware versions listed; import or run steps documented |
| Sanitization | No credentials, real IP addresses, client names, or licensed content |
| Accessibility | Alt text on images, captions on video, readable fonts and contrast |
| Presentation | Summary readable in under two minutes; demo has a fallback |

### Self-Assessment Rubric

| Criterion | Developing | Proficient | Strong |
| --- | --- | --- | --- |
| Requirements | Informal list | Numbered and testable | Numbered, testable, and traced to tests |
| Architecture | Single block diagram | Hardware and network diagrams | Hardware, network, and software structure with rationale |
| Code quality | Works, few comments | Headers, naming convention, modular blocks | Standards-aware, reviewed, reusable libraries |
| Verification | Informal checking | Written test cases | Coverage metric, evidence, fault injection |
| Alarms and HMI | Basic indicators | Alarm list with priorities | Rationalized alarms tied to actions and consequences |
| Presentation | Code dump | Structured case study | Layered portfolio, demo video, rehearsed talk |

### Common Pitfalls

- Uploading only the code with no explanation of the problem or the design.
- Inconsistent tag names between the I/O list, program, and HMI.
- Presenting simulated results as field-proven performance.
- Leaving real IP addresses, passwords, or client identifiers in exported files.
- Overloading slides with code or paragraphs of text.
- Skipping fault and edge-case testing and showing only the happy path.
- Letting documentation drift out of sync with the code after late changes.
- Claiming safety compliance or certification without the supporting process and components.

### Conclusion

Strong PLC portfolios pair working logic with disciplined documentation: numbered requirements, a clear I/O list, unambiguous behavior diagrams, annotated code, traceable tests, and honest reporting of results. Presentation then turns this material into a story for each audience, using a layered portfolio, a concise slide deck, a short demo video, and a rehearsed interview narrative. Keeping everything in version control, sanitized, and consistently formatted shows the habits employers and clients look for in a controls engineer.

### Related Topics

- Functional Design Specification writing and control narratives
- Requirements traceability and test management
- Factory Acceptance Testing (FAT) and Site Acceptance Testing (SAT) procedures
- Alarm management lifecycle (ISA-18.2) and HMI design (ISA-101)
- PLC version control, branching strategies, and CI-style validation of exported code
- PLC simulation tools and digital twins for demonstration
- Industrial cybersecurity documentation (IEC 62443)
- Technical writing for maintenance and operator manuals
- Interview preparation for controls and automation roles
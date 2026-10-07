## Code Review and Peer Review Practices


**Code review** is the systematic examination of program logic and configuration by one or more people other than the author, intended to find defects, improve quality, and share knowledge before the software is deployed. **Peer review** is the same activity performed between colleagues of comparable standing. In PLC work, review covers more than source code: it includes hardware configuration, I/O mapping, safety logic, alarm definitions, HMI bindings, drive parameters, and the impact of a change on a physical machine or process.

PLC review differs from general software review in four ways. Errors can injure people or damage equipment, so review is a safety-relevant activity. Graphical languages (ladder, function block diagram, sequential function chart) are difficult to compare with plain text diffs. Projects are frequently stored in proprietary binary formats. Changes are often made online on a running machine, so what is reviewed may not equal what is executing.

> Review tooling, regulatory expectations, and vendor compare features differ between platforms and versions. Verify platform-specific details against current vendor documentation and the standards that apply to your industry.

---

### Objectives of Review

- **Defect detection:** Find logic errors, missed edge cases, and incorrect scaling before commissioning, when correction is cheapest.
- **Safety assurance:** Confirm that interlocks, permissives, emergency stop handling, and fail-safe behavior are correct and unaffected by the change.
- **Standards conformance:** Verify naming, structure, and coding rules from the project standard.
- **Knowledge sharing:** Reduce dependence on a single author and train less experienced engineers.
- **Maintainability:** Check that the next engineer can understand the code at 3 a.m. during a breakdown.
- **Traceability:** Produce a record linking a change to its requirement, reviewer, and approval.

The cost argument is commonly expressed as a cost escalation model, where the effort to fix a defect grows with the stage at which it is found:

$$C_{fix}(s) \approx C_0 \cdot k^{s}$$

where $s$ is the stage index (design, offline test, factory acceptance test, site commissioning, production), $C_0$ is the base cost of fixing a defect at design stage, and $k > 1$ is an escalation factor. The exact value of $k$ varies by industry and is not a universal constant [Inference]. The qualitative conclusion, that later discovery costs more, is widely accepted.

---

### Review Types

| Type | Formality | Typical use | Participants |
| --- | --- | --- | --- |
| Over-the-shoulder | Informal | Small edits, quick sanity check | Author and one reviewer |
| Pair programming | Informal, continuous | Complex logic, knowledge transfer | Two engineers at one workstation |
| Tool-assisted (pull request) | Semi-formal | Routine changes in a repository | Author and one or more reviewers |
| Walkthrough | Semi-formal | Author presents logic to a group | Author, reviewers, sometimes operators |
| Technical review | Formal | Design or architecture validation | Domain experts, safety engineer |
| Inspection (Fagan-style) | Formal, defined roles | Safety-related or validated logic | Moderator, author, reader, reviewers, recorder |
| Audit | Formal, independent | Compliance or periodic checks | Independent auditor |

The level of formality should scale with the risk of the change. A cosmetic HMI label change does not need an inspection, whereas a change to a safety function or a batch recipe engine in a regulated plant does.

---

### Risk-Based Review Levels

```mermaid
flowchart TD
    A["Change proposed"] --> B{"Touches safety function or interlock?"}
    B -- Yes --> L3["Level 3: Formal inspection plus independent safety review"]
    B -- No --> C{"Affects process behavior, motion, or recipes?"}
    C -- Yes --> L2["Level 2: Peer review with test evidence and second approver"]
    C -- No --> D{"Cosmetic, comment, or documentation only?"}
    D -- Yes --> L0["Level 0: Self-check with commit note"]
    D -- No --> L1["Level 1: Single peer reviewer"]
```

**Example: Review level policy**

| Level | Trigger examples | Required reviewers | Required evidence |
| --- | --- | --- | --- |
| 0 | Comment fix, description text | None (author self-check) | Commit message |
| 1 | Alarm text, minor logic in non-critical routine | One peer | Diff or compare report |
| 2 | New sequence step, changed setpoint limits, scaling change | One peer plus lead engineer | Simulation results, compare report |
| 3 | Safety logic, emergency stop, guard interlocks, burner management | Peer, lead, and safety engineer | Formal checklist, verification test, sign-off record |

Changes to functional safety logic generally require revalidation under the applicable standard (for example IEC 61511 for process industries, IEC 62061 or ISO 13849 for machinery). Consult the requirements that apply to your system.

---

### Roles and Responsibilities

| Role | Responsibility |
| --- | --- |
| Author | Prepares the change, self-reviews first, supplies context and test evidence, and responds to comments without defensiveness |
| Reviewer | Examines the change against the checklist and requirements, records findings, and confirms fixes |
| Moderator (formal reviews) | Runs the meeting, keeps focus on defects, and ensures follow-up |
| Recorder (formal reviews) | Logs defects, decisions, and actions |
| Safety engineer | Confirms safety function integrity and the applicable safety standard requirements |
| Process or operations representative | Confirms the logic matches how the process actually operates |
| Approver | Authorizes release after review is complete |

**Key Points**

- The author should not be the sole approver of their own change.
- The reviewer needs enough context. A reviewer who does not understand the machine can only check syntax and style.
- Review the change, not the person. Comments should address the code.

---

### The Review Process

```mermaid
flowchart TD
    A["Author self-review and simulation test"] --> B["Prepare review package"]
    B --> C["Reviewer examines change against checklist"]
    C --> D["Comments and defects logged"]
    D --> E{"Defects found?"}
    E -- Yes --> F["Author fixes and resubmits"]
    F --> C
    E -- No --> G["Approver signs off"]
    G --> H["Merge or release, update version and log"]
    H --> I["Post-deployment verification"]
```

#### Step 1: Prepare the Review Package

A good package makes review fast and accurate.

- Change request or ticket describing what and why
- Version identifiers (before and after)
- Compare report or diff of the changes
- Affected I/O, tags, alarms, HMI screens, and drives
- Test evidence (simulation logs, screenshots, FAT results)
- Known risks and the rollback plan

**Size matters.** Review effectiveness falls as the amount of material grows. Guidance often cited in the literature suggests keeping a single review session short (commonly under about an hour) and limiting the amount reviewed at once, but the exact figures are context dependent [Inference]. Split large changes into smaller, independently reviewable pieces.

#### Step 2: Examine the Change

Read the change in the context of the surrounding logic, not as isolated lines. In ladder logic, a rung that looks correct alone can be defeated by a second coil or a forced value elsewhere.

#### Step 3: Record and Resolve Findings

Classify each finding so effort goes to the important ones.

| Severity | Meaning | Example |
| --- | --- | --- |
| Critical | Safety hazard or loss of a required safety function | E-stop reset allows automatic restart |
| Major | Incorrect behavior or process impact | Wrong scaling range on a pressure transmitter |
| Minor | Deviation from standard with no functional impact | Inconsistent tag name |
| Suggestion | Optional improvement | Consolidate duplicated logic into a function block |

#### Step 4: Verify and Close

The reviewer confirms that each finding is fixed, not just that the author replied. Then the approver releases the change.

---

### What to Review: A PLC-Specific Checklist

#### Requirements and Design

- The change matches the approved requirement or change request.
- The functional specification and I/O list are updated and consistent with the code.
- The impact on other machines, sequences, and interfaces has been assessed.

#### Logic Correctness

- Every output has one clear owner. Check for multiple writers to one tag (double coils, several routines or tasks writing the same variable), which is a frequent source of intermittent faults.
- Sequences cannot get stuck, skip steps, or restart unexpectedly after a fault or power cycle.
- State machines cover all states, and every state has a defined exit and a timeout where appropriate.
- Edge-triggered logic (one-shots, rising-edge detection) is used where a level would repeat an action.
- Timers, counters, and retentive memory behave correctly through mode changes, restarts, and download.
- Comparison and arithmetic handle limits, data type ranges, overflow, and division by zero.
- Analog scaling uses correct engineering ranges and handles sensor faults (out of range, wire break).

The standard linear scaling used for a raw analog input is:

$$EU = EU_{min} + (EU_{max} - EU_{min}) \cdot \frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}}$$

where $EU$ is the engineering-unit value, $Raw$ is the raw input count, and the subscripts denote the range endpoints. Reviewers should check the endpoints against the transmitter datasheet and the module's actual range, since a 4 to 20 mA signal may map to a raw range that does not start at zero.

#### Safety and Fail-Safe Behavior

- Safety functions are implemented in certified safety hardware or safety-rated function blocks where required, and standard logic does not override them.
- A fault, communication loss, or power loss drives outputs to the defined safe state.
- Emergency stop and guard interlocks require deliberate reset and do not allow automatic restart.
- Bypass and override functions are restricted, time-limited, logged, and visible to operators.
- Forced I/O and simulation modes cannot remain active unnoticed.
- The change does not alter a validated safety function without the required revalidation.

#### Interlocks and Permissives

- Every permissive and interlock is present, correct, and tested.
- Manual and maintenance modes do not defeat protective interlocks.
- Failure of an instrument (for example loss of a level transmitter) causes a safe outcome.

#### Alarms and Diagnostics

- Alarm limits, priorities, deadbands, and delays are appropriate and comply with the alarm philosophy (ISA-18.2 is a common reference).
- Alarm text tells the operator what happened and what to do.
- Diagnostic and communication health tags are monitored.

#### Structure and Maintainability

- Naming follows the project convention and tags are described.
- Code is modular and reusable. Duplicated logic is replaced by function blocks or instances.
- Magic numbers are replaced by named constants or configuration parameters.
- Comments explain intent and non-obvious decisions rather than restating the code.
- Scan time and memory impact are acceptable (check task load after the change).

#### Data, Recipes, and HMI

- Data types are correct and sized properly.
- Values written from the HMI are range checked in the PLC, not only on the screen.
- HMI tag bindings still resolve after renames.
- Recipe changes are validated and version controlled.

#### Communications and Security

- Network addresses, device names, and update rates are unique and documented.
- Passwords, keys, and secrets are not embedded in code or comments.
- Remote access and download rights follow the access control policy.

#### Testing and Deployment

- Test evidence covers normal operation, failure cases, and restart behavior.
- A rollback plan exists and a pre-download backup has been taken.
- The version number embedded in the controller and HMI is updated.
- The release package matches the reviewed version.

---

### Language-Specific Review Guidance

| Language | Review focus | Common defects |
| --- | --- | --- |
| Ladder Diagram (LD) | Rung order, coil ownership, seal-in and reset conditions, contact polarity | Duplicate coils, wrong normally-open versus normally-closed contact, missing reset path |
| Function Block Diagram (FBD) | Execution order, feedback loops, unconnected inputs | Implicit ordering errors, uninitialized inputs, unintended feedback |
| Structured Text (ST) | Control flow, type conversions, loop bounds, use of case statements | Missing ELSE branch, off-by-one array indexes, unbounded loops causing watchdog trips |
| Sequential Function Chart (SFC) | Transition conditions, parallel branch synchronization, step actions | Deadlock at a join, transitions that never become true, actions left active after step exit |

**Example: A defect a reviewer should catch**

The following logic contains two issues: the output is written from two places, and the analog value is not checked for a sensor fault.

```iecst
(* Location A: main sequence *)
Pump01_Run_Cmd := Seq_Step = 20;

(* Location B: manual routine, elsewhere in the program *)
IF Manual_Mode THEN
    Pump01_Run_Cmd := HMI_Pump01_Start;
END_IF;

(* Level control *)
Tank01_Level_Pv := (INT_TO_REAL(Io_Tank01_LevelRaw) / 27648.0) * 100.0;
IF Tank01_Level_Pv > 90.0 THEN
    Inlet_Valve_Close_Cmd := TRUE;
END_IF;
```

Review comments:

1. `Pump01_Run_Cmd` is assigned in two places. The last assignment executed in the scan wins, so behavior depends on routine order. Consolidate into one location with clear mode priority.
2. The scaling assumes a raw range of 0 to 27648. This must be confirmed against the module and transmitter. A wire break on a 4 to 20 mA input produces a raw value below the live-zero range, which would read as a low level and never trigger the high-level action. Add a range check and a sensor-fault alarm.
3. `Inlet_Valve_Close_Cmd` is set but never cleared in this fragment. Confirm that it resets when the level falls and that a hysteresis band prevents chatter.

**Example: Corrected structure**

```iecst
(* Single owner for the pump command, with explicit mode priority *)
IF Fault_Latched THEN
    Pump01_Run_Cmd := FALSE;
ELSIF Manual_Mode THEN
    Pump01_Run_Cmd := HMI_Pump01_Start AND Perm_Pump01_Run;
ELSE
    Pump01_Run_Cmd := (Seq_Step = 20) AND Perm_Pump01_Run;
END_IF;

(* Sensor validity check before scaling *)
Tank01_Level_Fault := (Io_Tank01_LevelRaw < 5530) OR (Io_Tank01_LevelRaw > 27648 + 1000);
IF NOT Tank01_Level_Fault THEN
    Tank01_Level_Pv := ((INT_TO_REAL(Io_Tank01_LevelRaw) - 5530.0) / (27648.0 - 5530.0)) * 100.0;
END_IF;

(* Hysteresis on high-level action *)
IF Tank01_Level_Fault OR Tank01_Level_Pv > 90.0 THEN
    Inlet_Valve_Close_Cmd := TRUE;
ELSIF Tank01_Level_Pv < 85.0 THEN
    Inlet_Valve_Close_Cmd := FALSE;
END_IF;
```

The raw count constants in this example are illustrative. Actual live-zero thresholds depend on the analog module and its configuration, so confirm them in the module documentation.

---

### Reviewing Non-Text Projects

Most PLC projects cannot be reviewed with a plain text diff alone.

| Situation | Approach |
| --- | --- |
| Native binary project | Use the engineering tool's offline-versus-offline or offline-versus-online compare, export the report, and attach it to the review |
| Text or XML export available | Diff the export, normalizing timestamps and generated identifiers first |
| Graphical logic | Screen-share walkthrough of changed rungs or blocks with the author, supported by the compare report |
| Hardware configuration | Compare device lists, module types, firmware versions, and network parameters |
| Online changes | Upload the running program, compare it with the approved baseline, and review any difference as an unapproved change |

**Example: Review comment normalization script**

The following script converts a plain export into a normalized form so a reviewer sees only meaningful differences.

```python
import re
import sys
import difflib

STAMP = re.compile(r'(modificationDateTime|creationDateTime)="[^"]*"')
IDENT = re.compile(r'(id|uid)="[0-9a-fA-F-]{8,}"')

def normalize(text):
    text = STAMP.sub(r'\1="X"', text)
    text = IDENT.sub(r'\1="X"', text)
    return text.splitlines()

def main(old_path, new_path):
    with open(old_path, encoding="utf-8") as f_old, open(new_path, encoding="utf-8") as f_new:
        old = normalize(f_old.read())
        new = normalize(f_new.read())
    for line in difflib.unified_diff(old, new, "approved", "proposed", lineterm=""):
        print(line)

if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
```

Attribute names differ by tool, so adapt the patterns to the actual export format.

---

### Tool-Assisted Review

Pull request platforms (for example those built on Git hosting services) provide inline comments, approvals, and required-reviewer rules. For PLC projects they work best when the repository holds text exports or attached compare reports.

Recommended repository controls:

- Protected `main` branch that requires at least one approving review.
- Required reviewers for defined paths, for example a safety engineer for the safety program folder.
- Status checks from automated linting and tests before merge.
- A pull request template that forces the author to supply the review package.

**Example: Pull request template**

```plaintext
## Change summary
What changed and why (link to change request):

## Risk level (0-3)
Safety function touched? [ ] Yes [ ] No

## Affected items
I/O: 
Tags/UDTs: 
Alarms: 
HMI screens: 
Drives/parameters: 

## Test evidence
Simulation cases run: 
Hardware test performed: [ ] Yes [ ] No  (details)

## Compare report attached
[ ] Yes  [ ] Not applicable (reason)

## Rollback plan
Backup taken: [ ] Yes
Steps:

## Checklist
[ ] Naming convention followed
[ ] No multiple writers to outputs
[ ] Fail-safe behavior verified
[ ] Version constant updated
```

**Automated checks** reduce reviewer workload so humans can focus on logic and safety. Typical checks include naming validation, detection of unused or duplicate tags, static analysis against PLCopen coding guidelines (where the tool supports them), and simulation regression tests. Automation complements human review and does not replace it, particularly for safety judgment.

**Example: Simple duplicate-writer detector on exported ST source**

```python
import re
import sys
from collections import defaultdict

ASSIGN = re.compile(r'^\s*([A-Za-z_][A-Za-z0-9_\.\[\]]*)\s*:=', re.MULTILINE)

def find_multiple_writers(paths):
    writers = defaultdict(set)
    for path in paths:
        with open(path, encoding="utf-8") as f:
            for match in ASSIGN.finditer(f.read()):
                writers[match.group(1)].add(path)
    return {tag: sorted(files) for tag, files in writers.items() if len(files) > 1}

if __name__ == "__main__":
    for tag, files in find_multiple_writers(sys.argv[1:]).items():
        print(f"{tag} assigned in: {', '.join(files)}")
```

**Output** (illustrative)



```
Pump01_Run_Cmd assigned in: manual_routine.st, sequence.st
```

This is a heuristic that only compares source files. It does not understand execution order, conditional assignment inside a single file, or function block instances. Treat hits as prompts for human investigation.

---

### Formal Inspection Procedure

For safety-critical or validated logic, a structured inspection is common.

| Phase | Activity |
| --- | --- |
| Planning | Moderator confirms entry criteria (code compiles, tests pass, checklist prepared) and selects participants |
| Overview | Author briefs the group on purpose and context |
| Preparation | Each reviewer inspects the material individually against the checklist |
| Inspection meeting | Reader walks through the logic, reviewers raise findings, recorder logs them, and no solutions are debated in the meeting |
| Rework | Author corrects the findings |
| Follow-up | Moderator verifies that all findings are closed, and decides if a re-inspection is needed |

Inspection metrics such as defects found per unit of material reviewed and review effort per defect help refine the process. Published figures on inspection effectiveness vary widely between studies, so use your own historical data to set targets [Inference].

---

### Human Factors and Review Culture

- **Psychological safety:** Reviewers should feel safe raising concerns, and authors should feel safe receiving them.
- **Neutral wording:** Prefer "This output is written in two places" over "You wrote this wrong."
- **Ask questions:** "What happens if the transmitter fails?" opens discussion and reveals assumptions.
- **Avoid rubber-stamping:** Approval without examination gives false assurance. Track review time and comment rates as a health indicator, not a scorecard.
- **Reviewer fatigue:** Reviewers examining long or repetitive changes miss defects. Keep reviews small and use checklists.
- **Confirmation bias:** Authors tend to test that logic works, not that it fails. A reviewer should deliberately look for failure paths.
- **Ego and hierarchy:** Senior engineers' work also needs review. Exempting them removes an important safeguard.
- **Timeliness:** Set an expected turnaround so review does not stall commissioning.

---

### Metrics

| Metric | Formula or description | Use |
| --- | --- | --- |
| Defect density | $D = \dfrac{N_{defects}}{S}$ where $S$ is size (for example rungs, lines, or function blocks reviewed) | Compare quality across modules |
| Review coverage | Share of changes that received review | Verify the process is followed |
| Defect detection effectiveness | $DDE = \dfrac{N_{review}}{N_{review} + N_{later}}$ where $N_{later}$ counts defects found after review (test, commissioning, production) | Judge how well review catches problems |
| Review turnaround time | Time from submission to approval | Find bottlenecks |
| Rework rate | Share of changes needing resubmission | Assess clarity of requirements and quality of submissions |
| Escaped defects | Faults found in production traced to a reviewed change | Improve checklists |

Metrics inform process improvement. Using them to rank individuals tends to damage review quality.

---

### Regulated and Safety-Related Environments

- **Functional safety (IEC 61508, IEC 61511, ISO 13849, IEC 62061):** These standards call for verification activities, and higher integrity levels typically expect greater independence of the reviewer. The degree of independence required depends on the safety integrity level and the standard.
- **GAMP 5 and 21 CFR Part 11 (validated systems):** Reviews form part of the documented verification and change control record. Evidence such as signed review records supports validation.
- **IEC 62443:** Secure development and configuration practices include review of changes for security impact.
- **PLCopen coding guidelines** and **MISRA-style rules** (in languages such as C/C++ within controllers) offer rule sets for automated and manual review.

Whether a given review process satisfies a particular regulation is a compliance determination based on the organization's quality system and the applicable requirements.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Review only after commissioning starts | Late, expensive fixes | Review offline before download |
| Reviewing without a compare report | Missed changes, especially in graphical logic | Require an exported compare or diff |
| Reviewer lacks process knowledge | Superficial approval | Include a process or operations representative |
| Very large changes | Fatigue, missed defects | Split into small changes |
| No checklist | Inconsistent depth | Maintain a living checklist |
| Ignoring online changes | Repository and controller diverge | Upload, compare, and review after every online edit |
| Automation replaces judgment | False confidence | Use tools for routine checks and people for safety and intent |
| Findings not tracked to closure | Defects reappear | Log findings and verify each fix |
| Author approves own work | No independent check | Enforce separation of author and approver |
| Blame culture | Defects hidden | Focus on code and process, not people |

---

### Implementation Checklist

1. Define review levels and tie them to change risk, including a distinct level for safety functions.
2. Assign roles and require independence of the approver from the author.
3. Standardize the review package: change request, compare report, affected items, test evidence, rollback plan.
4. Build and maintain a PLC-specific checklist covering logic, safety, alarms, data, and communications.
5. Configure the repository with protected branches, required reviewers, and a pull request template.
6. Add automated checks for naming, duplicate writers, unused tags, and simulation regression.
7. Set turnaround expectations and a size limit for reviewable changes.
8. Record findings with severity and verify closure.
9. Collect metrics and review the process periodically.
10. Train the team and pilot the process on one project before wider adoption.

**Conclusion**

Code and peer review for PLC programs combines general software inspection practice with concerns specific to industrial control: physical consequences, graphical languages, proprietary project formats, and online changes. Effective review scales its formality to risk, uses a well-prepared package and a PLC-specific checklist, examines safety and fail-safe behavior deliberately, and relies on compare reports where text diffs are not available. Automation removes routine checks, while human judgment remains essential for intent, process behavior, and safety. A review culture that is constructive and tracked to closure turns review from a formality into a dependable barrier against defects reaching the machine.

**Related Topics**

- Version control and change management for PLC programs
- Static analysis and PLCopen coding guidelines
- Simulation, unit testing, and virtual commissioning
- Functional safety lifecycle and verification (IEC 61508, IEC 61511, ISO 13849)
- Alarm management and ISA-18.2
- Management of Change (MOC) procedures
- Factory and site acceptance testing (FAT and SAT)
- Defect tracking and root cause analysis
- GAMP 5 and 21 CFR Part 11 for validated automation systems
- Secure development practices under IEC 62443
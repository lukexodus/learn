## Code Review Practices


### Overview

**Code review** is the systematic examination of source code and related project artifacts by one or more people other than the author, performed before a change is accepted into a controlled baseline. In PLC engineering, a review covers more than logic: it also covers tags, data types, I/O mapping, HMI/SCADA bindings, alarm definitions, safety configuration, comments, and test evidence.

PLC code review has characteristics that distinguish it from ordinary software review:

- The code controls **physical equipment**, so an escaped defect can cause injury, equipment damage, product loss, or environmental release.
- Many engineering tools store projects in **proprietary or binary formats**, so readable diffs may not exist and reviewers often work online or in the vendor's editor.
- **Graphical languages** (Ladder Diagram, Function Block Diagram, Sequential Function Chart) are order-sensitive and spatial, so they are harder to review by text comparison.
- Many defects only appear at runtime: scan order, timer behavior, edge detection, power-up state, communication loss, and sensor failure.
- Changes are frequently made **on site under time pressure**, which pushes review to be skipped exactly when risk is highest.
- Regulated industries require **documented, attributable approval** of changes.

**Key Points**

- A review is a quality gate and a knowledge-sharing activity. Both purposes matter.
- Review the change against its requirement (change request, functional specification), not only against the author's intent.
- Reviews find some defect classes well (logic errors, missing interlocks, standards violations) and others poorly (timing and integration faults). Combine review with simulation, testing, and static analysis.
- Automate everything that a machine can check, so human attention goes to intent, safety, and design.
- Review does not replace validation, functional safety assessment, or testing. It complements them.
- Tooling, diff and compare capabilities, and file formats vary by vendor and software version. Verify what your environment supports.

### Objectives of Code Review

| Objective | Description |
| --- | --- |
| Defect detection | Find logic errors, omissions, and unsafe behavior before they reach the machine |
| Requirement conformance | Confirm the change implements exactly what was approved |
| Standards compliance | Verify naming, structure, commenting, and library usage rules |
| Safety assurance | Confirm interlocks, safe states, and fault responses are preserved or improved |
| Maintainability | Ensure the next engineer can understand and change the code |
| Knowledge transfer | Spread understanding of the system across the team |
| Consistency | Keep style and architecture uniform across projects |
| Traceability | Create a record linking requirement, change, reviewer, and approval |
| Mentoring | Develop less experienced engineers through feedback |

### Types of Review

| Type | Formality | Description | Typical use in PLC work |
| --- | --- | --- | --- |
| Over-the-shoulder | Low | Author walks a colleague through the change | Small, low-risk changes; commissioning support |
| Peer review (tool-assisted) | Medium | Reviewer inspects a change set asynchronously and comments | Routine changes through pull or merge requests |
| Pair programming | Medium | Two engineers write the code together | Complex or safety-adjacent logic |
| Walkthrough | Medium | Author presents to a group, which asks questions | Design reviews, new function blocks |
| Formal inspection | High | Defined roles, checklists, preparation, and recorded defects | Safety-related logic, validated systems, critical sequences |
| Online review | Variable | Reviewer inspects the project in the vendor tool or against the running controller | Binary projects with no readable diff |
| Audit | High | Independent retrospective examination against standards | Periodic compliance or quality assessments |

Match review rigor to risk. A cosmetic label change does not warrant the effort of a formal inspection, and a change to an emergency-stop circuit does.

```mermaid
flowchart TD
    A["Change proposed"] --> B{"Safety-related or high consequence?"}
    B -- Yes --> C["Formal inspection + independent reviewer + full test evidence"]
    B -- No --> D{"Affects interfaces, shared libraries, or multiple controllers?"}
    D -- Yes --> E["Tool-assisted peer review + simulation tests"]
    D -- No --> F{"Logic change?"}
    F -- Yes --> G["Tool-assisted peer review"]
    F -- No --> H["Lightweight review (documentation, labels, comments)"]
```

### Roles in a Review

| Role | Responsibility |
| --- | --- |
| Author | Prepares a reviewable change, explains it, responds to feedback, makes corrections |
| Reviewer | Examines the change critically and independently, records findings |
| Approver / owner | Decides whether the change may merge or deploy, often a lead or system owner |
| Safety engineer | Reviews any change touching safety functions or risk controls |
| Process or operations representative | Confirms that behavior matches how the process is actually run |
| Moderator (formal inspection) | Runs the meeting, keeps focus, ensures process is followed |
| Recorder (formal inspection) | Documents defects and decisions |

A reviewer should be someone who understands the process and the platform, and who did not write the code. For safety-related changes, require independence between author and reviewer as defined by the project's safety plan.

### The Review Lifecycle

```mermaid
flowchart LR
    A["Author finishes change"] --> B["Self-review + automated checks"]
    B --> C["Submit for review with description and evidence"]
    C --> D["Reviewer examines change"]
    D --> E{"Findings?"}
    E -- Yes --> F["Author corrects and responds"]
    F --> D
    E -- No --> G["Approval recorded"]
    G --> H["Merge to protected branch"]
    H --> I["Test, release, deploy, verify"]
    I --> J["Record outcome and lessons learned"]
```

| Stage | Activities |
| --- | --- |
| Preparation | Author self-reviews the change, runs lint and tests, writes the description, attaches evidence |
| Assignment | The right reviewers are selected based on affected areas and risk |
| Examination | Reviewer reads the change in context, runs or simulates it if needed |
| Feedback | Findings recorded with location, severity, and reasoning |
| Resolution | Author fixes, explains, or disputes each finding |
| Re-review | Reviewer verifies fixes, not only that comments were closed |
| Approval | Formal sign-off recorded in the review tool or change record |
| Closure | Merge, release, and retain the review record |

### Preparing a Change for Review (Author Responsibilities)

A reviewer can only be as effective as the material provided.

| Practice | Rationale |
| --- | --- |
| Keep changes small and focused | Defect detection falls sharply as review size grows (see below) |
| One logical change per review | Mixed changes hide defects |
| Separate renames and reformatting from logic changes | Keeps the meaningful diff visible |
| Write a clear description | States what, why, and what is affected |
| Link the change request or ticket | Enables requirement conformance checks |
| Attach test evidence | Simulation results, test plan reference, FAT/SAT records |
| State deployment impact | Download required? Controller restart? Process shutdown? |
| Provide a rollback plan | How to revert if the change misbehaves |
| Self-review first | Authors find many defects when they re-read their own change as a reviewer |
| Provide a compare report for binary projects | Substitutes for a diff when none is readable |

**Example**

A review request description:

```markdown
## Change summary
Add travel-time supervision to the two-position valve block (CR-0412).

## Why
Valve01 to Valve14 could stay energized indefinitely if a limit switch
failed, with no fault indication.

## What changed
- FB_Valve2Pos v1.0 -> v1.1: new TON for travel supervision, new latched fault
- New constant c_TravelTime (default T#5S)
- No interface change for existing callers (new output o_Sts_Faulted is optional)

## Not changed
- Interlock logic, HMI faceplates, alarm limits

## Testing
- Simulation test plan TP-0412: 9 of 9 cases passed (attached)
- Forced limit-switch failure, reset behavior, and power-up state covered

## Deployment impact
- Download required for all controllers in Fill and Mix areas
- No process shutdown required if valves are closed during download

## Rollback
- Re-deploy v1.0.0 tagged release and verify against controller
```

### Optimal Review Size and Pace

Empirical software engineering studies of review effectiveness have consistently reported that detection effectiveness declines when reviewers examine large amounts of code quickly. Commonly cited guidance suggests keeping a single review to a few hundred lines of changed code and limiting a review session to roughly an hour. [Inference] These figures come from general software studies, and the equivalent for PLC work (rungs, networks, function block instances) is not firmly established, so treat them as starting points to calibrate locally.

| Guideline | Rationale |
| --- | --- |
| Review small change sets | Reviewers keep focus and notice details |
| Limit a session to about 60 minutes | Attention degrades with fatigue |
| Do not rush | Faster review correlates with fewer defects found |
| Break large changes into stages | Review architecture first, then details |

### What to Review: A Systematic Approach

A reviewer should work from the outside in: requirement, then design, then structure, then logic, then details.

```mermaid
flowchart TD
    A["1. Requirement and scope"] --> B["2. Design and architecture"]
    B --> C["3. Interfaces and data"]
    C --> D["4. Logic correctness"]
    D --> E["5. Safety and fault handling"]
    E --> F["6. Standards and readability"]
    F --> G["7. Testing and evidence"]
    G --> H["8. Deployment and rollback"]
```

#### 1. Requirement and Scope

- Does the change implement the approved requirement completely?
- Is there anything in the change that was not requested?
- Are unrelated modifications mixed in?
- Does the change match the functional specification, P&ID, and operating philosophy?

#### 2. Design and Architecture

- Is the change in the right place (right program, task, library)?
- Does it follow established patterns and reuse existing library blocks?
- Does it avoid duplicating logic that already exists?
- Does it keep responsibilities separated (I/O mapping, equipment control, sequencing, alarms)?

#### 3. Interfaces and Data

- Are interface changes to blocks, tags, and user-defined types backward compatible, or are all callers updated?
- Are HMI/SCADA, historian, alarm, and other-controller consumers of changed tags accounted for?
- Are data types, ranges, scaling, and units correct and consistent?
- Is memory (retentive versus non-retentive) used intentionally?
- Are communication data layouts consistent on both ends?

#### 4. Logic Correctness

- Does the logic do what the requirement says for every operating mode (manual, automatic, maintenance, startup, shutdown)?
- Are all branches and states reachable and handled, including unexpected values?
- Is each output written from exactly one place? (Multiple writers to one output or coil cause unpredictable behavior, because the last executed write wins.)
- Are edge-triggered operations correct, and is each one-shot instance used only once per scan context?
- Are timers and counters reset correctly, and is their behavior correct across a mode change or a fault?
- Is scan order considered, so that a value is not consumed before it is updated in the same scan?
- Are arithmetic operations protected against divide-by-zero, overflow, and out-of-range array indexes?
- Are comparisons on `REAL` values handled safely (avoiding exact equality tests)?

#### 5. Safety and Fault Handling

- What is the output state on power loss, on communication loss, on sensor failure, and on controller fault or stop?
- Do commands fail to a safe state?
- Are interlocks and permissives preserved, and does the change avoid bypassing any?
- Is there a path from a feedback timeout or discrepancy to a fault and an alarm?
- Does a fault latch until deliberately reset, where that is the requirement?
- Does reset behavior avoid an unexpected restart of equipment?
- Is the **power-up and first-scan behavior** defined? (Retentive values, one-shots, and sequence steps can behave unexpectedly after a restart.)
- If the change affects a safety function, has the safety engineer reviewed it and has the required validation been performed under the applicable standard (for example IEC 61508, IEC 62061, ISO 13849)?

#### 6. Standards and Readability

- Do names follow the project naming convention?
- Are magic numbers replaced by named constants with units and rationale?
- Does every new block or routine have a header and every non-trivial network a statement of intent?
- Are comments accurate and consistent with the logic?
- Is commented-out code removed?
- Is the code structured the way the project standard prescribes?

#### 7. Testing and Evidence

- Does the test evidence cover the changed behavior, including failure cases?
- Were negative tests performed (sensor failure, limit-switch failure, communication loss)?
- Is the tested version identical to the version being approved?
- Are test results traceable to a test plan and to the change request?

#### 8. Deployment and Rollback

- Does the change require a controller download, mode change, restart, or process stop?
- Is there a safe window and a sequence for deployment?
- Is the rollback plan practical and tested?
- Has the current controller state been compared against the repository baseline, so no unrecorded online changes are overwritten?

### Language-Specific Review Guidance

#### Ladder Diagram (LD)

| Check | Reason |
| --- | --- |
| Each output coil is written once | Duplicate coils cause last-writer-wins behavior |
| Seal-in (latch) rungs have an explicit, reachable unlatch path | Prevents stuck states |
| Normally open versus normally closed contacts match the intended logic | A common error source |
| Set and reset coils are used deliberately and not scattered | Latched state is hard to trace |
| One-shot instructions are used with unique storage bits | Shared bits cause missed edges |
| Rungs follow a readable left-to-right flow with one idea each | Complex rungs hide errors |
| Rung comments state intent | Graphical logic does not explain itself |
| Order of rungs is considered | Later rungs see the results of earlier rungs in the same scan |

#### Structured Text (ST)

| Check | Reason |
| --- | --- |
| `CASE` statements have an `ELSE` branch for unexpected values | Prevents undefined behavior |
| Loops have bounded execution and cannot exceed the scan time budget | Prevents watchdog faults |
| Variables are assigned in all branches of conditional logic | Avoids retaining stale values unintentionally |
| Function block instances are called exactly once per scan | Multiple calls can corrupt internal state |
| Nested conditions are shallow, or broken into named intermediate variables | Readability |
| Integer and real conversions are explicit | Avoids silent truncation |
| Array indexes are range-checked | Out-of-range access can fault the controller |

#### Function Block Diagram (FBD)

| Check | Reason |
| --- | --- |
| Execution order is intentional and documented where it matters | Order affects results and feedback loops |
| Feedback loops carry a defined initial value | Undefined initial state |
| Block parameters (for example PID tuning) are documented with units | Tuning is hard to verify visually |
| Wires are not excessively long or crossing | Readability |
| Unconnected inputs are intentional and not accidental | Default values may be unsafe |

#### Sequential Function Chart (SFC)

| Check | Reason |
| --- | --- |
| Every step can be exited, and no step can deadlock | Process can stall |
| Transitions are mutually exclusive when intended, or parallel branches rejoin correctly | Sequence integrity |
| Each step has a timeout or a fault path where a stall is possible | Detects stuck equipment |
| Abort, hold, and reset paths exist | Safe handling of abnormal conditions |
| Actions have defined entry, active, and exit behavior | Avoids outputs staying on after a step |

### Review Checklist for PLC Changes

**Example**

A checklist an organization might adopt and tailor:

| # | Item | Pass | Notes |
| --- | --- | --- | --- |
| 1 | Change matches the approved change request and specification | ☐ |  |
| 2 | No unrelated changes are included | ☐ |  |
| 3 | Naming follows the project convention | ☐ |  |
| 4 | Every new block or routine has a header with purpose and interface | ☐ |  |
| 5 | Constants replace magic numbers, with units | ☐ |  |
| 6 | Each output is written from one location only | ☐ |  |
| 7 | Safe state on power loss, communication loss, sensor fault, and controller stop is defined | ☐ |  |
| 8 | Interlocks and permissives are preserved | ☐ |  |
| 9 | Fault conditions alarm, latch as required, and reset deliberately | ☐ |  |
| 10 | First-scan and power-up behavior is defined | ☐ |  |
| 11 | Timers, counters, and one-shots are reset and isolated correctly | ☐ |  |
| 12 | `REAL` comparisons, divisions, and array indexes are protected | ☐ |  |
| 13 | HMI, historian, alarm, and other-controller impacts are assessed | ☐ |  |
| 14 | Test evidence covers normal and failure cases | ☐ |  |
| 15 | Deployment impact and rollback plan are stated | ☐ |  |
| 16 | Controller state was compared against the repository before download | ☐ |  |
| 17 | Safety-related changes reviewed by the safety engineer | ☐ |  |
| 18 | Commit message references the change request | ☐ |  |

### Worked Example: Reviewing a Defective Change

**Example**

An author submits the following Structured Text for a conveyor start function:

```iecst
IF Start_PB THEN
    Conv01_Run := TRUE;
END_IF;

IF Stop_PB THEN
    Conv01_Run := FALSE;
END_IF;

IF Conv01_Jam THEN
    Conv01_Run := FALSE;
END_IF;

Conv01_Motor := Conv01_Run;
Conv01_Motor := Conv01_Run AND Guard_Closed;

Delay(IN := Conv01_Run, PT := T#500MS);
IF Delay.Q AND Speed_PV / Speed_SP > 0.9 THEN
    Conv01_AtSpeed := TRUE;
END_IF;
```

A structured review produces these findings:

| # | Finding | Severity | Reasoning | Suggested correction |
| --- | --- | --- | --- | --- |
| 1 | `Conv01_Motor` is assigned twice | High | The second assignment overrides the first, so the first is dead logic and the intent is unclear | Keep one assignment, for example `Conv01_Motor := Conv01_Run AND Guard_Closed;` |
| 2 | `Start_PB` sets `Conv01_Run` with no check of `Guard_Closed`, `Stop_PB`, or jam state at the moment of start | High | The run bit may latch TRUE while permissives are false, and the conveyor may start suddenly when a permissive returns | Add permissives to the start condition, and drop the run bit if a permissive is lost |
| 3 | No behavior defined after power loss or controller restart | Medium | If `Conv01_Run` is retentive, the conveyor may restart unexpectedly | Make the bit non-retentive or require a fresh start command after restart |
| 4 | Division by `Speed_SP` | High | A zero setpoint causes a division fault or invalid result | Compare `Speed_PV > 0.9 * Speed_SP` instead, which avoids division |
| 5 | `Conv01_AtSpeed` is set but never cleared | Medium | Stale TRUE value after the conveyor stops | Assign the result every scan, or clear it when the conveyor stops |
| 6 | Magic number `0.9` and `T#500MS` | Low | No unit or rationale | Use named constants with comments |
| 7 | No jam latch or reset | Medium | A momentary jam signal stops the conveyor but allows an automatic restart | Latch the jam and require an operator reset, if the specification calls for it |
| 8 | `Stop_PB` polarity not stated | Medium | If the stop button is wired normally closed, the logic is inverted with respect to a broken wire | Define the logical meaning in the I/O mapping, and name the signal for its logical state |

A corrected version:

```iecst
VAR CONSTANT
    c_AtSpeedFraction : REAL := 0.9;    // Fraction of setpoint considered "at speed"
    c_AtSpeedDelay    : TIME := T#500MS; // Settling time per commissioning record
END_VAR

Conv01_Permissive := Guard_Closed AND NOT Conv01_Jam_Latched AND Stop_PB_Healthy;

IF Start_PB_Pressed AND Conv01_Permissive THEN
    Conv01_Run := TRUE;
END_IF;

IF NOT Conv01_Permissive THEN
    Conv01_Run := FALSE;
END_IF;

Conv01_Motor_Cmd := Conv01_Run AND Conv01_Permissive;

IF Conv01_Jam_Detected THEN
    Conv01_Jam_Latched := TRUE;
END_IF;

IF Reset_PB_Pressed AND NOT Conv01_Run THEN
    Conv01_Jam_Latched := FALSE;
END_IF;

AtSpeed_Tmr(IN := Conv01_Run, PT := c_AtSpeedDelay);
Conv01_AtSpeed := AtSpeed_Tmr.Q AND (Speed_PV > c_AtSpeedFraction * Speed_SP);
```

The corrected version still needs requirement confirmation, power-up behavior definition, and testing. A review that produces a corrected example is a starting point for discussion with the author, not a replacement for the author's responsibility to understand the fix.

### Reviewing Without a Readable Diff

Many PLC projects are binary. Options for reviewers:

| Technique | Description |
| --- | --- |
| Vendor compare tool | Compares two project versions and produces a difference report (capabilities vary by vendor and version) |
| Text export diff | Review the diff of a script-generated text or XML export |
| Online walkthrough | Open the project with the author and inspect each changed routine |
| Compare against the controller | Use the vendor's compare function to confirm the controller matches the approved version |
| Cross-reference review | Inspect cross-references for each changed tag to see all users |
| Change summary document | Author supplies a list of changed routines, rungs, and tags, which the reviewer verifies against the compare report |

The reviewer should verify the author's summary against the compare report. A summary alone may omit changes.

### Automating Checks Before Human Review

Automated checks remove mechanical issues so reviewers can concentrate on design and safety.

| Automated check | Detects |
| --- | --- |
| Compile or project verify | Syntax errors, unresolved references, type errors |
| Naming-convention lint | Violations of the tag naming standard |
| Header and comment lint | Missing block headers or required comments |
| Magic number scan | Literals that should be constants |
| Unused tag and dead code detection | Clutter and abandoned logic |
| Duplicate output-writer detection | Multiple assignments to one output |
| Cyclomatic complexity or nesting depth measurement | Overly complex logic |
| Simulation-based unit tests | Behavioral regressions |
| Secret scanning | Credentials committed accidentally |
| Commit message check | Missing change request reference |

**Example**

A simple script that flags tags assigned more than once in exported Structured Text (a heuristic starting point):

```python
import re
import sys
from collections import defaultdict
from pathlib import Path

ASSIGN = re.compile(r"^\s*([A-Za-z_][A-Za-z0-9_\.\[\]]*)\s*:=", re.MULTILINE)


def strip_comments(text):
    text = re.sub(r"\(\*.*?\*\)", "", text, flags=re.DOTALL)
    text = re.sub(r"//.*", "", text)
    return text


def check(path):
    text = strip_comments(path.read_text(encoding="utf-8", errors="replace"))
    counts = defaultdict(int)
    for match in ASSIGN.finditer(text):
        counts[match.group(1)] += 1
    return {name: n for name, n in counts.items() if n > 1}


def main(folder):
    total = 0
    for p in sorted(Path(folder).rglob("*.st")):
        for name, n in check(p).items():
            print(f"{p}: '{name}' assigned {n} times (review for multiple writers)")
            total += 1
    print(f"{total} item(s) flagged")
    sys.exit(1 if total else 0)


if __name__ == "__main__":
    main(sys.argv[1])
```

**Output**



```
plc/export/Conveyor.st: 'Conv01_Motor' assigned 2 times (review for multiple writers)
plc/export/Conveyor.st: 'Conv01_Run' assigned 3 times (review for multiple writers)
2 item(s) flagged
```

Multiple assignments in different branches of one `IF` structure are legitimate, so this script produces false positives. It is a prompt for human attention, not a verdict. Real exports differ by vendor, so adapt the parsing to your format.

### Giving and Receiving Feedback

Code review is a social activity, and its effectiveness depends on a constructive culture.

#### For Reviewers

| Practice | Example |
| --- | --- |
| Review the code, not the person | "This output is written in two places" rather than "You wrote this carelessly" |
| Explain the reasoning | State the risk, not just the preference |
| Be specific and point to the location | Name the routine, network, or line |
| Offer a suggestion where possible | Provide a direction, not only a complaint |
| Separate severity levels | Distinguish must-fix from suggestions |
| Ask questions where intent is unclear | "What should happen if the sensor fails here?" |
| Acknowledge good work | Positive feedback reinforces good practice |
| Keep it timely | Delayed reviews block progress and encourage skipping review |

#### For Authors

| Practice | Example |
| --- | --- |
| Treat findings as information about the code | Not as criticism of you |
| Respond to every comment | Fix, explain, or disagree with reasoning |
| Ask for clarification when unsure | A misunderstood comment wastes both parties' time |
| Do not close comments silently | State what changed |
| Escalate disagreements calmly | Use the system owner or a lead to decide |

#### Severity Classification

| Severity | Meaning | Action |
| --- | --- | --- |
| Critical | Safety, equipment, or compliance hazard | Must be fixed before approval |
| Major | Functional defect or significant risk | Must be fixed before approval |
| Minor | Small defect or standards deviation | Fix, or record justified deferral |
| Suggestion | Improvement or alternative | Author's discretion |
| Question | Reviewer needs understanding | Author answers |
| Praise | Good practice worth noting | None |

Prefixing comments with a severity label makes priorities unambiguous, for example `[Major]`, `[Minor]`, `[Question]`.

### Formal Inspection Process

Formal inspection is appropriate for safety-related or validated logic.

```mermaid
flowchart LR
    A["Planning: scope, participants, materials"] --> B["Overview meeting (optional)"]
    B --> C["Individual preparation using checklists"]
    C --> D["Inspection meeting: record defects, no redesign"]
    D --> E["Rework: author corrects defects"]
    E --> F["Follow-up: moderator verifies corrections"]
    F --> G["Exit criteria met: approval and records archived"]
```

| Element | Description |
| --- | --- |
| Entry criteria | Compiles cleanly, automated checks pass, material complete |
| Preparation | Reviewers study the material alone, using checklists, before the meeting |
| Meeting | Find defects only; discussion of solutions happens afterward |
| Defect log | Each defect recorded with location, severity, and category |
| Exit criteria | All critical and major defects resolved and verified; approvals recorded |
| Metrics | Defects found, preparation time, review time, size reviewed |

### Defect Categories and Metrics

Tracking categories reveals systemic weaknesses and guides checklist improvement.

| Category | Examples |
| --- | --- |
| Requirement | Missing or misunderstood behavior |
| Logic | Wrong condition, inverted contact, missing branch |
| Interlock and safety | Missing permissive, unsafe fault response |
| Interface and data | Wrong type, scaling, units, or layout |
| Timing and sequencing | Scan-order dependence, timer misuse |
| Initialization | First-scan, power-up, or retentive state faults |
| Standards | Naming, comments, structure |
| Documentation | Missing or stale description |
| Test | Inadequate or missing test coverage |

Useful metrics:

| Metric | Formula or meaning | Use |
| --- | --- | --- |
| Inspection rate | $\text{rate} = \frac{\text{size reviewed}}{\text{review time}}$ | Detect rushed reviews |
| Defect density | $\text{density} = \frac{\text{defects found}}{\text{size reviewed}}$ | Compare areas and over time |
| Defect detection by stage | Share of defects found in review versus test versus field | Judge review effectiveness |
| Review turnaround | Time from submission to first feedback | Prevent bottlenecks |
| Escaped defects | Defects found after release that review could have caught | Improve checklists |

Use metrics to improve the process, not to rank individuals. Using them to judge people encourages hiding defects and gaming numbers.

### Tools and Workflow Integration

| Tool category | Role in review |
| --- | --- |
| Version control platform with pull or merge requests | Hosts the review, comments, approvals, and required checks |
| Branch protection | Enforces required reviews and passing checks before merge |
| Vendor compare and diff tools | Produce difference reports for binary projects |
| Static analysis and lint tools | Run automated checks (capabilities vary by tool and vendor) |
| Simulation or emulation environments | Execute logic for testing and reviewing behavior |
| Issue or change request trackers | Link reviews to requirements and approvals |
| Documentation generators | Provide readable views of block headers and interfaces |

Practical workflow:

1. Author works on a branch named after the change request.
2. Author runs automated checks and self-reviews.
3. Author opens a review request with description, evidence, and compare report.
4. CI runs compile, lint, and simulation tests automatically.
5. Reviewers examine and comment.
6. Author corrects, and reviewers re-verify.
7. Approvals are recorded, and the protected branch accepts the merge.
8. The released version is deployed and verified against the controller.

Code review is one of several controls. In regulated environments, it forms part of the evidence that changes were reviewed and approved by qualified people, but compliance additionally depends on documented procedures, training, and validation.

### Reviewing Under Time Pressure: Emergency Changes

Emergency fixes are where reviews are most often skipped and most often needed.

| Principle | Practice |
| --- | --- |
| Fast-track, never no-track | Use a shortened but real review, for example a second engineer confirming by phone and compare report |
| Define the emergency process in advance | Who may approve, what minimum evidence is needed |
| Capture the change | Commit the as-running project immediately after the fix |
| Review retrospectively and fully afterward | Complete a normal review as soon as the situation is stable |
| Record the decision | Document who approved, when, and why |
| Merge the fix to every affected line | Avoid losing the fix in later releases |

### Common Anti-Patterns

| Anti-pattern | Problem | Better practice |
| --- | --- | --- |
| Rubber-stamp approvals | Review adds no value | Require evidence of examination and specific checks |
| Reviewing huge change sets | Defects slip through | Keep reviews small and staged |
| Only the author's friends review | Blind spots and bias | Rotate reviewers; require independence for critical code |
| Style debates dominating reviews | Time wasted on preferences | Automate style checks; review design and safety |
| Skipping review for "quick fixes" | Errors reach the plant | Use a fast-track process |
| Reviewing without the requirement | Cannot judge correctness | Link the change request and specification |
| No test evidence | Review relies on opinion | Require simulation or test results |
| Reviewing only the changed lines | Misses interaction with surrounding logic | Read the change in context |
| Approval of a different version than the one deployed | Approved code is not what runs | Verify deployed version against the approved one |
| Personal criticism | Defensiveness and avoidance | Focus on code and risk |
| Reviews that never close | Delays and abandoned work | Set expectations for turnaround |
| Metrics used to rank people | Gaming and concealment | Use metrics to improve the process |
| Treating review as a substitute for testing | Runtime defects remain | Combine review, static analysis, and testing |
| Ignoring HMI and alarm impact | Downstream breakage | Include consumers of changed tags in scope |

### Introducing and Sustaining a Review Culture

```mermaid
flowchart TD
    A["1. Write a short review standard and checklist"] --> B["2. Choose tooling and set up protected branches"]
    B --> C["3. Automate lint, compile, and simulation checks"]
    C --> D["4. Pilot on one project with a small team"]
    D --> E["5. Train reviewers and authors on feedback practices"]
    E --> F["6. Track defects and turnaround; refine checklist"]
    F --> G["7. Extend to all projects; audit periodically"]
```

| Practice | Rationale |
| --- | --- |
| Start with a short, practical checklist | A long checklist is ignored |
| Update the checklist from escaped defects | Learns from real failures |
| Make review time part of project estimates | Reviews fail when treated as extra work |
| Rotate reviewers | Spreads knowledge and avoids blind spots |
| Hold periodic retrospectives | Improve the process |
| Share notable defects as learning examples | Builds shared understanding |
| Audit a sample of past reviews | Confirms the process is real, not nominal |

### Review Checklist for the Review Process Itself

- [ ] Is there a written review standard and checklist tailored to the platform and risk level?
- [ ] Is review rigor matched to risk, with formal inspection for safety-related logic?
- [ ] Is every change linked to an approved change request or specification?
- [ ] Are changes small, focused, and separated from reformatting?
- [ ] Do automated checks run before human review?
- [ ] Is there a method to review binary projects (compare report, online walkthrough, text export)?
- [ ] Is independence required between author and reviewer for critical code?
- [ ] Are findings recorded with severity, and verified as fixed?
- [ ] Is test evidence attached and tied to the exact version being approved?
- [ ] Is the approved version the one deployed, and is it verified against the controller?
- [ ] Is there a defined fast-track process for emergencies, with retrospective review?
- [ ] Are review records retained for audit?
- [ ] Is the process reviewed and improved from escaped defects?

**Conclusion**

Effective code review for PLC projects is a risk-scaled, evidence-based practice that combines human judgment with automation. Reviewers work from requirement to design to logic to safety to evidence, using language-specific and system-specific checklists, and they pay particular attention to the defect classes that matter most on physical equipment: multiple output writers, unsafe fault and power-up states, missing interlocks, scan-order dependence, and unintended interface impacts. Authors help by submitting small, well-described changes with test evidence and compare reports. Automation handles style, naming, and mechanical checks, which frees reviewers to examine intent and safety. A constructive culture, a defined emergency path, recorded approvals, and verification that the approved version is the deployed version complete the process. Review is one layer among several, alongside simulation, testing, safety validation, and change management. Because tooling, compare features, and file formats differ among vendors and versions, confirm your environment's capabilities and tailor the process before relying on it for live systems.

**Related Topics**

- Version Control for Control Projects
- Branching and Merging Strategies
- Tag Naming Conventions
- Commenting and Self Documenting Code
- Static Analysis and Linting for PLC Code
- Simulation and Virtual Commissioning for Test Automation
- Unit Testing for Function Blocks
- Functional Safety Software Verification (IEC 61508, ISO 13849)
- Change Management and Management of Change (MOC) Procedures
- Factory and Site Acceptance Testing
- Defect Tracking and Root Cause Analysis
- Continuous Integration for PLC Projects
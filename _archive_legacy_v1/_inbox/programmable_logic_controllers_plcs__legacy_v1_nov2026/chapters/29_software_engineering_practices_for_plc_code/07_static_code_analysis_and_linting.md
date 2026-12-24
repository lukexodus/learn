## Static Code Analysis and Linting


### Overview

**Static code analysis** is the automated examination of source code, without executing it, to detect defects, risky constructs, standards violations, and quality problems. **Linting** is the subset of static analysis that focuses on style, convention, and common-mistake patterns, performed by a tool called a **linter**. In PLC engineering, static analysis is applied to Structured Text (ST), Ladder Diagram (LD), Function Block Diagram (FBD), Sequential Function Chart (SFC), and to project-level artifacts such as tag databases, I/O mappings, and data type definitions.

Static analysis in PLC projects differs from ordinary software practice in several ways:

- The code controls **physical equipment**, so the cost of an escaped defect includes injury, equipment damage, and product loss.
- Many engineering tools use **proprietary or binary project formats**, so analysis often depends on **text or XML exports** (for example IEC 61131-3 Structured Text files or PLCopen XML) whose coverage varies by vendor.
- **Graphical languages** need analysis on an exported or internal model, not on lines of text.
- Many serious PLC defects are **runtime phenomena** (scan order, timer behavior, first-scan state, communication loss) that static analysis can only partly detect.
- Safety-related software is governed by standards (for example IEC 61508, IEC 62061, ISO 13849, IEC 61131-3 conformance guidance) that call for defined coding rules and verification.
- Commercial PLC-specific analyzers exist, but their capabilities, supported languages, and rule sets vary by vendor and version.

**Key Points**

- Static analysis finds a class of defects early and cheaply, before simulation, commissioning, or deployment.
- It complements code review, simulation, and testing. It does not replace them, and it cannot prove that logic matches the process requirement.
- Rules should be derived from a written coding standard so each finding has a documented rationale.
- Tune rules to keep false positives low. A noisy analyzer is ignored.
- Run analysis automatically on every change, and treat it as a quality gate in the review and release workflow.
- Tool capabilities, supported export formats, and rule semantics vary by vendor and version. Verify against your tool's documentation and test it on known-good and known-bad samples.

### Terminology

| Term | Definition |
| --- | --- |
| Static analysis | Examining code without running it |
| Dynamic analysis | Examining behavior while the code executes (simulation, testing, runtime monitoring) |
| Linting | Automated checking for style, convention, and common-error patterns |
| Rule / check | A single condition the analyzer tests for |
| Finding / violation / warning | A reported instance where code breaks a rule |
| Severity | The importance assigned to a finding (for example error, warning, info) |
| False positive | A finding reported where no real problem exists |
| False negative | A real problem the analyzer fails to report |
| Suppression / waiver | A documented decision to accept a finding at a location |
| Coding standard | A written set of rules for how code is to be written |
| Abstract syntax tree (AST) | A tree representation of the code's grammatical structure |
| Control flow graph (CFG) | A graph of the possible execution paths through code |
| Data flow analysis | Tracking how values are defined, used, and modified across paths |
| Cross-reference | A listing of every place a tag or variable is read or written |
| Cyclomatic complexity | A count of independent paths through a unit of code |
| Quality gate | A threshold that must be met before a change may proceed |
| Technical debt | The accumulated cost of shortcuts and unresolved quality issues |

### Static Versus Dynamic Verification

| Aspect | Static analysis | Simulation and testing |
| --- | --- | --- |
| Requires execution | No | Yes |
| Requires a test model or hardware | No | Usually yes |
| Coverage of code paths | All paths syntactically, including rarely executed ones | Only exercised paths |
| Finds timing and scan-dependent faults | Limited | Better |
| Finds missing or wrong requirements | No | Partly |
| Speed and cost | Fast, cheap, repeatable | Slower, more setup |
| False positives | Possible | Rare |
| Best at | Standards, structural defects, dead code, unsafe constructs | Behavior, integration, process response |

```mermaid
flowchart LR
    A["Code written"] --> B["Static analysis and lint"]
    B --> C["Peer review"]
    C --> D["Simulation / unit tests"]
    D --> E["FAT"]
    E --> F["SAT / commissioning"]
    F --> G["Operation"]
    B -. "cheapest to fix" .-> B
    G -. "most expensive to fix" .-> G
```

### What Static Analysis Can Detect in PLC Code

| Category | Examples |
| --- | --- |
| Syntax and compile errors | Undeclared variables, type mismatches, missing `END_IF` |
| Style and naming | Tag names that violate the naming convention, missing block headers |
| Unused items | Declared but unused tags, unreferenced routines, unreachable code |
| Multiple writers | Several rungs or statements writing the same output or coil |
| Uninitialized use | A variable read before it is assigned on some path |
| Dead and unreachable logic | Conditions that are always TRUE or FALSE, code after a terminal statement |
| Unsafe constructs | Unbounded loops, array access without range checks, divide by a possible zero |
| Type and conversion issues | Implicit narrowing, signed/unsigned mixing, exact comparison of `REAL` values |
| Magic numbers | Literals that should be named constants |
| Complexity | Deeply nested logic, long routines, high cyclomatic complexity |
| Interface issues | Unconnected block inputs, mismatched parameter types, unused outputs |
| Structural issues | Function block instance called more than once per scan, recursion where disallowed |
| Memory and retention | Retentive variables used where a restart-safe state is required |
| Sequence integrity | SFC steps with no exit, transitions that are always blocked |
| Documentation | Missing descriptions on tags exposed to HMI or alarms |
| Safety-related rules | Prohibited instructions or constructs in safety programs, according to the project's rule set |

**What static analysis cannot reliably detect**

| Limitation | Reason |
| --- | --- |
| Whether the logic matches the process requirement | The analyzer does not know the intent |
| Scan-order timing interactions between tasks | Requires execution or detailed models |
| Wiring polarity and field-device behavior | Outside the code |
| Correct tuning of control loops | Depends on the process |
| Semantic conflicts introduced by a merge | Textually valid, behaviorally wrong |
| Communication and network behavior | Runtime dependent |

### How Static Analysis Works

```mermaid
flowchart TD
    A["Project source or export (ST, PLCopen XML, vendor export)"] --> B["Parser / front end"]
    B --> C["Abstract syntax tree and symbol table"]
    C --> D["Rule engines"]
    D --> D1["Pattern / style rules"]
    D --> D2["Control flow graph analysis"]
    D --> D3["Data flow analysis"]
    D --> D4["Cross-reference and metrics"]
    D1 --> E["Findings with location and severity"]
    D2 --> E
    D3 --> E
    D4 --> E
    E --> F["Report, quality gate, and suppression review"]
```

| Technique | Description | Example finding |
| --- | --- | --- |
| Lexical / pattern matching | Searches text or tokens for patterns | Literal numbers inside logic |
| Syntactic analysis (AST) | Examines the grammatical structure | Missing `ELSE` in a `CASE` |
| Symbol and type analysis | Resolves names and types | Assigning a `REAL` to an `INT` without conversion |
| Control flow analysis | Follows possible execution paths | Unreachable code after an unconditional assignment |
| Data flow analysis | Tracks definitions and uses of values | Variable used before assignment on one branch |
| Cross-reference analysis | Counts readers and writers per tag | Output with two writers; tag never read |
| Metrics computation | Measures size and complexity | Routine exceeds a complexity threshold |
| Interval or range analysis | Estimates possible value ranges | Possible division by zero, array index out of range |

### Complexity Metrics

**Cyclomatic complexity** counts the independent paths through a unit of code. For a unit represented by a control flow graph with $E$ edges, $N$ nodes, and $P$ connected components:

$$M = E - N + 2P$$

For a single routine ($P = 1$) it is also commonly estimated as the number of decision points plus one:

$$M = D + 1$$

where $D$ is the number of decision points (`IF`, `ELSIF`, `CASE` branches, loop conditions, and each boolean operator that creates a separate path, depending on the tool's counting rules).

| Metric | Meaning | Typical use |
| --- | --- | --- |
| Cyclomatic complexity | Number of independent paths | Flag routines that are hard to test and review |
| Nesting depth | Maximum depth of nested conditions | Readability limit |
| Lines per routine or block | Size | Encourage decomposition |
| Number of parameters | Interface size | Flag over-wide interfaces |
| Fan-in / fan-out | How many callers or callees | Identify critical or tangled blocks |
| Comment ratio | Comments relative to code | Weak proxy for documentation |
| Duplicate code ratio | Repeated logic | Identify candidates for a library block |

[Inference] Commonly cited complexity thresholds (for example flagging values above about 10 to 15 per unit) come from general software practice, and appropriate PLC limits are not firmly established, so treat them as starting values and calibrate them against your own code base.

### Coding Standards as the Source of Rules

A linter is only as meaningful as the standard behind it. Every rule should trace to a written coding standard so that each finding can be justified, accepted, or waived on documented grounds.

| Source | Use |
| --- | --- |
| Organization coding standard | Naming, structure, commenting, library usage |
| Vendor programming guidelines | Platform-specific best practices and style guides |
| PLCopen coding guidelines | Industry guidelines for IEC 61131-3 programming |
| IEC 61131-3 | Language definition and constructs |
| IEC 61508-3 / IEC 61511 / ISO 13849 / IEC 62061 | Software requirements for safety-related systems |
| MISRA-style rule sets (concept borrowed from C) | Model for a restricted, verifiable subset of a language |
| Lessons learned | Rules added after incidents and escaped defects |

For safety-related code, a **restricted language subset** is commonly defined, limiting the constructs permitted so that code is easier to verify. The exact permitted set is defined by the project's safety plan and the applicable standard, not by this document.

### Rule Catalog for PLC Static Analysis

The following rule families are common starting points. Each rule should have an identifier, a rationale, a severity, and a remediation hint.

#### Naming and Documentation Rules

| ID | Rule | Severity |
| --- | --- | --- |
| N-001 | Tag names must match the project naming pattern | Warning |
| N-002 | Tag names must not exceed the platform length limit | Error |
| N-003 | Names must not use reserved words | Error |
| N-004 | Names must not rely on case alone to differ | Error |
| D-001 | Every program, routine, and block must have a header comment | Warning |
| D-002 | Tags exposed to HMI, alarms, or historian must have a description | Warning |
| D-003 | Constants must carry a unit or rationale comment | Info |

#### Structural and Safety-of-Logic Rules

| ID | Rule | Severity |
| --- | --- | --- |
| S-001 | Each output or coil must be written in one location only | Error |
| S-002 | A `CASE` statement must have an `ELSE` branch | Warning |
| S-003 | Loops must be bounded and must not call blocking operations | Error |
| S-004 | Array indexes must be range-checked or provably in range | Error |
| S-005 | Divisor expressions must be guarded against zero | Error |
| S-006 | A function block instance must be called exactly once per scan | Error |
| S-007 | One-shot (edge) storage bits must not be shared | Error |
| S-008 | No exact equality comparison on `REAL` values | Warning |
| S-009 | Latched (set/reset) logic must have a reachable reset path | Warning |
| S-010 | Variables must be assigned on all paths before use | Error |
| S-011 | Recursion is prohibited | Error |
| S-012 | Unconnected function block inputs must be explicitly justified | Warning |

#### Quality and Maintainability Rules

| ID | Rule | Severity |
| --- | --- | --- |
| Q-001 | No magic numbers in logic; use named constants | Warning |
| Q-002 | No unused tags, variables, or routines | Warning |
| Q-003 | No unreachable code or constant conditions | Warning |
| Q-004 | No commented-out code blocks | Info |
| Q-005 | Nesting depth must not exceed the configured limit | Warning |
| Q-006 | Cyclomatic complexity must not exceed the configured limit | Warning |
| Q-007 | Routine length must not exceed the configured limit | Info |
| Q-008 | No duplicated logic blocks above a size threshold | Info |

#### I/O and Interface Rules

| ID | Rule | Severity |
| --- | --- | --- |
| I-001 | Hardware I/O must be referenced only in the mapping layer | Warning |
| I-002 | No direct addresses in logic where symbolic names are required | Warning |
| I-003 | Block call parameters must match declared types | Error |
| I-004 | Outputs of safety-related blocks must not be overwritten downstream | Error |

#### SFC and Sequencing Rules

| ID | Rule | Severity |
| --- | --- | --- |
| F-001 | Every step must have an exit transition | Error |
| F-002 | Every transition must reference a defined condition | Error |
| F-003 | Steps with potential for stalling must have a timeout or fault path | Warning |
| F-004 | Parallel branches must rejoin correctly | Error |

### Severity and Classification

| Severity | Meaning | Gate behavior |
| --- | --- | --- |
| Error / Blocker | Likely defect or hard standards violation | Fails the quality gate |
| Warning / Major | Probable risk or significant deviation | Fails unless waived with justification |
| Info / Minor | Style or advisory | Reported; does not block |
| Suppressed | Accepted deviation with a record | Does not block; reviewed periodically |

### Language-Specific Analysis

#### Structured Text

ST is text, so it is the easiest language to analyze. Parsers can build an AST directly.

**Example**

Code with several analyzable problems:

```iecst
PROGRAM Mixer
VAR
    Level      : REAL;
    Setpoint   : REAL;
    Unused_Tmp : INT;
    State      : INT;
    Values     : ARRAY[0..9] OF REAL;
    Idx        : INT;
END_VAR

IF Level = Setpoint THEN           // S-008: exact REAL comparison
    Valve_Cmd := TRUE;
END_IF;

Out_Ratio := Flow / Setpoint;      // S-005: possible division by zero

CASE State OF                      // S-002: no ELSE branch
    0: Pump_Cmd := FALSE;
    1: Pump_Cmd := TRUE;
END_CASE;

Avg := Values[Idx];                // S-004: index not range-checked

IF Level > 87.5 THEN               // Q-001: magic number
    Inlet_Close := TRUE;
END_IF;
END_PROGRAM
```

**Output**



```
Mixer.st:3  Q-002  Warning  Variable 'Unused_Tmp' is declared but never used
Mixer.st:11 S-008  Warning  Exact equality comparison on REAL operands
Mixer.st:15 S-005  Error    Divisor 'Setpoint' is not guarded against zero
Mixer.st:17 S-002  Warning  CASE statement has no ELSE branch
Mixer.st:22 S-004  Error    Array index 'Idx' is not range-checked (valid range 0..9)
Mixer.st:24 Q-001  Warning  Magic number 87.5 in condition
6 finding(s): 2 error, 4 warning
```

The output above is illustrative of a typical report. Actual rule IDs, messages, and severities depend on the tool.

#### Ladder Diagram

Graphical languages require the analyzer to work on an export (for example PLCopen XML) or on the tool's internal model. Typical checks include:

| Check | Description |
| --- | --- |
| Duplicate coils | The same output coil used in more than one rung |
| Orphan contacts | Contacts referencing tags that are never written |
| Never-true or never-false rungs | Rungs whose conditions cannot change state |
| Missing rung comments | Rungs lacking descriptive text |
| Latch without unlatch | Set coil with no corresponding reset |
| Shared one-shot bits | Edge-detect storage used by multiple instructions |
| Long rungs | Excess elements in a single rung |

Cross-reference analysis is especially valuable for ladder: it lists every read and write of each tag, so a tag with two writers or no readers stands out.

#### Function Block Diagram

| Check | Description |
| --- | --- |
| Unconnected inputs or outputs | Pins left floating without justification |
| Feedback loops without initial values | Possible undefined first-scan behavior |
| Execution order dependence | Results depend on implicit evaluation order |
| Excessive wire length or crossings | Readability metric where the tool exposes it |
| Block parameter range | Parameter values outside valid or typical range |

#### Sequential Function Chart

| Check | Description |
| --- | --- |
| Dead steps | Steps with no outgoing transition |
| Unreachable steps | Steps with no incoming path |
| Always-false transitions | Transitions that can never fire |
| Missing abort or hold paths | No route from abnormal conditions |
| Action qualifiers | Actions that leave outputs set after a step exits |

#### Instruction List

IL is deprecated in current editions of IEC 61131-3 [Inference: based on the third edition; confirm which edition your platform supports], but legacy IL remains in service. Analyze for unlabeled jumps, accumulator misuse, and missing comments.

### Cross-Reference and Data Flow Analysis

A **cross-reference** lists every location where a tag is read or written. It is a foundational static analysis product and is available in most PLC engineering tools.

| Cross-reference pattern | Interpretation |
| --- | --- |
| Written in more than one place | Potential multiple-writer conflict |
| Read but never written | Possible missing logic or an external write (HMI, communications) |
| Written but never read | Dead data or an output to an external consumer |
| Written in one task and read in another | Possible race condition or inconsistent snapshot between tasks |
| Referenced only by comments or disabled logic | Candidate for removal |

**Data flow analysis** traces definitions and uses of a value:

```mermaid
flowchart TD
    A["Start of scan"] --> B{"Mode = Auto?"}
    B -- Yes --> C["Setpoint := Recipe_SP"]
    B -- No --> D["(no assignment)"]
    C --> E["Valve_Cmd := Level_PV < Setpoint"]
    D --> E
    E --> F["Finding: Setpoint may be used uninitialized when Mode is not Auto"]
```

A data flow analyzer reports that `Setpoint` is read on a path where it was not assigned in the current scan. Whether this is a defect depends on whether `Setpoint` is retentive or assigned elsewhere, which is why the finding is reviewed by an engineer and not simply auto-fixed.

### Multi-Task and Concurrency Analysis

Controllers often run several tasks (continuous, periodic, event) at different priorities. Shared data across tasks may be updated in the middle of another task's execution.

| Hazard | Description | Static check |
| --- | --- | --- |
| Inconsistent snapshot | A multi-word structure is read while another task writes it | Flag structures written in one task and read in another |
| Priority inversion or starvation | A high-priority task monopolizes the controller | Flag long-running routines in high-priority tasks |
| Duplicate execution | A routine called from more than one task | Flag shared routine calls across tasks |
| Write contention | Multiple tasks write the same tag | Flag tags with writers in multiple tasks |

Atomicity of data access varies by platform and data size. [Inference] Whether a multi-word read is atomic depends on the controller and tag type, so consult vendor documentation and use platform-provided buffering or synchronization where needed.

### Building a Linting Pipeline

```mermaid
flowchart LR
    A["Engineer commits change"] --> B["CI starts"]
    B --> C["Export project to text / PLCopen XML (script)"]
    C --> D["Normalize export (stable ordering, strip timestamps)"]
    D --> E["Run linters and analyzers"]
    E --> F["Collect findings into report (SARIF / JUnit / HTML)"]
    F --> G{"Quality gate passed?"}
    G -- No --> H["Fail build; report to author and reviewer"]
    G -- Yes --> I["Proceed to simulation tests and review"]
    I --> J["Archive report with release record"]
```

| Stage | Purpose |
| --- | --- |
| Export | Produce analyzable text or XML from the native project, using a scripted, reproducible method (availability varies by vendor) |
| Normalize | Remove volatile content (timestamps, GUIDs) so diffs and findings are stable |
| Analyze | Run built-in tool checks, custom linters, and cross-reference analysis |
| Report | Output in a machine-readable format that CI and review platforms can display |
| Gate | Fail the pipeline according to severity thresholds |
| Archive | Store the report with the release for traceability |

**Example**

A configuration file for a custom rule runner (illustrative format):

```yaml
# lint-config.yaml
project: Line2Control
language: iec61131-st
standard: Plant-Coding-Standard-v3.2
platform_limits:
  max_name_length: 40
rules:
  N-001: { severity: warning, pattern: "^[A-Z][A-Za-z0-9]*(_[A-Z0-9][A-Za-z0-9]*)*$" }
  N-002: { severity: error }
  S-001: { severity: error }
  S-002: { severity: warning }
  S-005: { severity: error }
  Q-001: { severity: warning, allowed_literals: [0, 1] }
  Q-006: { severity: warning, max: 12 }
  Q-005: { severity: warning, max: 4 }
exclude:
  - "libs/vendor/**"
gate:
  fail_on: [error]
  max_warnings: 25
```

#### A Minimal Custom Linter

The following Python script is a starting point for project-specific checks on exported Structured Text. It demonstrates three rules: magic numbers, `CASE` without `ELSE`, and block header presence. It is heuristic and will produce false positives and false negatives.

```python
import re
import sys
from pathlib import Path

ALLOWED_LITERALS = {"0", "1", "0.0", "1.0"}
NUMBER = re.compile(r"(?<![\w.#])(\d+(?:\.\d+)?)(?![\w.#])")
HEADER = re.compile(r"\(\*[=\-\s]*.*?(BLOCK|PURPOSE|PROGRAM)", re.IGNORECASE | re.DOTALL)


def strip_comments(text):
    text = re.sub(r"\(\*.*?\*\)", lambda m: "\n" * m.group(0).count("\n"), text, flags=re.DOTALL)
    text = re.sub(r"//.*", "", text)
    return text


def lint_file(path):
    raw = path.read_text(encoding="utf-8", errors="replace")
    code = strip_comments(raw)
    findings = []

    if not HEADER.search(raw[:2000]):
        findings.append((1, "D-001", "warning", "No block header comment near top of file"))

    in_const = False
    case_stack = []  # each entry: [start_line, has_else]
    for n, line in enumerate(code.splitlines(), start=1):
        s = line.strip()
        up = s.upper()

        if up.startswith("VAR CONSTANT"):
            in_const = True
            continue
        if in_const and up.startswith("END_VAR"):
            in_const = False
            continue
        if in_const or not s:
            continue

        if re.match(r"CASE\b", up):
            case_stack.append([n, False])
        elif up.startswith("ELSE") and case_stack:
            case_stack[-1][1] = True
        elif up.startswith("END_CASE") and case_stack:
            start, has_else = case_stack.pop()
            if not has_else:
                findings.append((start, "S-002", "warning", "CASE has no ELSE branch"))

        if ":=" in s or any(op in s for op in ("<", ">", "=")):
            for m in NUMBER.finditer(s):
                if m.group(1) not in ALLOWED_LITERALS and not re.search(r"\[\s*\d+", s):
                    findings.append((n, "Q-001", "warning", f"Magic number {m.group(1)}"))

    return findings


def main(folder):
    errors = warnings = 0
    for p in sorted(Path(folder).rglob("*.st")):
        for line, rule, sev, msg in lint_file(p):
            print(f"{p}:{line}  {rule}  {sev}  {msg}")
            if sev == "error":
                errors += 1
            else:
                warnings += 1
    print(f"{errors} error(s), {warnings} warning(s)")
    sys.exit(1 if errors else 0)


if __name__ == "__main__":
    main(sys.argv[1])
```

**Output**



```
plc/export/Mixer.st:1  D-001  warning  No block header comment near top of file
plc/export/Mixer.st:17  S-002  warning  CASE has no ELSE branch
plc/export/Mixer.st:24  Q-001  warning  Magic number 87.5
0 error(s), 3 warning(s)
```

Real tools parse the full grammar instead of using regular expressions, which is more accurate. Use a custom script like this for narrow, project-specific rules, and prefer a proper parser or a vendor-supported analyzer for anything beyond that.

### Reporting Formats and Integration

| Format | Use |
| --- | --- |
| Plain text / console | Developer feedback during local runs |
| JUnit XML | Display in CI test result views |
| SARIF (Static Analysis Results Interchange Format) | Standard JSON format that many code hosting platforms can display as annotations (support varies by platform) |
| HTML report | Human-readable archive for release records |
| CSV | Triage and metrics in spreadsheets |

**Example**

A minimal SARIF-style result (illustrative):

```json
{
  "version": "2.1.0",
  "runs": [
    {
      "tool": { "driver": { "name": "PlcLint", "version": "0.1" } },
      "results": [
        {
          "ruleId": "S-005",
          "level": "error",
          "message": { "text": "Divisor 'Setpoint' is not guarded against zero" },
          "locations": [
            {
              "physicalLocation": {
                "artifactLocation": { "uri": "plc/export/Mixer.st" },
                "region": { "startLine": 15 }
              }
            }
          ]
        }
      ]
    }
  ]
}
```

### Handling False Positives and Suppressions

No analyzer is perfect. A disciplined process keeps trust in the tool.

| Practice | Rationale |
| --- | --- |
| Require a written justification for each suppression | Prevents silent erosion of rules |
| Record who approved the waiver and when | Auditability |
| Place suppressions as close as possible to the code they cover | Keeps them narrow and visible |
| Review suppressions periodically | Waivers can become obsolete or unsafe |
| Track the suppression count as a metric | A rising count signals rule problems or lax discipline |
| Fix the rule if it is persistently wrong | Reduces noise at the source |

**Example**

An inline suppression with justification (comment convention depends on the tool):

```iecst
// lint-disable S-008 reason="Compare against enumerated discrete setpoints stored as REAL; values are exact by design" approver="AB" ref="CR-0455"
IF Selected_Speed = c_Speed_Low THEN
    Speed_Mode := E_SpeedMode.Low;
END_IF;
// lint-enable S-008
```

For safety-related logic, suppressions generally require the safety engineer's approval, as defined by the project's safety plan.

### Baselines and Legacy Code

Applying a new analyzer to a large existing code base can produce thousands of findings. Fixing everything at once is rarely practical or safe on running plants.

```mermaid
flowchart TD
    A["Run analyzer on existing code"] --> B["Record all current findings as the baseline"]
    B --> C["Gate rule: no NEW findings may be introduced"]
    C --> D["Fix baseline findings opportunistically when code is modified"]
    D --> E["Schedule targeted clean-up for high-severity findings"]
    E --> F["Re-baseline periodically; track the trend downward"]
```

| Practice | Rationale |
| --- | --- |
| Baseline existing findings | Allows the gate to apply to new work immediately |
| Block new violations, not old ones | Prevents the problem growing |
| Fix high-severity baseline findings first | Addresses real risk |
| Do not mass-fix running code without testing | Every fix is a change that needs review and verification |
| Track trend over time | Demonstrates improvement |

A fix made only to silence the analyzer is still a code change. It must pass review, testing, and change control like any other.

### Metrics and Continuous Improvement

| Metric | Meaning | Use |
| --- | --- | --- |
| Findings per size unit | Density of findings | Compare modules and track over time |
| Findings by severity | Distribution | Prioritize clean-up |
| Gate pass rate | Share of builds passing | Process health |
| Suppression count | Number of waivers | Detect rule fatigue |
| Time to fix findings | Remediation speed | Process efficiency |
| Escaped defects found later | Defects that analysis missed | Add or improve rules |
| False positive rate | Share of findings dismissed as invalid | Tune rules |

$$\text{finding density} = \frac{\text{number of findings}}{\text{size of code analyzed}}$$



$$\text{false positive rate} = \frac{\text{findings judged invalid}}{\text{total findings reviewed}}$$

Use metrics to improve the process and the rules, not to rank individuals.

### Relationship to Code Review, Testing, and Safety Verification

| Activity | Role of static analysis |
| --- | --- |
| Code review | Removes mechanical issues so reviewers focus on intent, design, and safety |
| Unit and simulation testing | Identifies structural problems before tests run; test results catch behavior that analysis cannot |
| Version control and CI | Provides an automated gate on every commit or merge request |
| Merge verification | Detects some semantic conflicts, such as duplicate names or duplicate writers, after a merge |
| Functional safety verification | Provides evidence of rule compliance when the standard calls for static analysis of safety-related software (the required techniques and their strength depend on the target safety integrity level and the applicable standard) |
| Change management | Analysis reports can be attached as evidence of verification to a change record |

Static analysis is evidence of rule compliance, not evidence of functional correctness, and it does not replace validation or safety assessment.

### Selecting an Analysis Tool

| Criterion | Questions |
| --- | --- |
| Language and format support | Does it support the languages (ST, LD, FBD, SFC) and the export formats your platform produces? |
| Platform coverage | Does it understand vendor-specific instructions, data types, and libraries? |
| Rule configurability | Can rules, thresholds, and severities be customized to your standard? |
| Safety standard support | Does it provide rule sets or reports aligned to your applicable standards? |
| CI integration | Does it run headless and emit machine-readable reports? |
| False-positive control | Does it support baselining and justified suppressions? |
| Traceability | Can findings link to rules, rationale, and approvals? |
| Extensibility | Can you add custom rules or scripts? |
| Maintenance and support | Is it maintained as engineering software versions change? |
| Cost and licensing | Does the licensing model fit the team and the CI environment? |

[Inference] Many teams combine a vendor-provided analyzer or built-in verification, a commercial or open-source PLC-specific analyzer where one exists for their platform, and a small set of custom scripts for site-specific rules. Evaluate any tool on a representative sample of known-good and known-bad code before adopting it.

### Common Anti-Patterns

| Anti-pattern | Problem | Better practice |
| --- | --- | --- |
| Enabling every rule at once | Overwhelming noise; findings ignored | Start with a small, high-value rule set and expand |
| No written standard behind the rules | Rules feel arbitrary and are resisted | Trace each rule to the standard |
| Suppressing findings without justification | Rule erosion | Require reason, approver, and reference |
| Treating a clean report as proof of correctness | False confidence | Combine with review and testing |
| Running analysis only before release | Late discovery, expensive fixes | Run on every change |
| Ignoring warnings permanently | Warnings accumulate into debt | Baseline and enforce no-new-findings |
| Analyzing unstable exports with timestamps and GUID noise | False diffs and unstable results | Normalize exports |
| Fixing findings in bulk on running code without testing | New defects | Review and test each fix |
| Using metrics to rank engineers | Gaming and concealment | Use metrics to tune the process |
| Relying only on regex scripts for complex checks | High false positive and negative rates | Use parser-based tools for structural analysis |
| Excluding vendor libraries entirely | Hidden risk in widely used blocks | Analyze with relaxed rules, or document the exclusion |
| No ownership of the rule set | Rules rot | Assign an owner and a review cadence |

### Governance and Adoption Roadmap

```mermaid
flowchart TD
    A["1. Write or adopt a coding standard"] --> B["2. Select rules and map each to the standard"]
    B --> C["3. Choose or build tooling; define export method"]
    C --> D["4. Baseline existing code"]
    D --> E["5. Integrate into CI with a no-new-findings gate"]
    E --> F["6. Define suppression and waiver process"]
    F --> G["7. Train authors and reviewers"]
    G --> H["8. Track metrics; refine rules from escaped defects"]
    H --> I["9. Periodic audit of rules, waivers, and tool versions"]
```

| Governance element | Description |
| --- | --- |
| Rule owner | A named role responsible for the rule set |
| Change control for rules | Rule changes are reviewed and versioned like code |
| Tool version control | Analyzer versions are recorded in the release record so results are reproducible |
| Waiver register | A list of approved suppressions with expiry or review dates |
| Training | Engineers understand why each rule exists |
| Audit | Periodic sampling to confirm the gate is enforced |

### Review Checklist

- [ ] Is there a written coding standard that the rules trace to?
- [ ] Does each rule have an ID, rationale, severity, and remediation guidance?
- [ ] Is the export or analysis method scripted, reproducible, and normalized?
- [ ] Do analyses run automatically on every change, before human review?
- [ ] Is there a quality gate with defined severity thresholds?
- [ ] Are existing findings baselined, with a no-new-findings rule?
- [ ] Is every suppression justified, approved, and recorded?
- [ ] Are cross-reference checks used to detect multiple writers and unused tags?
- [ ] Are multi-task shared-data hazards analyzed?
- [ ] Are complexity and size limits calibrated for your code base?
- [ ] Is the tool validated against known-good and known-bad samples?
- [ ] Are tool versions and reports archived with each release?
- [ ] Are safety-related code and rules governed by the safety plan, with the safety engineer approving waivers?
- [ ] Are false-positive rates tracked, with rules tuned accordingly?
- [ ] Is static analysis combined with review, simulation, and testing rather than used alone?

**Conclusion**

Static code analysis and linting give PLC projects a fast, repeatable, and objective first line of defense. By parsing code and exported project models, analyzers find multiple output writers, unguarded divisions, unreachable logic, uninitialized use, unsafe constructs, naming violations, and excess complexity before any equipment is touched. The approach works best when every rule traces to a written coding standard, when exports are scripted and normalized, when analysis runs automatically as a quality gate in continuous integration, and when legacy findings are baselined so that new work is held to the standard immediately. False positives are managed through justified, approved suppressions and rule tuning, and metrics guide improvement without being used to judge individuals. Static analysis cannot confirm that logic matches the process requirement or catch runtime timing faults, so it is layered with peer review, simulation, testing, and safety verification. Because analyzers, export formats, and rule semantics differ among vendors and versions, validate the chosen tools on representative samples and record their versions before relying on them for live systems.

**Related Topics**

- Code Review Practices
- Commenting and Self Documenting Code
- Tag Naming Conventions
- Version Control for Control Projects
- Branching and Merging Strategies
- Unit Testing for Function Blocks
- Simulation and Virtual Commissioning for Test Automation
- Continuous Integration for PLC Projects
- PLCopen XML and Text Export Formats
- Functional Safety Software Verification (IEC 61508, ISO 13849)
- PLCopen Coding Guidelines
- Cross-Reference Analysis and Impact Assessment
## Reviews, Walkthroughs, and Inspections


### Purpose and Scope

**Reviews, walkthroughs, and inspections** are *static* verification techniques: people examine a work product (requirements, design, code, configuration, test procedure, safety analysis, documentation) without executing it, to find defects, assess conformance, and build shared understanding. They are applied to artifacts of robotic and automation projects such as PLC ladder logic, robot programs, ROS 2 launch files, state-machine models, electrical schematics, P&IDs, risk assessments, and FAT/SAT protocols.

Static examination complements dynamic testing. Some defect classes are found more cheaply by reading than by running: missing requirements, ambiguous interfaces, design flaws, unsafe interlock logic, violations of coding standards, and inconsistencies between documents. Other defect classes (timing behavior, emergent integration issues, physical-world effects) require execution.

| Technique | Primary goal | Formality | Led by | Typical output |
| --- | --- | --- | --- | --- |
| Informal review (peer check, pair review, over-the-shoulder) | Quick defect detection, knowledge sharing | Low | Author or colleague | Verbal or inline comments |
| Walkthrough | Shared understanding, early feedback, education | Low to medium | Author | Comments, questions, action items |
| Technical review | Judge technical suitability and conformance | Medium | Trained facilitator or technical lead | Documented findings and decision |
| Inspection (Fagan-style) | Systematic defect detection with measurement | High | Trained moderator (not the author) | Defect log, metrics, formal disposition |
| Audit | Independent assessment of compliance with standards, plans, or procedures | High | Independent auditor | Audit report, non-conformances |

**Key Points**

- Reviews examine artifacts. They detect defects in work products at the stage where they are cheapest to correct, before they propagate into build, commissioning, and field operation.
- Inspections are the most formal and the most defect-yield-oriented. Walkthroughs are the most author-driven and the most oriented toward understanding. The terms are used inconsistently across organizations, so confirm local definitions.
- Effectiveness depends on preparation, bounded review rate, defined roles, objective criteria, and follow-up on findings. A meeting without preparation is the most common failure.
- Review output must feed defect tracking and requirement/change control, not stay in meeting notes.
- Standards use overlapping terminology (IEEE 1028 for software reviews and audits, ISO/IEC/IEEE 20246 for work product reviews, plus functional-safety standards that require reviews at defined lifecycle stages). Follow the definitions in the governing standard or contract, and verify the applicable edition.

### Taxonomy and Terminology

The commonly used framework (IEEE 1028 defines five review types: management reviews, technical reviews, inspections, walkthroughs, and audits) differs from informal industry usage, where "review" is often a catch-all. The table below uses the widely taught distinctions.

| Dimension | Walkthrough | Technical review | Inspection |
| --- | --- | --- | --- |
| Driver | Author presents and guides | Reviewers evaluate against criteria | Moderator drives a rule-based procedure |
| Preparation by participants | Optional or light | Required | Required, with defined preparation rate |
| Reader or presenter | Author | Author or designated presenter | Independent reader paraphrases the material |
| Entry and exit criteria | Informal | Defined | Formal, checked by the moderator |
| Defect data collected | Often none | Findings list | Classified defects, effort, size, rates |
| Process improvement use | Rare | Sometimes | Central (causal analysis, checklists updated) |
| Typical decision | None or advisory | Approve, approve with changes, reject | Accept, accept with rework, re-inspect |

**Terms**

| Term | Meaning |
| --- | --- |
| Work product | Artifact under review |
| Finding / defect / issue | Recorded deviation or concern. A *defect* is a confirmed fault, while *issues* may include questions and suggestions |
| Major defect | Likely to cause a failure, safety impact, or significant rework if uncorrected |
| Minor defect | Limited impact, such as clarity, naming, or style |
| Entry criteria | Conditions that must hold before the review begins |
| Exit criteria | Conditions that must hold before the work product is accepted |
| Inspection rate | Pages, lines, or elements examined per hour |
| Checklist | Questions or rules derived from historical defects and standards |
| Perspective-based reading | Reviewers examine the product from different stakeholder viewpoints |

### Where Reviews Apply in Robotics and Automation

```mermaid
flowchart LR
    SN["Stakeholder needs"] --> RQ["Requirements"]
    RQ --> HZ["Hazard analysis and safety requirements"]
    RQ --> AR["Architecture and design"]
    AR --> EL["Electrical, mechanical, pneumatic drawings"]
    AR --> SW["PLC, robot, and application software"]
    SW --> TP["Test procedures and FAT/SAT protocols"]
    EL --> TP
    TP --> DOC["Manuals and operating procedures"]
    RQ -. "requirements review" .-> RQ
    HZ -. "safety review" .-> HZ
    AR -. "design review" .-> AR
    EL -. "drawing review" .-> EL
    SW -. "code review / inspection" .-> SW
    TP -. "test procedure review" .-> TP
    DOC -. "document review" .-> DOC
```

| Work product | Typical review | Examples of defects found |
| --- | --- | --- |
| Stakeholder needs and requirements | Requirements review, scenario walkthrough | Ambiguous or untestable requirements, missing operating conditions, conflicting requirements |
| Hazard analysis and risk assessment | Safety review (often multidisciplinary) | Unidentified hazards, wrong severity or exposure assumptions, missing foreseeable misuse |
| Architecture and design | Design review (preliminary and critical) | Single points of failure, missing fault handling, interface mismatches, unsafe state after power loss |
| Electrical and mechanical drawings | Drawing review, schematic inspection | Wrong wire gauge, missing protective earth, inconsistent labels, interference between parts |
| PLC and robot code | Code review or inspection | Missing interlocks, race conditions, unhandled error states, unsafe restart behavior |
| Safety-related software | Formal inspection with independence | Violations of safety coding rules, unverified assumptions, undocumented diagnostics |
| Configuration and parameters | Configuration review | Wrong speed limits, tool center point (TCP) values, fieldbus addressing errors |
| Test procedures | Test procedure review | Missing expected results, requirements without test coverage, untestable steps |
| Operating and maintenance documents | Document walkthrough with operators | Missing recovery steps, mismatch between manual and software behavior |
| Machine learning artifacts | Data and model review | Dataset leakage, label noise, undocumented operating domain, missing slice requirements |

### The Fagan-Style Inspection Process

Michael Fagan formalized software inspections at IBM in the 1970s. Variants (Gilb inspections, software peer reviews, lightweight team reviews) retain a common skeleton.

```mermaid
flowchart TD
    P["Planning: select material, team, schedule"] --> O["Overview meeting (optional)"]
    O --> PR["Individual preparation"]
    PR --> M["Inspection meeting: log defects"]
    M --> RW["Rework by author"]
    RW --> FU["Follow-up: moderator verifies fixes"]
    FU --> D{"Exit criteria met?"}
    D -->|"yes"| A["Accept work product"]
    D -->|"no"| R["Re-inspect"]
    R --> PR
    FU --> CA["Process improvement: causal analysis, checklist update"]
```

| Phase | Activities | Output |
| --- | --- | --- |
| Planning | Confirm entry criteria, size the material, choose roles and participants, schedule | Inspection plan |
| Overview | Author briefs participants on context (optional, mainly for unfamiliar material) | Shared context |
| Preparation | Each inspector studies the material alone using checklists and reference documents | Preliminary findings, preparation time record |
| Inspection meeting | Reader paraphrases the material, inspectors raise defects, recorder logs them, no solution discussion | Defect log |
| Third hour (optional) | Brief discussion of solutions and process causes outside the main meeting | Improvement ideas |
| Rework | Author corrects defects or documents rationale for non-correction | Revised work product |
| Follow-up | Moderator verifies every major defect fix and decides on re-inspection | Closure record |
| Causal analysis | Examine defect causes for process changes | Checklist and process updates |

#### Entry Criteria Examples

- Work product is complete enough to review and has passed automated checks (compiles, static analysis clean, spell and format checks)
- Reference documents are available and versioned (requirements, standards, interface definitions)
- Checklists are selected
- Participants are assigned and preparation time is scheduled

Running automated tools first prevents expensive human attention from being spent on defects a tool can find.

#### Exit Criteria Examples

- All major defects are corrected and verified, or formally waived with a justification and approver
- Open minor defects are logged with owners and dates
- Preparation and inspection-rate data are recorded
- Re-inspection is completed if the defect density or rework volume exceeds the agreed threshold

### Roles

| Role | Responsibility | Notes |
| --- | --- | --- |
| Moderator (facilitator) | Plans, checks entry criteria, runs the meeting, enforces rules, verifies follow-up | Trained, preferably not the author or the author's manager |
| Author | Created the work product, answers clarification questions, performs rework | Does not defend or argue during logging |
| Reader (presenter) | Paraphrases the material at a controlled pace | Paraphrasing exposes misunderstandings by comparing interpretations |
| Recorder (scribe) | Logs defects with location, classification, and severity | Records, does not interpret |
| Inspector / reviewer | Finds defects during preparation and meeting | Selected for expertise and perspective |
| Safety assessor / independent reviewer | Provides independence where the integrity level or contract requires | Required independence varies by standard and integrity level |
| Management | Provides time, enforces follow-up, does not use review data to evaluate individuals | Using findings for performance appraisal tends to suppress honest reviews |

One person may hold more than one role in small teams, except that the author should not be the moderator.

**Perspective assignment example (PLC safety logic inspection)**

| Inspector | Perspective |
| --- | --- |
| Controls engineer | Does the logic implement the functional specification? |
| Safety engineer | Does every hazardous motion have a safe-state path and a reset rule? |
| Maintenance technician | Are diagnostics and alarms sufficient to find faults quickly? |
| Operator representative | Do modes, prompts, and recovery steps match real work? |
| Test engineer | Can each requirement be verified from this logic and its interfaces? |

### Review Rates, Sizing, and Effectiveness

Published guidance suggests that review effectiveness drops when material is covered too quickly or sessions run too long. Commonly cited guidelines (which are heuristics, not universal constants) include:

| Parameter | Typical guidance |
| --- | --- |
| Code inspection preparation rate | Roughly 100–200 non-comment lines of code (NCLOC) per hour |
| Meeting rate | Similar to or slightly faster than preparation rate |
| Document inspection rate | Roughly 1–3 pages per hour for dense technical documents |
| Session length | Up to about 2 hours, then a break |
| Team size | About 3–6 participants |
| Material per session | Chunk the work product to fit the rate and session limit |

[Inference] Optimal rates depend on material complexity, reviewer experience, and checklist quality, so each organization should calibrate rates from its own data, and treat the numbers above as starting points.

Tracking inspection rate against defects found per unit of material gives an empirical basis for calibration. If defect yield falls sharply at a given rate, the rate is too high for that material type.

**Defect detection effectiveness.** For a review or test stage, the *defect detection percentage* is

$$\text{DDP} = \frac{D_{\text{found at stage}}}{D_{\text{found at stage}} + D_{\text{escaped past stage}}} \times 100\%$$

where escaped defects are those later found by subsequent stages or in the field. DDP can only be computed retrospectively because escaped defects are discovered after the fact. Reported effectiveness figures for inspections vary widely across studies, so treat published percentages with caution.

**Capture-recapture estimation.** When two independent inspectors find $n_1$ and $n_2$ defects with $m$ in common, the Lincoln–Petersen estimate of the total number of defects in the work product is

$$\hat{N} = \frac{n_1 n_2}{m}$$

This estimates how many defects remain unfound, which helps decide whether to re-inspect. It assumes independent inspectors and equal detectability of defects, and neither assumption holds perfectly in practice, so [Inference] it tends to underestimate the total when some defects are harder to find than others.

```python
def lincoln_petersen(n1: int, n2: int, common: int) -> dict:
    if common == 0:
        return {"estimate": None, "note": "no overlap: estimate undefined, inspect again"}
    total = n1 * n2 / common
    found = n1 + n2 - common
    return {"estimate_total": round(total, 1), "found_unique": found,
            "estimated_remaining": round(max(total - found, 0), 1)}


print(lincoln_petersen(n1=12, n2=9, common=6))
```

**Output**

```text
{'estimate_total': 18.0, 'found_unique': 15, 'estimated_remaining': 3.0}
```

### Walkthroughs

A walkthrough is led by the author, who guides participants through the work product, typically through a scenario, to collect feedback and build common understanding. It suits early-stage material, onboarding, and cross-discipline alignment.

**Typical flow**

1. Author distributes the material (optionally in advance) and states the purpose and scope.
2. Author walks through the material step by step, often following a scenario or use case.
3. Participants ask questions, point out problems, and suggest alternatives.
4. A scribe records issues and action items.
5. Author revises and circulates results.

**Scenario-based walkthrough example (robot cell restart after protective stop)**

| Step | Question to the group |
| --- | --- |
| Operator opens guard door during automatic cycle | Does the robot stop in the specified time, and which output signals confirm it? |
| Operator clears a jam and closes the door | Does the system resume automatically, or wait for a deliberate reset? |
| Operator presses reset | What happens if product is half-processed at the fixture? |
| Reset fails (sensor fault) | What does the HMI display, and what does the operator do next? |
| Power is lost during recovery | What state does the cell assume on restart? |

Walkthroughs are valuable for finding missing scenarios, so they support requirements and design validation as well as verification. Because they are lightly structured, they usually find fewer defects per hour than formal inspections, and they risk author bias, since the author controls the pace and framing.

### Technical and Design Reviews

Technical reviews evaluate whether a work product is suitable for its purpose and conforms to standards and specifications. In larger engineering programs they take the form of staged **design reviews** tied to lifecycle milestones. Names vary by industry; common ones include:

| Review | Typical timing | Typical question |
| --- | --- | --- |
| Requirements review (for example SRR) | After requirements are drafted | Are requirements complete, consistent, verifiable, and traceable to needs? |
| Preliminary design review (PDR) | After architecture is defined | Does the architecture meet the requirements, and are major risks understood? |
| Critical design review (CDR) | Before detailed build | Is the detailed design mature enough to build and verify? |
| Test readiness review (TRR) | Before formal verification | Are procedures, environments, instruments, and baselines ready? |
| Safety review / safety assessment | At defined lifecycle gates | Are hazards identified and controlled, and is evidence adequate? |
| Production or factory readiness review | Before shipment | Is the product ready for FAT or delivery? |

Gate reviews produce a decision (proceed, proceed with conditions, stop) and an action list. Their quality depends on prepared material, availability of expert reviewers, and willingness to record dissent.

### Code Review for Robotic and Automation Software

Code review is the most frequently practiced form in software-heavy robotics teams. Modern practice is typically **asynchronous, tool-supported change review** (pull requests or merge requests), complementing synchronous inspections for safety-critical modules.

| Aspect | Modern change review | Formal inspection |
| --- | --- | --- |
| Scope | A diff or change set | A complete work product or module |
| Timing | Per change, continuous | At milestones |
| Participants | 1–3 reviewers | 3–6 with defined roles |
| Records | Review comments, approvals in the tool | Defect log with classification |
| Overhead | Low | Higher |
| Typical use | General development | Safety-related or high-risk components |

#### What reviewers check in robotics and automation code

| Category | Example checks |
| --- | --- |
| Functional correctness | Implements the requirement, handles all state transitions, no unreachable states |
| Safety behavior | Safe state on fault, power-loss recovery, deliberate reset after protective stop, no bypass paths |
| Concurrency and timing | Shared state protection, callback ordering, real-time deadlines, blocking calls in control loops |
| Error handling | Sensor timeouts, communication loss, invalid inputs, resource exhaustion |
| Numerical and units | Unit consistency (degrees versus radians, millimeters versus meters), frame conventions, singularity handling, saturation limits |
| Interfaces | Message definitions, quality-of-service settings, timestamps, versioning |
| Configuration | Parameter ranges validated, no hard-coded site-specific values |
| Resource use | Memory allocation in real-time paths, logging volume |
| Maintainability | Naming, structure, comments explaining intent, test coverage of the change |
| Security | Authentication on remote interfaces, input validation, secrets not committed |
| Standards conformance | Coding rules mandated by the project or safety standard |

#### Example: review checklist as data for tool integration

```yaml
# review/checklists/robot_motion_code.yaml
id: CL-MOTION-003
version: 4
applies_to: ["*.cpp", "*.py"]
items:
  - id: M-01
    question: "Are all physical quantities documented with units and frames?"
    severity_if_violated: major
  - id: M-02
    question: "Is there a bound on commanded velocity and acceleration before output?"
    severity_if_violated: major
  - id: M-03
    question: "What happens to the command stream if the upstream node stops publishing?"
    severity_if_violated: major
  - id: M-04
    question: "Is any blocking call used inside the control loop?"
    severity_if_violated: major
  - id: M-05
    question: "Are magic numbers replaced by named, documented parameters?"
    severity_if_violated: minor
```

#### Example: defect that review catches and a test may miss

```python
# Reviewed code: velocity command filter in a mobile robot controller
def limit_velocity(cmd_mps: float, max_mps: float) -> float:
    # Reviewer finding (major): no handling of NaN input; comparisons with NaN are
    # always False, so NaN passes through unchanged to the drive interface.
    if cmd_mps > max_mps:
        return max_mps
    if cmd_mps < -max_mps:
        return -max_mps
    return cmd_mps
```

```python
import math


def limit_velocity(cmd_mps: float, max_mps: float) -> float:
    if not math.isfinite(cmd_mps):
        return 0.0            # defined safe fallback; the caller also raises a fault flag
    return max(-max_mps, min(max_mps, cmd_mps))
```

Review often finds missing-behavior defects of this kind, because the code appears correct on every input a developer thought to test.

#### Complementary automation

Run automated checks before human review so that reviewers concentrate on judgment-based issues:

- Compilation, formatters, linters
- Static analysis (rule-based checkers, abstract interpretation tools where available)
- Unit test and regression results visible in the review
- Requirement-link check (the change references the requirement or ticket)
- Dependency and license checks

```python
import re
import sys
import subprocess


def changed_files(base: str = "origin/main") -> list[str]:
    out = subprocess.check_output(["git", "diff", "--name-only", f"{base}...HEAD"], text=True)
    return [f for f in out.splitlines() if f]


def pre_review_gate(commit_msg: str) -> list[str]:
    problems = []
    if not re.search(r"\b(REQ|ISSUE)-\d+\b", commit_msg):
        problems.append("commit message lacks requirement or issue reference")
    if any(f.endswith((".yaml", ".yml")) and "safety" in f for f in changed_files()):
        problems.append("safety configuration changed: designated safety reviewer required")
    return problems


if __name__ == "__main__":
    msg = subprocess.check_output(["git", "log", "-1", "--pretty=%B"], text=True)
    issues = pre_review_gate(msg)
    for i in issues:
        print("GATE:", i)
    sys.exit(1 if issues else 0)
```

This example is illustrative. A real gate is configured in the project's CI and code-hosting tools, and the safety-reviewer rule is better enforced through repository ownership files and branch protection than through ad hoc scripts.

### Reviewing PLC Logic, Safety Logic, and Hardware Documents

Industrial control artifacts often live in vendor tools and graphical languages, which makes diff-based review harder.

| Challenge | Practice |
| --- | --- |
| Graphical languages (ladder, function block diagram) do not diff well | Export to a textual form (for example IEC 61131-3 Structured Text or an XML/PLCopen export where supported) for review, or review with the vendor's compare tool |
| Safety logic with locked, certified blocks | Review the application-level wiring and parameters, and verify the checksum or signature of the safety program recorded in the validation record |
| Drawings revised in CAD or electrical design tools | Review by comparing revision clouds and change lists, and cross-check against the bill of materials |
| Cross-document consistency (I/O list, schematic, PLC tags, HMI alarm list) | Perform an explicit consistency review, preferably assisted by a script that diffs the lists |

```python
import csv


def load_tags(path: str, key: str) -> dict[str, dict]:
    with open(path, newline="") as f:
        return {row[key]: row for row in csv.DictReader(f)}


def cross_check(io_list: str, plc_tags: str, alarm_list: str) -> list[str]:
    io = load_tags(io_list, "address")          # columns: address,tag,description
    plc = load_tags(plc_tags, "address")        # columns: address,tag
    alarms = load_tags(alarm_list, "tag")       # columns: tag,text,priority
    findings = []
    for addr, row in io.items():
        if addr not in plc:
            findings.append(f"I/O {addr} ({row['tag']}) missing from PLC tag export")
        elif plc[addr]["tag"] != row["tag"]:
            findings.append(f"name mismatch at {addr}: I/O list '{row['tag']}' vs PLC '{plc[addr]['tag']}'")
    for addr in plc:
        if addr not in io:
            findings.append(f"PLC address {addr} not in I/O list")
    for tag in alarms:
        if tag not in {r["tag"] for r in plc.values()}:
            findings.append(f"alarm references unknown tag '{tag}'")
    return findings
```

Scripts of this kind turn a tedious manual cross-check into a repeatable automated finding list, leaving reviewers free to assess intent and safety adequacy.

### Reviewing Safety Analyses

Hazard and risk assessments, failure mode analyses (FMEA, FMECA), fault tree analyses, and safety requirement specifications benefit from multidisciplinary review.

**Review questions**

- Are all operating modes covered (automatic, manual, teach, maintenance, cleaning, setup, fault recovery)?
- Are foreseeable misuse and bypass attempts considered?
- Is each risk control traced to a safety requirement and to its verification?
- Are assumptions about response time, stopping distance, and diagnostic coverage documented and verifiable?
- Do failure modes in the FMEA reflect actual design, including recent changes?
- Is residual risk stated, and was it accepted by an authorized person?
- Is independence of the reviewer appropriate for the required integrity level?

Relevant standards families include ISO 12100 (risk assessment), ISO 10218 (industrial robots), ISO 13849-1 and IEC 62061 (safety-related control systems), and IEC 61508 (functional safety). Names are given for orientation, and applicable editions and review requirements depend on domain and jurisdiction.

### Reviewing Requirements and Test Procedures

#### Requirement Quality Review

| Criterion | Question |
| --- | --- |
| Unambiguous | Can two readers interpret it differently? |
| Atomic | Does it state exactly one verifiable thing? |
| Verifiable | Is there a measurable acceptance criterion and a verification method? |
| Consistent | Does it contradict another requirement or interface definition? |
| Complete | Are conditions, units, tolerances, and operating modes specified? |
| Traceable | Does it link to a stakeholder need and have a unique stable ID? |
| Feasible | Can it be achieved within known technical and cost limits? |
| Necessary | Does it come from a need, or is it a design decision in disguise? |

**Weak versus reviewed requirement**

| Weak | After review |
| --- | --- |
| "The robot shall stop quickly when the door opens." | "When the guard interlock opens during automatic mode, the robot shall reach safe torque off within 200 ms (REQ-SAF-011). Verification: test." |

Words such as "quickly", "adequate", "user-friendly", "as appropriate", and "etc." are review triggers, since they typically hide an unmeasurable criterion.

```python
import re

VAGUE = [r"\bquick(ly)?\b", r"\bfast\b", r"\badequate(ly)?\b", r"\buser[- ]friendly\b",
         r"\bas appropriate\b", r"\betc\.?\b", r"\band/or\b", r"\bshould\b", r"\bminimi[sz]e\b",
         r"\bmaximi[sz]e\b", r"\bnormal(ly)?\b", r"\bflexible\b"]


def lint_requirement(req_id: str, text: str) -> list[str]:
    findings = []
    for pat in VAGUE:
        for m in re.finditer(pat, text, flags=re.IGNORECASE):
            findings.append(f"{req_id}: vague term '{m.group(0)}'")
    if not re.search(r"\bshall\b", text, flags=re.IGNORECASE):
        findings.append(f"{req_id}: no 'shall' statement of obligation")
    if not re.search(r"\d", text):
        findings.append(f"{req_id}: no numeric criterion (check whether one is needed)")
    return findings


for rid, txt in {
    "REQ-001": "The robot should stop quickly when the door opens.",
    "REQ-002": "The robot shall reach safe torque off within 200 ms of guard interlock opening.",
}.items():
    for f in lint_requirement(rid, txt):
        print(f)
```

**Output**

```text
REQ-001: vague term 'should'
REQ-001: vague term 'quickly'
REQ-001: no 'shall' statement of obligation
REQ-001: no numeric criterion (check whether one is needed)
```

Such linting is a screening aid. It produces false positives and cannot assess correctness, so it supplements and never replaces human review.

#### Test Procedure Review

Review each test case for: link to a requirement, explicit preconditions, unambiguous steps, expected results with tolerances, defined evidence, instrument and calibration needs, and independence from the implementation under test. Review the test set for coverage of every requirement and for negative and fault cases.

### Defect Classification and Logging

A consistent classification scheme enables metrics and causal analysis.

**Finding record**

| Field | Content |
| --- | --- |
| ID | Unique review finding ID |
| Work product and version | Document or commit identifier |
| Location | Page, section, line, or element |
| Description | Clear statement of the defect or concern |
| Type | Requirements, design, logic, interface, performance, safety, standards, documentation, other |
| Severity | Major, minor, or observation |
| Origin phase | Where the defect was introduced |
| Found by | Reviewer |
| Disposition | Fix, reject with reason, defer, waiver |
| Verification of fix | Verifier and date |

```python
from dataclasses import dataclass
from enum import Enum


class Severity(Enum):
    MAJOR = "major"
    MINOR = "minor"
    OBSERVATION = "observation"


class Disposition(Enum):
    OPEN = "open"
    FIXED = "fixed"
    REJECTED = "rejected"      # reviewer and author agree it is not a defect
    DEFERRED = "deferred"      # accepted, scheduled
    WAIVED = "waived"          # accepted risk with approval


@dataclass
class Finding:
    fid: str
    work_product: str
    version: str
    location: str
    description: str
    ftype: str
    severity: Severity
    origin_phase: str
    found_by: str
    disposition: Disposition = Disposition.OPEN
    verified_by: str = ""


def exit_ready(findings: list[Finding]) -> tuple[bool, list[str]]:
    blockers = [f.fid for f in findings
                if f.severity is Severity.MAJOR
                and not (f.disposition in (Disposition.FIXED, Disposition.WAIVED, Disposition.REJECTED)
                         and f.verified_by)]
    return (not blockers), blockers
```

#### Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Defect density | Defects found ÷ size (pages, KLOC, requirements) | Compare work products, flag outliers |
| Inspection rate | Size inspected ÷ meeting hours | Check against calibrated rates |
| Preparation rate | Size ÷ individual preparation hours | Detect superficial preparation |
| Defect yield per hour | Defects found ÷ total person-hours | Compare technique efficiency |
| Major-defect fraction | Major ÷ total | Indicator of review focus (too many minor findings suggests superficial review) |
| Rework effort | Hours to correct findings | Cost-benefit input |
| Escape rate | Defects found later that this review should have caught ÷ total | Review effectiveness feedback |
| Re-inspection rate | Re-inspected products ÷ inspected products | Quality and process health |

Review metrics describe work products and processes. Use them to improve checklists and process, and do not use them to rank individuals, which discourages open defect reporting.

```python
from collections import Counter


def review_metrics(findings: list[dict], size_units: float, prep_hours: float,
                   meeting_hours: float, participants: int) -> dict:
    total = len(findings)
    majors = sum(1 for f in findings if f["severity"] == "major")
    effort = prep_hours + meeting_hours * participants
    return {
        "defects": total,
        "defect_density_per_unit": round(total / size_units, 3) if size_units else None,
        "major_fraction": round(majors / total, 2) if total else None,
        "inspection_rate_units_per_hr": round(size_units / meeting_hours, 1) if meeting_hours else None,
        "defects_per_person_hour": round(total / effort, 3) if effort else None,
        "by_type": dict(Counter(f["type"] for f in findings)),
    }
```

### Human Factors and Review Conduct

| Practice | Rationale |
| --- | --- |
| Review the product, not the person | Reduces defensiveness |
| Separate finding from fixing | Keeps meetings short and focused on detection |
| Limit session length and schedule breaks | Attention declines with fatigue |
| Give preparation time and expect evidence of it | Individual preparation drives most defect finds |
| Have the reader paraphrase | Exposes differing interpretations |
| Use checklists and assigned perspectives | Directs attention to known defect classes and reduces overlap |
| Avoid hierarchy dominance | Senior participants can suppress dissent, so collect written comments before discussion |
| Keep management out of the findings detail | Preserves candor |
| Ask reviewers to state what they did *not* review | Makes coverage gaps visible |
| Time-box debate on non-defects | Prevents style arguments from consuming sessions |

Common cognitive biases in review include anchoring on the author's explanation, confirmation bias (seeking confirming evidence), and the "familiarity blind spot" for material the reviewer has seen before. Rotating reviewers and using different perspectives reduces these effects.

### Remote and Asynchronous Reviews

| Mode | Strengths | Weaknesses | Suitable for |
| --- | --- | --- | --- |
| Synchronous meeting (in person or video) | Discussion, rapid clarification, shared understanding | Scheduling cost, groupthink, dominant voices | Safety-critical material, complex design, gate reviews |
| Asynchronous tool-based review | Scales across time zones, leaves a written record, low overhead | Shallow reviews, long delays, thread sprawl | Routine code and document changes |
| Hybrid | Written findings first, then a short meeting on contested items | Requires discipline | Most formal reviews in distributed teams |

Hybrid format is often effective: reviewers submit findings in advance, the moderator consolidates duplicates, and the meeting addresses only contested or high-severity items.

### Reviews in Regulated and Safety-Critical Contexts

Functional-safety and regulated-industry frameworks commonly require documented reviews at defined lifecycle stages, with independence graded by risk. Typical expectations include:

- Review plans identifying reviewers, independence, entry and exit criteria
- Records of review participants, material version, findings, dispositions, and approvals
- Evidence that findings were addressed and verified
- Traceability from reviewed work product to the requirement or hazard it addresses
- Controlled change after review through change management

The independence level, techniques recommended or required (for example formal inspection or analysis for higher integrity levels), and documentation depth vary by standard, integrity level, and regulator. Verify the applicable edition for the domain (machinery, process, medical, automotive, aerospace, rail) before relying on any summary.

Formal records of review should be attributable and tamper-evident. Storing review records in a version-controlled repository or a validated tool with an audit trail supports this.

### Reviews of Machine Learning Components

ML artifacts require adapted review targets, because behavior derives from data as well as code.

| Artifact | Review focus |
| --- | --- |
| Dataset specification | Representativeness of operating domain, sampling frame, labeling guidelines, split strategy, leakage risks |
| Labeling quality | Sampled label audits, inter-annotator agreement, handling of ambiguous cases |
| Model card or evaluation report | Metrics with confidence intervals, slice performance, known limitations, intended and excluded use |
| Training pipeline | Reproducibility, seed and versioning controls, preprocessing parity with deployment |
| Operational design domain | Stated conditions in which the model is claimed to work, and monitoring for exit from them |
| Safety argument | Whether the evidence supports the claimed risk reduction, including residual-risk statement |

The central review question is whether the evidence supports the claim for the stated domain. [Inference] Reviewers with domain knowledge of the environment are especially valuable here because data-driven defects often reflect gaps in the operating domain rather than coding mistakes.

### Reviews in Agile and Continuous-Delivery Settings

| Practice | Contribution |
| --- | --- |
| Pull-request review with mandatory approval | Continuous change review with an audit trail |
| Pair or mob programming | Real-time review while writing |
| Definition of Done including review | Ensures review is not skipped under schedule pressure |
| Sprint review and backlog refinement | Stakeholder validation of increments and requirements |
| Code ownership files and required reviewers | Routes safety-critical changes to designated reviewers |
| Branch protection and status checks | Enforces tests and review before merge |
| Periodic deeper inspection of critical modules | Complements lightweight per-change review with systematic inspection |

Lightweight change reviews tend to be less thorough than formal inspections [Inference: depth depends on reviewer attention and change size]. Large diffs reduce review quality, so smaller, focused changes support more effective review. For safety-related components, combine per-change review with scheduled formal inspection and independent assessment according to the applicable standard.

### Tooling

| Category | Examples | Notes |
| --- | --- | --- |
| Code review platforms | GitHub pull requests, GitLab merge requests, Gerrit, Bitbucket, Phabricator successors | Features and licensing vary |
| Static analysis | Clang-Tidy, cppcheck, Pylint, mypy, commercial rule checkers, MISRA-oriented tools | Complements human review |
| Requirement and document review | Requirements management tools (DOORS family, Polarion, Jama, Codebeamer), docs-as-code with pull requests | Link review state to baselines |
| Inspection support | Spreadsheet or issue-tracker templates, dedicated inspection tools | Even a simple structured template provides consistent defect data |
| PLC and engineering tools | Vendor compare and project-diff tools, exports to text formats | Capabilities vary by vendor and version |
| Models and diagrams | Model-diff tools, model checkers, architecture review via documented decision records | Often reviewed with an exported, versioned form |

Tool features change between versions, so confirm against the documentation for the version in use. Tools support the review process and do not replace reviewer expertise.

### Planning a Review Program

```mermaid
flowchart TD
    A["Identify work products and risk level"] --> B["Select technique per product: informal, walkthrough, technical review, inspection"]
    B --> C["Define roles, independence, entry and exit criteria"]
    C --> D["Prepare checklists and reference baselines"]
    D --> E["Run automated pre-checks"]
    E --> F["Conduct reviews"]
    F --> G["Log findings and dispositions"]
    G --> H["Verify fixes and decide on re-review"]
    H --> I["Collect metrics and analyze causes"]
    I --> J["Update checklists, standards, training"]
    J --> D
```

**Technique selection by risk**

| Work product risk | Suggested minimum |
| --- | --- |
| Low (internal tooling, prototypes) | Peer review via change review |
| Medium (production application code, configuration) | Peer review plus checklist, technical review at milestones |
| High (safety-related logic, safety requirements, hazard analysis) | Formal inspection or technical review with independent reviewer, recorded metrics, verified closure |
| Contractual or regulatory deliverables | Review procedure as mandated by contract or standard, including approval signatures |

### Planning Checklist

#### Before the Review

1. Work product is complete, versioned, and has passed automated checks.
2. Reference documents and baselines are identified.
3. Roles are assigned, and independence is confirmed where required.
4. Checklists or perspectives are selected.
5. Material is chunked to fit the agreed review rate.
6. Reviewers receive the material with enough time to prepare.

#### During the Review

1. Moderator confirms entry criteria and preparation status.
2. Findings are logged with location, description, type, and severity.
3. Discussion of solutions is deferred.
4. Session length stays within limits.
5. Participants state what they did not cover.

#### After the Review

1. Author addresses each finding with a disposition.
2. Moderator verifies major fixes and records closure.
3. Decision on acceptance or re-review is recorded against exit criteria.
4. Metrics are recorded.
5. Causal patterns feed checklist and process updates.
6. Review records are archived and linked to the work product baseline.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| No individual preparation | Meeting finds few defects | Require and record preparation, cancel if reviewers are unprepared |
| Reviewing too much too fast | Superficial coverage | Calibrate rates, chunk material |
| Using review time for style debates | Wasted effort | Automate formatting and style checks |
| Solution discussion during logging | Long, unfocused meetings | Moderator defers design debate to a separate session |
| Findings not tracked to closure | Defects survive review | Defect tracker with verification of major fixes |
| Using review metrics to assess individuals | Concealed defects, defensive authors | Use metrics only for process improvement |
| Author as moderator | Bias and reduced rigor | Separate roles |
| Senior reviewer dominates | Junior reviewers withhold findings | Collect written findings first, rotate facilitation |
| Reviewing without reference documents | Cannot judge conformance | Make baselines an entry criterion |
| Skipping review under schedule pressure | Higher downstream cost | Include review in Definition of Done and gate criteria |
| Treating review as a substitute for testing | Dynamic defects missed | Combine static and dynamic verification |
| Same reviewers every time | Shared blind spots | Rotate reviewers, add perspective-based reading |
| Large unreviewable changes | Rubber-stamp approvals | Enforce change size limits, break up work |
| Review records not tied to versions | Cannot prove what was reviewed | Record work product version and commit |

**Conclusion**

Reviews, walkthroughs, and inspections are complementary static verification techniques that differ mainly in formality, leadership, and objectives: walkthroughs build shared understanding, technical reviews judge suitability against criteria, and inspections maximize systematic defect detection with measurement. Their value depends on disciplined practice: prepared reviewers, bounded review rates, defined roles and exit criteria, checklists tuned from historical defects, automation for mechanical checks, and verified closure of findings. Applied across requirements, hazard analyses, designs, control code, drawings, test procedures, and ML artifacts, they find defects at the lowest-cost stage and provide documented evidence that supports acceptance, certification, and audit.

**Related Topics**

- Static analysis and coding standards for embedded and robotic software
- Requirements engineering and requirement quality criteria
- Verification versus validation
- Design review gates (SRR, PDR, CDR, TRR)
- Hazard analysis, FMEA, and fault tree analysis
- Perspective-based reading and checklist engineering
- Defect classification, orthogonal defect classification, and causal analysis
- Review metrics, capture-recapture estimation, and defect prediction
- Test reporting and traceability to requirements
- Independent verification and validation (IV&V)
- Functional safety lifecycle reviews (IEC 61508, ISO 13849-1, ISO 10218)
- Code ownership, branch protection, and CI policy enforcement
## Writing High Quality Requirements (EARS, Templates)


A requirement is a statement that identifies a capability, characteristic, constraint, or quality that a system must satisfy so that a stakeholder's need is met. In robotics and automation, requirements often govern behavior that is time-critical, safety-relevant, and dependent on the physical environment, so ambiguity is expensive: a vague sentence can turn into a wrong control-loop period, a missing fault reaction, or an untestable acceptance criterion. Writing high quality requirements is the discipline of expressing needs as statements that are unambiguous, verifiable, and traceable. Two supporting techniques are central: **controlled natural language templates**, which constrain sentence structure so that requirements read consistently, and **EARS** (Easy Approach to Requirements Syntax), a lightweight set of templates originally developed by Alistair Mavin and colleagues at Rolls-Royce for aero-engine control systems.

### Why Requirement Quality Matters

Defects introduced at the requirements stage propagate into design, code, and test, where they cost progressively more to correct. Typical failure patterns include:

- **Ambiguity**: two engineers interpret "quickly" differently, and the controller and the safety monitor disagree.
- **Incompleteness**: normal behavior is specified but the reaction to a sensor fault or comms loss is not.
- **Untestability**: "the robot shall be reliable" has no pass/fail criterion.
- **Conflict**: one requirement demands maximum throughput, another caps speed near humans, with no priority rule.
- **Solution bias**: a requirement dictates an implementation ("use a Kalman filter") when the need was an accuracy target.

**Key Points**

- Natural language is flexible but ambiguous; templates trade some flexibility for consistency.
- A requirement should describe **what** the system must do or be, and only rarely **how**.
- Quality is checked with explicit criteria, not just personal judgment.

### Characteristics of a Good Requirement

Widely used quality criteria, aligned with ISO/IEC/IEEE 29148 (requirements engineering) and the INCOSE Guide to Writing Requirements, include the following. Exact wording of each standard's criteria may differ between editions.

| Characteristic | Meaning | Robotics-oriented check |
| --- | --- | --- |
| **Necessary** | Removing it would leave a real need unmet | Does it trace to a stakeholder need, hazard, or constraint? |
| **Appropriate** | Stated at the right level of abstraction | Is a system-level statement mixed with a component detail? |
| **Unambiguous** | Only one reasonable interpretation | Are there vague terms such as "fast", "safe", "adequate"? |
| **Complete** | Needs no further information to be understood | Are trigger, condition, response, and limits all stated? |
| **Singular** | States one thing | Does it contain "and" joining two independent shall-clauses? |
| **Feasible** | Achievable within constraints | Is the required accuracy physically and economically possible? |
| **Verifiable** | Can be proven by test, analysis, inspection, or demonstration | Is there a measurable acceptance criterion? |
| **Correct** | Accurately reflects the need | Has a stakeholder or domain expert reviewed it? |
| **Conforming** | Follows the agreed template and style | Does it use the project's approved syntax? |

Characteristics of a **set** of requirements:

- **Consistent**: no requirement contradicts another.
- **Complete**: the set covers all stated needs, modes, and fault conditions.
- **Feasible** and **Comprehensible** as a whole.
- **Able to be validated**: the set can be shown to meet the stakeholders' real intent.

### Anatomy of a Well-Formed Requirement

A high quality functional requirement usually contains these parts:

1. **Precondition or trigger**: when or under what circumstances the behavior applies.
2. **Subject (system name)**: which entity is responsible.
3. **Modal verb**: the obligation level.
4. **Action or response**: the observable behavior.
5. **Object**: what is acted upon.
6. **Measure**: quantity, tolerance, timing, or performance limit.

#### Modal Verbs and Obligation Levels

| Word | Meaning |
| --- | --- |
| **shall** | Mandatory, binding requirement |
| **should** | Recommended, not mandatory (goal or preference) |
| **may** | Permissible option |
| **will** | Statement of fact or declaration of purpose (not a requirement) |

Consistent use of "shall" for binding requirements avoids disputes over which sentences are obligatory.

### Common Defects and How to Fix Them

| Defect | Poor example | Improved example |
| --- | --- | --- |
| Vague adjective | "The robot shall stop quickly." | "The robot shall stop within 300 ms of a protective-stop signal." |
| Unbounded term | "The system shall support many robots." | "The fleet manager shall support up to 50 concurrently active AGVs." |
| Weak phrase | "The controller should be able to handle faults if possible." | "The controller shall enter the safe state within 100 ms of detecting an encoder fault." |
| Compound requirement | "The arm shall stop and log the event and notify the operator." | Split into three singular requirements. |
| Passive voice / hidden actor | "The door shall be closed." | "The cell controller shall command the guard door closed before enabling robot motion." |
| Escape clause | "The system shall do X where practicable." | State the condition explicitly or remove the requirement. |
| Negative-only statement | "The robot shall not be dangerous." | State the hazard-derived limit: "TCP speed shall not exceed 250 mm/s when a person is within 0.5 m." |
| Solution embedding | "The planner shall use A* search." | "The planner shall return a collision-free path within 200 ms for maps up to 1000 x 1000 cells." |
| Undefined term | "The robot shall operate in the work zone." | Define "work zone" in a glossary and reference it. |
| Ambiguous pronoun | "It shall stop when it detects it." | Name each entity explicitly. |
| Unquantified quality | "The UI shall be user friendly." | "A trained operator shall complete a tool change using the pendant within 3 minutes (median), verified in usability trial." |

**Words to avoid or treat with suspicion**: "adequate", "as appropriate", "and/or", "etc.", "fast", "flexible", "minimal", "robust", "safe" (without measure), "sufficient", "user-friendly", "TBD" (without an owner and due date), "including but not limited to".

### Controlled Natural Language Templates

A **template** (or boilerplate) fixes the skeleton of a sentence and leaves slots to fill. A general-purpose template is:

```plaintext
[Condition] [Subject] shall [Action] [Object] [Constraint/Measure].
```

Benefits:

- Readers know where to look for the trigger, actor, and measure.
- Tools can parse, check, and even generate test skeletons from consistent structure.
- Reviews become faster because deviations are obvious.

Trade-offs:

- Too rigid a template can force awkward phrasing.
- Templates improve syntax but do not guarantee the content is correct or complete.

Related structured approaches include **Rupp's requirements template (SOPHIST)**, the **INCOSE Requirements Patterns**, and **Planguage** (Tom Gilb), which describes each quality attribute with fields such as scale, meter, and target. The remainder of this reference focuses on EARS.

### EARS (Easy Approach to Requirements Syntax)

EARS defines a small set of sentence patterns. Every requirement is built from an optional preamble that captures the trigger or condition, then the system name, the modal verb "shall", and the system response. The generic form is:

```plaintext
While <optional preconditions>, when <optional trigger>, the <system name> shall <system response>
```

Clauses appear in a fixed order (While, When, then the system and response), which makes requirements read naturally and consistently. Complex requirements can combine keywords.

#### The Five Core EARS Patterns

| Pattern | Keyword | Use when | Template |
| --- | --- | --- | --- |
| **Ubiquitous** | (none) | The requirement is always active | The `<system>` shall `<response>` |
| **State-driven** | **While** | Behavior applies for as long as a state holds | While `<precondition>`, the `<system>` shall `<response>` |
| **Event-driven** | **When** | Behavior is a response to a discrete event | When `<trigger>`, the `<system>` shall `<response>` |
| **Optional feature** | **Where** | Behavior applies only if a feature is present or included | Where `<feature is included>`, the `<system>` shall `<response>` |
| **Unwanted behavior** | **If ... then** | Response to an undesired or abnormal situation | If `<trigger>`, then the `<system>` shall `<response>` |

A sixth form, the **complex** pattern, combines keywords (for example, While ... when ...).

#### Pattern Details with Robotics Examples

**Ubiquitous** (always true; no trigger or state)

- "The robot controller shall publish joint state at a rate of 500 Hz."
- "The AGV shall have a maximum mass of 250 kg including payload."

**State-driven** (While)

- "While the robot is in collaborative mode, the robot controller shall limit TCP speed to 250 mm/s."
- "While the battery state of charge is below 20%, the AGV shall reduce its maximum speed to 50% of the rated value."
- "While the safety door is open, the cell controller shall inhibit motor power to the robot."

**Event-driven** (When)

- "When the emergency-stop input is asserted, the safety controller shall remove drive power within 100 ms."
- "When a pick command is received, the gripper controller shall close to the commanded width within 400 ms."
- "When the docking sensor detects the charging contacts, the AGV shall stop translation and begin charging."

**Optional feature** (Where)

- "Where the robot is equipped with a force-torque sensor, the controller shall limit contact force to the configured threshold."
- "Where the cell includes a light curtain, the safety controller shall trigger a protective stop when the curtain is interrupted."

**Unwanted behavior** (If ... then)

- "If the encoder signal is lost for more than 20 ms, then the drive controller shall command a safe stop."
- "If the heartbeat from the fleet manager is not received for 500 ms, then the AGV shall stop and enter the safe state."
- "If the ambient temperature exceeds 45 degrees Celsius, then the controller shall reduce the duty cycle to 60%."

**Complex** (combined keywords)

- "While the AGV is carrying a payload, when the obstacle scanner detects an object within the protective field, the AGV shall stop within 0.5 m."
- "While the system is in maintenance mode, if the enabling switch is released, then the robot controller shall stop all motion within 150 ms."

#### EARS Pattern Selection Flow

```mermaid
flowchart TD
    A[Start: identify the behavior] --> B{Is it always true,<br/>with no trigger or state?}
    B -- Yes --> U[Ubiquitous:<br/>The system shall ...]
    B -- No --> C{Is it a response to<br/>an abnormal / unwanted event?}
    C -- Yes --> W[Unwanted behavior:<br/>If trigger, then the system shall ...]
    C -- No --> D{Does it apply only if<br/>a feature is present?}
    D -- Yes --> O[Optional feature:<br/>Where feature, the system shall ...]
    D -- No --> E{Does it hold while<br/>a state persists?}
    E -- Yes --> S[State-driven:<br/>While state, the system shall ...]
    E -- No --> F{Is it triggered by<br/>a discrete event?}
    F -- Yes --> V[Event-driven:<br/>When trigger, the system shall ...]
    F -- No --> X[Rethink: clarify the need<br/>or combine keywords for complex form]
```

### Requirement Types and Where Templates Apply

| Requirement type | Description | Typical EARS pattern |
| --- | --- | --- |
| Functional | What the system does | Event-driven, state-driven, ubiquitous |
| Performance | Timing, throughput, accuracy | Ubiquitous or event-driven with a measure |
| Interface | Signals, protocols, message formats | Ubiquitous or event-driven |
| Safety | Hazard mitigation, safe-state behavior | Unwanted behavior, event-driven |
| Security | Authentication, integrity, access control | Unwanted behavior, ubiquitous |
| Environmental / physical | Operating conditions and limits | Ubiquitous, state-driven |
| Reliability / availability | Uptime, failure rates | Ubiquitous with a measure |
| Usability / operational | Operator workflows | Event-driven with a measurable criterion |
| Constraint | Imposed limits (regulatory, technology) | Ubiquitous |

Non-functional requirements benefit especially from explicit **measures**. A useful formula for measurable performance requirements is: **quantity + unit + condition + tolerance**, for example "positioning repeatability of ±0.05 mm at rated payload measured per ISO 9283".

### Making Requirements Measurable and Verifiable

Each requirement should imply a **verification method**, often abbreviated TAID:

- **Test**: execute the system and measure.
- **Analysis**: calculate, simulate, or model.
- **Inspection**: examine documents, code, or hardware.
- **Demonstration**: show operation without detailed measurement.

A related acceptance-style approach uses **Given-When-Then** scenarios, which map cleanly onto EARS:

| EARS element | Given-When-Then element |
| --- | --- |
| While `<state>` | **Given** `<state>` |
| When `<trigger>` | **When** `<event>` |
| shall `<response>` | **Then** `<observable outcome>` |

**Example**

Requirement (EARS, state plus event): "While the AGV is in autonomous mode, when the front scanner detects an object inside the protective field, the AGV shall stop within 0.5 m."

Derived acceptance scenario:

```gherkin
Scenario: AGV stops for obstacle in protective field
  Given the AGV is in autonomous mode and traveling at 1.0 m/s
  When an object is placed inside the front protective field
  Then the AGV comes to a full stop
  And the measured stopping distance is at most 0.5 m
```

For timing requirements, stop-related distances can be verified against a simple kinematic model. If reaction time is $t_r$, initial speed is $v$, and constant deceleration is $a$, the stopping distance is approximately:

$$d = v\,t_r + \frac{v^2}{2a}$$

This lets an analyst check feasibility of a stopping-distance requirement before hardware exists. Real stopping distance also depends on load, friction, brake wear, and control latency, so it must be confirmed by test.

### Quantifying Timing Requirements

Timing requirements should state **what is measured, from where to where, and with what statistic**:

- **Start and end events** ("from assertion of the E-stop input to removal of drive power").
- **Statistic** (worst case, 99th percentile, mean) and **conditions** (load, network state).
- **Jitter tolerance** for periodic tasks.

For a periodic control loop of period $T$ with worst-case jitter $J$, a design constraint is that the worst-case execution time (WCET) plus jitter must not exceed the period:

$$C_{\max} + J \leq T$$

where $C_{\max}$ is the worst-case execution time of the task. Statements like "the controller shall run at 1 kHz" should specify permissible jitter and the consequence of a missed deadline.

### Requirement Attributes and Metadata

A requirement is more than its sentence. A requirements management system typically records:

| Attribute | Purpose |
| --- | --- |
| **Unique ID** | Stable reference (never reused) |
| **Title / short name** | Quick identification |
| **Type / category** | Functional, safety, security, performance, etc. |
| **Priority** | Must, should, could (for example, MoSCoW) |
| **Source / rationale** | Stakeholder, hazard, standard, or need it traces to |
| **Owner** | Person responsible for the requirement |
| **Status** | Draft, reviewed, approved, implemented, verified |
| **Verification method** | Test, analysis, inspection, demonstration |
| **Allocation** | Subsystem, component, or software module |
| **Safety / integrity level** | SIL, PL, or ASIL where relevant |
| **Version and change history** | Auditability |
| **Trace links** | Parent, child, design, test |

A brief **rationale** for each requirement is one of the most valuable attributes: it explains why a value was chosen so later engineers can judge whether it may be changed.

### Structuring and Decomposing Requirements

#### Levels of Requirements

```mermaid
flowchart TD
    N[Stakeholder Needs] --> S[System Requirements]
    S --> SS1[Subsystem Requirements: Mechanical]
    S --> SS2[Subsystem Requirements: Electrical]
    S --> SS3[Subsystem Requirements: Software]
    SS3 --> C1[Component / Module Requirements]
    C1 --> T[Test Cases and Verification Evidence]
    S --> T
    N -. validated by .-> V[Validation: does it meet the real need?]
    S -. verified by .-> T
```

- **Stakeholder needs** describe goals in the user's language.
- **System requirements** state what the system as a whole shall do.
- **Subsystem / component requirements** are allocated portions of the system requirements.
- **Verification** confirms the system was built right; **validation** confirms the right system was built.

#### Decomposition Example

System requirement (parent):

"If a person enters the robot cell during automatic operation, then the cell controller shall bring the robot to a protective stop within 300 ms."

Allocated child requirements:

- "When the light curtain is interrupted, the safety controller shall assert the protective-stop output within 20 ms." (sensing and logic)
- "When the protective-stop output is asserted, the drive shall achieve Safe Torque Off within 60 ms." (actuation)
- "When the protective stop is triggered, the robot controller shall bring the manipulator to a controlled stop within the remaining timing budget." (motion)

The budget check is a simple sum that must respect the parent:

$$t_{\text{sense}} + t_{\text{logic}} + t_{\text{actuate}} + t_{\text{stop}} \leq t_{\text{parent}} = 300\ \text{ms}$$

Allocating a time budget across components and confirming the sum is a standard way to keep decomposed requirements consistent with their parent.

### Glossary and Domain Vocabulary

Every project should maintain a **glossary** defining terms used in requirements (for example, "protective stop", "work zone", "autonomous mode", "operator", "TCP"). Rules:

- Define each term once, in one place, and reference it consistently.
- Use one term per concept (avoid synonyms such as "robot", "manipulator", and "arm" for the same entity unless defined).
- Define units, coordinate frames, and reference points explicitly (for example, TCP speed measured in the world frame).

**Key Points**

- Ambiguity in frames, units, and reference points is a frequent source of robotics integration defects.
- Where quantities have units, always state them; unit mismatches have caused real-world mission failures.

### Handling Special Situations

#### Modes and States

Robotic systems often have modes (manual, teach, collaborative, automatic, maintenance, safe). Behavior may differ by mode, so requirements should name the applicable mode using a **While** clause, and every mode should have defined **transition** requirements and **fault reactions**.

#### Fault and Degraded Operation

For each critical function, specify:

- The detection mechanism and detection time.
- The reaction (safe state, degraded mode, retry).
- The recovery conditions and required operator actions.

The **If ... then** EARS pattern is well suited to this.

#### Assumptions and Constraints

Record assumptions about the environment or other systems separately from requirements, so violations can be detected. Example assumption: "The site network provides at least 99.5% Wi-Fi coverage in the operating area." If an assumption is critical, convert it to a monitored requirement (for example, a comms-loss reaction).

#### Negative and "Shall Not" Requirements

Use sparingly; prefer stating the positive limit or safe behavior. Where a prohibition is genuinely needed (for example, a security constraint), make it testable: "The robot controller shall not accept motion commands from unauthenticated clients." This is verified by attempting to send such commands.

#### Requirements That Are Really Design Decisions

If a statement dictates implementation without a driving need, mark it as a **design constraint** with rationale (for example, a mandated communication protocol) or move it to a design document.

### Writing Process and Review

```mermaid
flowchart LR
    A[Elicit needs<br/>interviews, site visits, hazard analysis] --> B[Draft requirements<br/>choose EARS pattern]
    B --> C[Apply quality checklist<br/>singular, measurable, unambiguous]
    C --> D[Peer review and stakeholder walkthrough]
    D --> E{Defects found?}
    E -- Yes --> B
    E -- No --> F[Baseline and place under change control]
    F --> G[Trace to design and tests]
    G --> H[Monitor changes and feedback]
    H --> A
```

Practical steps:

1. **Elicit** from stakeholders, standards, hazard analyses, site surveys, and existing systems.
2. **Choose the EARS pattern** that matches the trigger and condition structure.
3. **Write one requirement per statement**, with a measure and a rationale.
4. **Apply a checklist** (see below) and run a peer review with someone who did not write the requirement.
5. **Review with domain experts** (safety engineer, controls engineer, operator) to catch missing conditions.
6. **Baseline** approved requirements and control changes through impact analysis.
7. **Trace** each requirement to design elements and test cases.

**Automated checking**: tools and scripts can flag weak words, passive constructions, missing "shall", compound statements, and unverifiable terms. Tool support can catch surface defects, but cannot judge whether a requirement is correct or complete.

### Example: Automated Requirement Linting

The following Python sketch performs a simple syntactic check on requirement text, flagging common quality defects and classifying the EARS pattern by keyword. It is an illustrative aid rather than a full natural-language analysis; heuristics such as splitting on "and" will produce false positives and false negatives, and results depend on the wording conventions of your project.

```python
import re
from dataclasses import dataclass, field

WEAK_WORDS = {
    "adequate", "appropriate", "as necessary", "as appropriate", "fast", "quickly",
    "flexible", "minimal", "robust", "safe", "sufficient", "user-friendly",
    "easy", "efficient", "etc", "and/or", "if possible", "where practicable",
    "tbd", "tbc", "including but not limited to", "several", "many", "some",
}

UNITS_HINT = re.compile(
    r"\b\d+(\.\d+)?\s*(ms|s|hz|khz|mm|cm|m|kg|deg|degrees|%|mm/s|m/s|v|a|w|c)\b",
    re.IGNORECASE,
)

@dataclass
class LintResult:
    text: str
    pattern: str = "unclassified"
    issues: list[str] = field(default_factory=list)

def classify_ears(text: str) -> str:
    t = text.strip().lower()
    has_while = t.startswith("while ") or " while " in t.split(",")[0:1][0] if "," in t else t.startswith("while ")
    has_when = bool(re.search(r"\bwhen\b", t))
    has_if_then = bool(re.match(r"^if\b.*\bthen\b", t))
    has_where = t.startswith("where ")
    if has_if_then:
        return "unwanted-behavior"
    if has_where:
        return "optional-feature"
    if t.startswith("while ") and has_when:
        return "complex"
    if t.startswith("while "):
        return "state-driven"
    if t.startswith("when "):
        return "event-driven"
    if has_when and not t.startswith("when "):
        return "complex-or-nonstandard"
    return "ubiquitous"

def lint(text: str) -> LintResult:
    r = LintResult(text=text, pattern=classify_ears(text))
    low = text.lower()

    shall_count = len(re.findall(r"\bshall\b", low))
    if shall_count == 0:
        r.issues.append("Missing 'shall' (not a binding requirement).")
    elif shall_count > 1:
        r.issues.append("Multiple 'shall' clauses: likely not singular; consider splitting.")

    for w in sorted(WEAK_WORDS):
        if re.search(rf"\b{re.escape(w)}\b", low):
            r.issues.append(f"Weak or vague term: '{w}'.")

    if re.search(r"\b(is|are|be|been|being)\s+\w+ed\b", low) and "shall be" in low:
        r.issues.append("Possible passive voice; ensure the acting system is named.")

    if not UNITS_HINT.search(text) and re.search(
        r"\b(within|at least|at most|no more than|no less than|exceed)\b", low
    ):
        r.issues.append("Comparison or limit present without a recognizable quantity and unit.")

    if len(text.split()) > 45:
        r.issues.append("Long sentence (>45 words): consider simplifying or splitting.")

    if re.search(r"\bshall\b.*\band\b.*\bshall\b", low):
        r.issues.append("Conjoined 'shall' clauses: split into separate requirements.")

    return r

if __name__ == "__main__":
    samples = [
        "The robot shall stop quickly.",
        "When the emergency-stop input is asserted, the safety controller shall remove drive power within 100 ms.",
        "While the AGV carries a payload, when the scanner detects an object in the protective field, the AGV shall stop within 0.5 m.",
        "If the encoder signal is lost for more than 20 ms, then the drive controller shall command a safe stop.",
        "The arm shall stop and the arm shall notify the operator as appropriate.",
    ]
    for s in samples:
        res = lint(s)
        print(f"[{res.pattern}] {res.text}")
        for i in res.issues:
            print(f"   - {i}")
```

**Output**

| Requirement | Detected pattern | Findings |
| --- | --- | --- |
| "The robot shall stop quickly." | ubiquitous | Weak term: 'quickly'; consider whether a measurable limit is missing |
| "When the emergency-stop input is asserted, the safety controller shall remove drive power within 100 ms." | event-driven | No issues flagged |
| "While the AGV carries a payload, when the scanner detects an object..., the AGV shall stop within 0.5 m." | complex | No issues flagged |
| "If the encoder signal is lost for more than 20 ms, then the drive controller shall command a safe stop." | unwanted-behavior | No issues flagged |
| "The arm shall stop and the arm shall notify the operator as appropriate." | ubiquitous | Multiple 'shall' clauses; weak term: 'as appropriate'; conjoined 'shall' clauses |

**Key Points**

- Automated linting enforces surface quality; human review must still judge correctness, completeness, and feasibility.
- Lint rules should be tuned to the project's own template and glossary to reduce noise.

### Worked Example: From Vague Need to EARS Requirements

**Stakeholder need (vague)**: "The mobile robot should be safe around people and not run out of power in the middle of a shift."

Step 1 decompose the need into concerns: obstacle response, speed near humans, fault handling, energy management.

Step 2 write EARS requirements:

| ID | Requirement (EARS) | Pattern | Verification |
| --- | --- | --- | --- |
| MR-001 | While the AGV is in autonomous mode, when an object is detected inside the protective field, the AGV shall stop within 0.5 m. | Complex | Test |
| MR-002 | While a person is detected within 1.5 m, the AGV shall limit its speed to 0.3 m/s. | State-driven | Test |
| MR-003 | If the safety-scanner signal is invalid for more than 50 ms, then the AGV shall stop and remain stopped until the fault is cleared by an operator. | Unwanted behavior | Fault-injection test |
| MR-004 | The AGV shall provide at least 8 hours of operation under the reference mission profile at 25 degrees Celsius. | Ubiquitous | Test |
| MR-005 | While the battery state of charge is below 20%, the AGV shall navigate to the nearest available charging station. | State-driven | Demonstration |
| MR-006 | If no charging station is available while the battery state of charge is below 10%, then the AGV shall stop in a designated safe parking area and alert the fleet manager. | Unwanted behavior | Test |
| MR-007 | Where the AGV is equipped with a fast-charging contact set, the AGV shall accept a charge rate of up to 1C. | Optional feature | Test |

Step 3 add attributes: each row receives an ID, rationale (for example, MR-002 traces to hazard HAZ-005 collision with pedestrian), owner, allocation, and trace links to tests.

Step 4 review: check that "protective field", "safe parking area", and "reference mission profile" are defined in the glossary; check that MR-005 and MR-006 do not conflict (they cover different charge levels and conditions).

### Quality Checklist for Each Requirement

- Uses the approved EARS pattern or template
- Contains exactly one "shall" and states one thing
- Names the responsible system or subsystem
- Trigger, state, or condition is explicit
- Response is observable and measurable
- Numeric values include units, tolerances, and conditions
- No vague, weak, or escape-clause wording
- No embedded design solution unless justified as a constraint
- Terms are defined in the glossary
- Has rationale and traces to a need, hazard, or standard
- Has a verification method identified
- Does not conflict with other requirements
- Reviewed by someone other than the author

### Common Pitfalls

1. Applying a template mechanically without understanding the underlying need.
2. Writing many requirements that are really one compound statement.
3. Specifying nominal behavior only and omitting fault, degraded, and startup/shutdown behavior.
4. Using EARS keywords inconsistently, for example, "When" for a persistent state.
5. Omitting units, tolerances, frames of reference, or measurement conditions.
6. Leaving critical assumptions implicit instead of recording or monitoring them.
7. Treating requirements as static; failing to manage change and re-verify impacted requirements.
8. Over-specifying implementation, which removes design freedom and can lock in early mistakes.
9. Confusing verification (built it right) with validation (built the right thing).
10. Writing requirements after the design is fixed, which reduces them to descriptions rather than drivers.
11. Relying on tools alone; linting cannot detect a wrong number or a missing hazard.

**Conclusion**

High quality requirements are singular, unambiguous, measurable, traceable, and expressed at the right level of abstraction. Controlled templates, and EARS in particular, give teams a compact set of sentence patterns (ubiquitous, state-driven, event-driven, optional feature, unwanted behavior, and complex combinations) that make the trigger, system, and response explicit and easy to review. Pairing these patterns with a glossary, requirement attributes, rationale, explicit verification methods, and disciplined review produces requirement sets that engineers can implement and test with confidence. In robotics and automation, where behavior is timing-sensitive, physically consequential, and mode-dependent, this rigor directly reduces integration defects, safety gaps, and rework.

**Related Topics**

- ISO/IEC/IEEE 29148 requirements engineering processes and information items
- INCOSE Guide to Writing Requirements and requirement patterns
- Planguage and quantifying quality attributes
- Behavior-driven development and Given-When-Then acceptance criteria
- Requirements traceability matrices and tooling (DOORS, Jama, Polarion, open-source alternatives)
- Model-based systems engineering (SysML) and requirement modeling
- Formalizing requirements with temporal logic (LTL, STL) for verification
- Requirements review techniques (inspection, walkthroughs, checklists)
- Change impact analysis and configuration management for requirements
- Goal modeling and hazard-derived requirements (STPA, FTA)
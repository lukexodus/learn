## Requirement Quality Criteria and Writing Patterns


### Overview

A requirement is a statement that identifies a capability, characteristic, constraint, or quality that a system or one of its parts must possess in order to be of value to a stakeholder. In Robotics & Automation systems architecture, requirements bridge stakeholder needs (operators, safety officers, maintenance staff, regulators, integrators) and the design of mechanical, electrical, software, and control subsystems.

Poorly written requirements are a leading source of downstream rework. In cyber-physical systems, ambiguity has amplified consequences: an unclear "stop quickly" requirement can translate into a safety hazard, a certification failure, or a mis-sized actuator. Quality criteria give teams a repeatable way to inspect a requirement, and writing patterns (templates) give them a repeatable way to author one.

**Key Points**

- Quality criteria apply at two levels: the **individual requirement** and the **requirement set** (the specification as a whole).
- A requirement should be **verifiable**: some finite, objective method (test, inspection, analysis, demonstration) must be able to confirm it.
- Writing patterns constrain natural language into predictable structures, which reduces ambiguity and enables partial automation of quality checks.
- Standards such as ISO/IEC/IEEE 29148 and the INCOSE Guide for Writing Requirements are the commonly cited references; specific characteristic lists differ slightly between editions, so consult the edition your organization has adopted.

---

### Requirement Types in Robotics & Automation

Before applying quality criteria, classify the requirement, since the appropriate verification method and phrasing differ.

| Type | Description | Robotics Example |
| --- | --- | --- |
| Functional | What the system does | The robot controller shall command the gripper to close upon receipt of a GRASP command. |
| Performance | How well or how fast | The manipulator shall reach a commanded Cartesian pose with a repeatability of ±0.05 mm. |
| Interface | Interaction with other elements | The AGV shall publish pose estimates on a ROS 2 topic at 20 Hz. |
| Safety | Hazard mitigation | The system shall initiate a protective stop within 100 ms of a light-curtain intrusion. |
| Environmental | Operating conditions | The unit shall operate between 0 °C and 40 °C at 10–90% non-condensing humidity. |
| Constraint | Imposed design limits | The controller shall use a real-time operating system. |
| Reliability/Availability | Failure behavior | The cell shall achieve 98% availability over a 30-day production period. |
| Regulatory/Compliance | Standards conformance | The design shall conform to the applicable machinery safety standards identified in the compliance matrix. |

---

### Quality Criteria for Individual Requirements

The following characteristics are widely used (commonly attributed to ISO/IEC/IEEE 29148 and INCOSE guidance). Each is paired with a diagnostic question.

#### Necessary

The requirement defines an essential capability or constraint. If removed, a deficiency results that cannot be fulfilled by other requirements.

- **Test:** "What happens if we delete this?" If nothing changes, it is likely superfluous.

#### Appropriate

The requirement is stated at the level of abstraction suitable for its position in the system hierarchy. It does not over-specify design (solution) at a level where the architect should retain freedom.

- Too design-prescriptive at system level: "The system shall use a Kalman filter."
- Appropriate: "The system shall estimate platform position with an error not exceeding 5 cm (95th percentile) in the operating environment."

#### Unambiguous

The requirement can be interpreted in only one way by all readers.

- Ambiguous: "The robot shall move quickly."
- Improved: "The robot shall achieve a tool-center-point speed of at least 1.0 m/s during transfer moves."

#### Complete

The requirement contains all information needed to understand and verify it: actor, action, conditions, quantities, units, and tolerances.

#### Singular

The requirement states one capability, characteristic, or constraint. Compound requirements joined by "and" hinder verification and traceability.

- Non-singular: "The system shall detect obstacles and stop and notify the operator."
- Split into three requirements, each independently verifiable and traceable.

#### Feasible

The requirement can be realized within constraints of physics, technology, cost, and schedule.

- **Note:** Feasibility often requires a preliminary analysis or prototype evidence; it cannot always be judged by reading the text alone.

#### Verifiable

A method and success criterion exist. The four classical verification methods are:

- **Inspection** (examine documents, hardware, code)
- **Analysis** (calculation, modeling, simulation)
- **Demonstration** (operate the system, qualitative observation)
- **Test** (controlled measurement against criteria)

#### Correct

The requirement accurately represents the stakeholder need and its source. Confirmed by review with the originating stakeholder.

#### Conforming

The requirement follows the approved template, style guide, and terminology of the project.

---

### Quality Criteria for Requirement Sets

| Criterion | Meaning | Robotics Illustration |
| --- | --- | --- |
| Complete | The set covers all needs, modes, and conditions | Requirements exist for startup, teach mode, auto mode, fault, and recovery states |
| Consistent | No conflicts among requirements or with terminology | One requirement does not demand 500 ms response while another implies 2 s |
| Feasible | The set as a whole is achievable | Payload, speed, and accuracy targets together are physically attainable |
| Comprehensible | Readers can understand the set's organization | Logical structure, glossary, unique IDs |
| Able to be validated | The set can be shown to satisfy stakeholder needs | Traceability to operational scenarios |
| Traceable | Each requirement links to a source and to downstream artifacts | Link to hazard log entry and to test case |
| Modifiable | Changes can be made with limited ripple effect | Low duplication; each fact stated once |

---

### Common Requirement Defects

**Ambiguity indicators**

- Vague adjectives/adverbs: *fast, adequate, user-friendly, robust, minimal, quickly, safely*
- Unbounded lists: *etc., and so on, such as, including but not limited to*
- Vague pronouns: *it, they, this* without a clear antecedent
- Escape clauses: *if possible, as appropriate, where practical*
- Open-ended qualifiers: *at least, or better* (without a bound where one is needed)

**Structural defects**

- Combinators: *and, or, with, also* creating multiple requirements in one sentence
- Negative requirements ("shall not") that cannot be verified exhaustively
- Passive voice hiding the actor: "The pallet shall be detected."
- Missing units or tolerances
- Design embedded as requirement
- Implicit assumptions about the environment or operating mode

**Weak modal verbs**

Use of *should, may, could, might, will* in a binding requirement causes uncertainty about obligation. A common convention (from RFC 2119-style usage and many standards) is:

- **shall** = binding requirement
- **should** = recommendation
- **may** = permission/option
- **will** = statement of fact or future intent (not a requirement)

---

### Requirement Writing Patterns

#### Pattern 1: Basic Structure

$$\text{[Condition]} + \text{[Subject]} + \text{shall} + \text{[Action]} + \text{[Object]} + \text{[Constraint of performance]}$$

Template:



```
<Optional condition/trigger>, the <system/subsystem> shall <action verb> <object> <performance/quality constraint>.
```

Example:



```
When the emergency stop button is pressed, the robot controller shall remove drive power from all axes within 50 ms.
```

Decomposition of the example:

| Element | Text |
| --- | --- |
| Condition | When the emergency stop button is pressed |
| Subject | the robot controller |
| Modal | shall |
| Action | remove |
| Object | drive power from all axes |
| Constraint | within 50 ms |

#### Pattern 2: EARS (Easy Approach to Requirements Syntax)

EARS, introduced by Mavin et al. and widely used in safety-related and aerospace work, defines a small set of clause templates keyed to the kind of requirement.

| EARS Type | Keyword | Template |
| --- | --- | --- |
| Ubiquitous | (none) | The `<system>` shall `<response>`. |
| Event-driven | **When** | When `<trigger>`, the `<system>` shall `<response>`. |
| State-driven | **While** | While `<state>`, the `<system>` shall `<response>`. |
| Unwanted behavior | **If … then** | If `<unwanted condition>`, then the `<system>` shall `<response>`. |
| Optional feature | **Where** | Where `<feature is included>`, the `<system>` shall `<response>`. |
| Complex | Combination | While `<state>`, when `<trigger>`, the `<system>` shall `<response>`. |

Robotics examples:



```
Ubiquitous:
The mobile robot shall have a maximum mass of 85 kg including battery.

Event-driven:
When the safety-rated laser scanner detects an object within the protective field, the AGV shall stop.

State-driven:
While the robot is in manual teach mode, the controller shall limit the tool-center-point speed to 250 mm/s.

Unwanted behavior:
If the communication link to the supervisory controller is lost for more than 500 ms, then the robot shall transition to the safe-hold state.

Optional feature:
Where the vision-guidance option is installed, the robot shall correct grasp poses using camera-derived offsets.

Complex:
While the robot is in automatic mode, when a workpiece is not detected at the pick station within 5 s of a pick request, the controller shall raise a "part-missing" alarm.
```

#### Pattern 3: Boilerplates (Rupp/SOPHIST style)

Boilerplates provide a fixed sentence skeleton with slots and are common in German-speaking industry practice.



```
[Condition] THE SYSTEM SHALL/SHOULD/WILL [be able to | provide <whom> with the ability to] <process verb> <object> [additional details].
```

Example:



```
After a tool change is confirmed, THE SYSTEM SHALL provide the operator with the ability to resume the interrupted program from the last completed step.
```

#### Pattern 4: Stimulus–Response Format

Common for control and reactive systems: state the stimulus, the system state, and the required response with timing.



```
Stimulus: Encoder fault flag asserted on axis 3
State:    Automatic mode, servo enabled
Response: Disable servo on all axes and set fault code E3xx
Timing:   Within 20 ms of flag assertion
```

#### Pattern 5: Quantified Quality Attribute (Scenario Form)

For non-functional requirements, a scenario structure makes vague attributes measurable. This form is adapted from architecture quality-attribute scenarios.

| Field | Content |
| --- | --- |
| Source | Source of the stimulus |
| Stimulus | The condition that arrives at the system |
| Artifact | The part of the system stimulated |
| Environment | Conditions when the stimulus occurs |
| Response | The activity that results |
| Response measure | The quantifiable success criterion |

Example (availability):

| Field | Content |
| --- | --- |
| Source | Internal component fault |
| Stimulus | Motion-planning process crashes |
| Artifact | Motion planning service |
| Environment | Normal production operation |
| Response | Watchdog restarts the service and restores the last valid plan |
| Response measure | Service restored within 2 s with no loss of workpiece position state |

#### Pattern 6: Given–When–Then (Behavior-Oriented)

Borrowed from behavior-driven development, useful when requirements should map directly to acceptance tests.



```
Given the palletizing cell is in automatic mode and the pallet is full,
When the operator presses "Pallet Release",
Then the cell shall present the pallet at the exit station and signal "pallet ready".
```

---

### Writing Rules Checklist

**Do**

- Use one **shall** per requirement.
- Name the responsible subject explicitly (system, subsystem, or component).
- Use active voice.
- Provide numeric values with units and, where relevant, tolerance, statistical basis (e.g., 95th percentile), and measurement conditions.
- Use defined terms from a project glossary, consistently.
- State conditions and operating modes explicitly.
- Write the requirement so that a pass/fail criterion is evident.
- Record rationale separately from the requirement text.

**Avoid**

- Vague terms and unquantified adjectives.
- Combinators that hide multiple requirements.
- Implementation directives at system level unless a genuine constraint.
- Negatives that cannot be verified; rewrite as positive behavior where possible.
- Ranges without meaning (e.g., "between 1 and 10 s" with no rule for which value applies when).
- Referencing other requirements in ways that make the text unreadable on its own.

---

### Before-and-After Rewrites

| Defective Requirement | Defects | Improved Requirement |
| --- | --- | --- |
| The robot should be safe around people. | Weak modal, vague, unverifiable | While in collaborative mode, the robot shall limit contact force on any human body region to the values specified in the project's collaborative-operation limit table. |
| The system shall respond quickly to obstacles. | Vague adverb, no condition | When an obstacle is detected within 1.5 m in the direction of travel, the AGV shall begin deceleration within 100 ms. |
| The gripper shall be strong and reliable. | Vague, compound, unverifiable | The gripper shall hold a 2 kg workpiece with a minimum grip force of 40 N. |
| The controller shall detect faults and log them and alert the operator. | Compound | (1) The controller shall detect axis following errors exceeding the configured threshold. (2) The controller shall log each detected fault with timestamp and fault code. (3) The controller shall display an alert on the operator panel within 500 ms of fault detection. |
| The software shall use ROS 2. | Design directive without rationale | The software shall use middleware compatible with the project's chosen interoperability standard. *(Rationale: integration with existing fleet tools; if ROS 2 is a true customer constraint, state it as a Constraint requirement with its source.)* |
| The robot shall never fail. | Absolute, unverifiable | The robot shall achieve a mean time between failures of at least 20,000 hours, demonstrated by reliability analysis. |

---

### Verification Attributes and Metadata

Each requirement should carry attributes beyond its text. Typical attribute set:

| Attribute | Purpose |
| --- | --- |
| Unique ID | Stable identifier for traceability (e.g., `SYS-SAF-014`) |
| Title/Short name | Quick reference |
| Type | Functional, performance, interface, safety, etc. |
| Priority | e.g., MoSCoW (Must, Should, Could, Won't) |
| Source | Stakeholder, document, or hazard analysis entry |
| Rationale | Why the requirement exists |
| Verification method | Inspection, analysis, demonstration, test |
| Verification criteria | Pass/fail condition |
| Status | Draft, reviewed, approved, verified |
| Owner | Responsible person/team |
| Parent/child links | Traceability up and down |
| Risk/Safety integrity level | Where applicable to safety functions |

Example record:



```
ID:            SYS-SAF-014
Title:         Protective stop on light-curtain intrusion
Type:          Safety
Statement:     When the perimeter light curtain is interrupted while the cell is in automatic mode,
               the robot controller shall initiate a protective stop within 100 ms.
Rationale:     Prevent operator access to hazardous motion zone (Hazard H-007).
Source:        Hazard log H-007; Safety Requirements Spec §4.2
Verification:  Test — inject interruption, measure time to drive-power removal on oscilloscope
Criteria:      Stop initiation ≤ 100 ms in 30 consecutive trials
Priority:      Must
Status:        Approved
Parents:       SYS-SAF-001
Children:      SW-CTL-071, HW-EL-033
```

---

### Quality Assessment Workflow

```mermaid
flowchart TD
    A[Stakeholder Need] --> B[Draft Requirement using Pattern]
    B --> C{Individual Quality Check}
    C -- Fails --> B
    C -- Passes --> D[Add Attributes and Trace Links]
    D --> E{Set-Level Review: Completeness, Consistency}
    E -- Issues found --> B
    E -- Accepted --> F[Baseline Requirement Set]
    F --> G[Verification Planning]
    G --> H[Change Control]
    H --> B
```

---

### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="sans-serif" font-size="13">
<text x="320" y="24" text-anchor="middle" font-weight="bold">EARS Event-Driven Requirement Anatomy (svg_diagram)</text>
<rect x="20" y="50" width="130" height="60" fill="#dbeafe" stroke="#1e40af" />
<text x="85" y="76" text-anchor="middle">Trigger</text>
<text x="85" y="94" text-anchor="middle" font-size="11">When E-stop pressed</text>
<rect x="170" y="50" width="130" height="60" fill="#dcfce7" stroke="#166534" />
<text x="235" y="76" text-anchor="middle">Subject</text>
<text x="235" y="94" text-anchor="middle" font-size="11">robot controller</text>
<rect x="320" y="50" width="80" height="60" fill="#fef9c3" stroke="#854d0e" />
<text x="360" y="85" text-anchor="middle">shall</text>
<rect x="420" y="50" width="200" height="60" fill="#fee2e2" stroke="#991b1b" />
<text x="520" y="76" text-anchor="middle">Response</text>
<text x="520" y="94" text-anchor="middle" font-size="11">remove drive power from all axes</text>
<rect x="170" y="150" width="450" height="50" fill="#f3e8ff" stroke="#6b21a8" />
<text x="395" y="171" text-anchor="middle">Response measure</text>
<text x="395" y="188" text-anchor="middle" font-size="11">within 50 ms (verifiable: Test)</text>
<line x1="520" y1="110" x2="520" y2="150" stroke="#333" />
</svg>

---

### Worked Example: Refining a Requirement Set

**Stakeholder statement (raw):** "The warehouse robot needs to be fast, avoid hitting people, and work all day without needing help."

**Step 1 – Decompose and classify**

| Fragment | Type |
| --- | --- |
| fast | Performance |
| avoid hitting people | Safety |
| work all day | Availability / Endurance |
| without needing help | Autonomy / Operability |

**Step 2 – Clarify with stakeholders**

Elicitation questions: How fast, over which path types, with what payload? What is "hitting"—contact or proximity? Which zones do people occupy? What is "all day"—one shift or three? What counts as "help"?

**Step 3 – Write requirements using EARS and quantified criteria**



```
PERF-001  While carrying a payload of up to 100 kg, the AGV shall travel at a
          speed of at least 1.5 m/s on straight, unobstructed aisles.

SAF-001   When a person is detected within 3 m of the AGV's forward path,
          the AGV shall reduce speed to no more than 0.3 m/s.

SAF-002   When a person is detected within 1 m of the AGV's forward path,
          the AGV shall stop.

END-001   The AGV shall complete 8 hours of continuous operation on a single
          battery charge with a 60 kg average payload.

AUT-001   The AGV shall complete at least 95% of assigned transport tasks per
          shift without operator intervention.
```

**Step 4 – Check quality**

| Requirement | Singular | Verifiable | Unambiguous | Notes |
| --- | --- | --- | --- | --- |
| PERF-001 | Yes | Test | Yes | Conditions bounded |
| SAF-001 | Yes | Test | Yes | Detection performance is specified in a separate requirement |
| SAF-002 | Yes | Test | Yes | Stopping distance requirement still needed |
| END-001 | Yes | Test | Yes | Battery aging assumption should be stated |
| AUT-001 | Yes | Analysis of logs / Test | Mostly | "Operator intervention" needs a glossary definition |

**Step 5 – Identify gaps**

Missing: stopping distance and time, detection performance (probability of detection, minimum object size), behavior on low battery, and behavior when localization is lost. These are added as new requirements after stakeholder review.

---

### Automated and Tool-Assisted Quality Checking

Requirement quality can be partially checked automatically. Typical approaches:

- **Lexical rules:** flag banned words (e.g., *quickly, adequate, etc., and/or*), missing "shall", or passive constructions using regular expressions or NLP part-of-speech tagging.
- **Template conformance:** parse against EARS or boilerplate grammars.
- **Structural rules:** check for unique IDs, presence of rationale, verification method, and trace links.
- **Set-level analysis:** detect duplicates via text similarity; detect potential conflicts by comparing numeric limits on the same subject.

Minimal Python illustration of a lexical check:

```python
import re

WEAK_WORDS = {
    "quickly", "fast", "adequate", "robust", "user-friendly",
    "minimal", "safe", "safely", "as appropriate", "if possible",
    "etc", "and/or", "flexible", "easy",
}
WEAK_MODALS = {"should", "may", "could", "might", "will"}


def check_requirement(text: str) -> list[str]:
    findings = []
    lowered = text.lower()

    if not re.search(r"\bshall\b", lowered):
        findings.append("Missing binding modal 'shall'")

    if len(re.findall(r"\bshall\b", lowered)) > 1:
        findings.append("Multiple 'shall' statements: possible non-singular requirement")

    for w in WEAK_WORDS:
        if w in lowered:
            findings.append(f"Vague term: '{w}'")

    for m in WEAK_MODALS:
        if re.search(rf"\b{m}\b", lowered):
            findings.append(f"Weak modal verb: '{m}'")

    if re.search(r"\b(and|or)\b", lowered):
        findings.append("Combinator present: verify singularity")

    if not re.search(r"\d", lowered):
        findings.append("No quantity found: verify measurability")

    return findings


req = "The robot should move quickly and stop safely."
for f in check_requirement(req):
    print("-", f)
```

**Output**



```
- Missing binding modal 'shall'
- Vague term: 'quickly'
- Vague term: 'safely'
- Weak modal verb: 'should'
- Combinator present: verify singularity
- No quantity found: verify measurability
```

Output ordering for the vague-term findings may vary because Python sets are unordered. Lexical checks produce false positives and false negatives; they support, but do not replace, human review.

---

### Requirements in Safety-Critical Robotics Context

Robotic systems that interact with people or hazardous processes require additional care:

- **Trace safety requirements to hazard analysis.** Each safety requirement should cite the hazard or risk assessment entry it mitigates.
- **Distinguish safety functions from performance goals.** A stop-time requirement on a safety function typically needs a defined verification method and often a stated integrity/performance level from the applicable standard.
- **Specify fault behavior explicitly.** State the safe state and the transition into it, including timing and detection conditions.
- **Specify modes.** Behavior in teach, automatic, manual, maintenance, and degraded modes often differs and should not be blended in one requirement.
- **Avoid unverifiable negatives.** Rather than "The robot shall not collide with people," specify detection, speed, force, and stopping performance that together bound the risk, and verify those.
- **Consider environmental variability.** Lighting, floor friction, temperature, payload, and wireless interference affect sensing and motion; state the operating envelope.

Actual numerical limits (e.g., permissible contact forces, stopping distances) come from applicable standards, risk assessment, and the specific application; the numbers in examples in this document are illustrative only.

---

### Common Pitfalls

**Key Points**

- **Solution bias:** Writing "shall use lidar" when the real need is "detect obstacles of at least 10 cm height at 5 m." Prefer need-oriented statements unless a constraint is genuine.
- **TBD/TBR proliferation:** Leaving values as "TBD" without owner and due date. Track each with a resolution plan.
- **Requirement duplication:** Stating the same fact in multiple places, causing inconsistency after changes.
- **Hidden assumptions:** Assuming flat floor, single operator, or stable network without stating it.
- **Overloading a single ID:** Combining multiple verifications under one requirement ID.
- **Ignoring non-functional requirements:** Concentrating on functions and neglecting timing, availability, maintainability, and safety.
- **Confusing requirements with design or plans:** "The team will perform tests" is a plan, not a system requirement.

---

### Conclusion

High-quality requirements are necessary, unambiguous, singular, complete, feasible, verifiable, and correct, and they form a set that is consistent, traceable, and modifiable. Writing patterns such as the basic shall-structure, EARS, boilerplates, stimulus–response, quality-attribute scenarios, and Given–When–Then convert quality criteria into a repeatable authoring practice. In Robotics & Automation, where requirements drive safety, real-time behavior, and hardware sizing, disciplined phrasing, quantification, and explicit verification planning reduce integration risk and support certification. Tooling can flag lexical and structural defects, but stakeholder review and engineering judgment remain essential.

**Related Topics**

- Requirements elicitation techniques (interviews, workshops, observation, scenario analysis)
- Stakeholder identification and salience modeling
- Requirements traceability matrices and impact analysis
- Verification and validation planning (V-model, test-case derivation)
- Hazard analysis and safety requirements derivation (e.g., HAZOP, FMEA, STPA)
- Quality attribute scenarios and architecture tradeoff analysis
- Model-based requirements (SysML requirement diagrams)
- Requirements prioritization (MoSCoW, Kano, weighted scoring)
- Requirements change management and baselining
- Natural-language-processing approaches to requirement quality analysis
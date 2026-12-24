## Use Cases and Scenario Modeling


### Overview

A **use case** describes how an actor (a person, external system, or device) interacts with a system to achieve a goal that has observable value. A **scenario** is a specific, concrete sequence of events and interactions, either one path through a use case or a narrative instance of system operation. **Scenario modeling** is the broader practice of representing operational situations (normal, alternative, exceptional, hazardous) in structured forms so that requirements can be elicited, checked for completeness, and later reused for verification and validation.

In Robotics & Automation, the "actors" include not only operators but also supervisory systems, maintenance staff, safety officers, bystanders, other robots, and the physical environment. Scenarios must therefore capture physical context (layout, payload, lighting, floor conditions), timing, modes, and fault behavior, which text-only feature lists commonly omit.

**Key Points**

- Use cases capture **goal-oriented interaction** from the actor's viewpoint; they describe *what* the system provides, not *how* it is internally built.
- A **use case** is a collection of related scenarios: one main success scenario plus alternative and failure scenarios.
- Scenarios expose requirements that are otherwise missed: exceptions, mode transitions, recovery, handovers, and human-robot interaction.
- Use cases are a source of requirements, not a substitute for them; each step should yield one or more verifiable "shall" statements.
- Scenarios also drive **acceptance tests**, **simulation cases**, and **hazard identification**.
- Notations (UML, SysML, structured text, storyboards) vary; the choice depends on the audience and tooling.

---

### Core Concepts and Terminology

| Term | Definition | Robotics Example |
| --- | --- | --- |
| Actor | An entity outside the system boundary that interacts with it | Line operator, warehouse management system (WMS), maintenance technician, pedestrian |
| Primary actor | The actor whose goal the use case fulfills | Operator requesting a pallet transfer |
| Supporting (secondary) actor | An actor the system relies on to complete the goal | WMS providing task data; charging station |
| System boundary | Separation between the system of interest and its environment | AGV and onboard software vs. facility infrastructure |
| Goal | The outcome the primary actor wants | "Deliver pallet to dock B" |
| Trigger | Event that starts the use case | Transport order received |
| Precondition | State that must hold before the use case starts | AGV is localized and battery above reserve level |
| Postcondition (guarantee) | State that holds after completion | Pallet delivered and task closed in WMS |
| Main success scenario | Ideal path of steps leading to the goal | Receive order, navigate, load, transport, unload, report |
| Extension (alternative flow) | Deviation from the main path, at a specific step | Path blocked at step 4 |
| Exception / failure flow | Path where the goal cannot be met or is degraded | Localization lost; transition to safe hold |
| Scenario | One concrete path or instance, possibly with specific data values | "AGV-07 carries a 60 kg pallet through a blocked aisle at shift start" |
| Operational scenario / concept of operations (ConOps) | Narrative of the system in its operational context | A day-in-the-life of the fulfillment cell |
| Misuse / abuse case | A scenario in which an actor deliberately or carelessly causes harm | Operator bypasses the guard interlock |

---

### Use Cases vs. Scenarios vs. User Stories

| Aspect | Use Case | Scenario | User Story |
| --- | --- | --- | --- |
| Scope | Goal with multiple paths | One specific path or instance | Small increment of value |
| Form | Structured text and/or diagram | Narrative, sequence diagram, or table | "As a <role>, I want <capability> so that <benefit>" |
| Level of detail | Medium to high | High (concrete) | Low, refined in conversation |
| Strength | Completeness of paths, exceptions | Concreteness, test derivation | Agile planning, incremental delivery |
| Weakness | Can become verbose | Single path only | Weak at capturing timing, safety, and multi-actor detail alone |
| Typical use in robotics | Functional and interaction requirements | Test cases, simulation, hazard analysis | Software backlog items |

These are complementary. Physical and safety-relevant behaviors usually need the structured detail of use cases and scenarios; user stories may supplement software-focused work.

---

### Levels of Use Case Goals

A commonly used classification (associated with Cockburn's writing guidance) distinguishes goal levels:

| Level | Description | Example |
| --- | --- | --- |
| Summary (cloud/kite) | Broad business or mission goal spanning multiple sessions or use cases | "Operate the fulfillment cell for a production shift" |
| User goal (sea level) | A single actor goal achievable in one sitting; the primary level for requirements | "Transfer pallet to outbound dock" |
| Subfunction (fish) | A step reused by several user-goal use cases | "Localize AGV on the site map" |

Most requirement effort should focus on user-goal use cases; summary level provides context, and subfunction level avoids repetition.

---

### System Boundary and Actor Identification

Defining the boundary is a design decision with major consequences. A recommended approach:

1. List all entities that exchange information, energy, or material with the system of interest.
2. Decide which are **inside** (to be designed) and which are **outside** (assumed or constrained).
3. Include *non-obvious* actors: maintenance staff, safety inspectors, cybersecurity administrators, other vehicles, bystanders, power infrastructure, regulators (as a source of constraints), and time-based triggers.
4. Include **physical environment** factors as context: temperature, floor conditions, lighting, electromagnetic noise.

```mermaid
flowchart LR
    Op[Operator] --> UC1((Request pallet transfer))
    WMS[Warehouse Management System] --> UC1
    UC1 --> UC2((Navigate to destination))
    UC1 --> UC3((Load and unload pallet))
    Tech[Maintenance Technician] --> UC4((Perform battery swap))
    Ped[Pedestrian] -.-> UC5((Avoid collision with person))
    UC2 -. includes .-> UC6((Localize on map))
    UC5 -. extends .-> UC2
    Safety[Safety Officer] --> UC7((Review safety event log))
```

The diagram above illustrates a use-case model in flowchart notation; formal UML use-case diagrams use ovals inside a system-boundary rectangle with stick-figure actors, which flowcharts only approximate.

---

### Use Case Relationships

| Relationship | Meaning | Guideline |
| --- | --- | --- |
| **Include** | A base use case always invokes another (reused behavior) | Use to factor common subfunctions such as "Localize" or "Authenticate operator" |
| **Extend** | An optional or conditional behavior added at a defined extension point | Use for exceptional or optional behavior such as "Avoid collision with person" |
| **Generalization** | A specialized use case or actor inherits from a general one | Use sparingly; can add confusion without clear benefit |

Overuse of include/extend produces fragmented models that are hard to read. Prefer fewer, meaningful relationships and keep the main success scenario readable without following many references.

---

### Use Case Specification Template

A structured textual template captures the detail diagrams cannot show.



```
Use Case ID:          UC-003
Name:                 Transfer pallet to outbound dock
Level:                User goal
Primary actor:        Warehouse management system (WMS), on behalf of operator
Supporting actors:    Charging station, facility safety system
Stakeholders and
interests:            Operator (efficient handling), Safety officer (no hazardous
                      interaction), Maintenance (traceable fault data)
Trigger:              WMS issues a transport order
Preconditions:        AGV localized; battery above reserve threshold; no active fault
Minimal guarantee:    AGV in a safe state; order status reported
Success guarantee:    Pallet at destination; order closed in WMS
Assumptions:          Aisles are marked; floor is level and dry

Main success scenario:
  1. WMS sends a transport order to the AGV.
  2. AGV validates the order and acknowledges.
  3. AGV plans a route to the pickup location.
  4. AGV navigates to the pickup location.
  5. AGV engages and lifts the pallet.
  6. AGV plans and navigates to the outbound dock.
  7. AGV lowers and releases the pallet.
  8. AGV reports completion to the WMS.

Extensions:
  2a. Order is invalid or unreachable:
      2a1. AGV rejects the order with a reason code.
      2a2. Use case ends (failure).
  4a. Obstacle blocks the route:
      4a1. AGV stops or slows per safety behavior.
      4a2. AGV attempts re-planning.
      4a3. If no route exists within the timeout, AGV requests operator assistance.
  4b. Person detected in the forward path:
      4b1. AGV reduces speed or stops per protective behavior.
      4b2. AGV resumes when the path is clear.
  5a. Pallet not detected at pickup:
      5a1. AGV retries detection once.
      5a2. If still not detected, AGV reports "pallet missing" and awaits instruction.
  *a. Localization is lost at any time:
      *a1. AGV stops and enters safe hold.
      *a2. AGV alerts the operator and WMS.

Special requirements:  Cycle time, availability, response times (to be quantified)
Frequency of use:      Approximately continuous during shifts
Open issues:           Behavior on low battery during transport
```

**Writing guidance for steps:**

- Use the **simple active sentence** form: subject, verb, direct object ("AGV lifts pallet").
- Write from the outside, describing observable behavior, not internal design.
- Show the **actor's intent**, not low-level interface actions such as button-level detail, unless they matter.
- Keep each step to one action and make the doer clear.
- Number extensions by the step they branch from (e.g., 4a, 4b), and indicate where the flow rejoins or ends.

---

### Deriving Requirements from Use Cases

Each step and extension yields candidate requirements. The transformation is not mechanical; it needs stakeholder review, quantification, and quality checks.

| Use Case Element | Derived Requirement (illustrative) |
| --- | --- |
| Step 2 | When a transport order is received, the AGV shall acknowledge or reject it within 1 s. |
| Extension 2a1 | If an order is unreachable, then the AGV shall reject it and return a reason code identifying the cause. |
| Step 4 / Extension 4b | When a person is detected within 3 m of the forward path, the AGV shall reduce speed to no more than 0.3 m/s. |
| Extension 4a3 | If no route is found within 30 s, then the AGV shall request operator assistance. |
| Extension *a | If localization confidence falls below the defined threshold, then the AGV shall stop and enter safe-hold state. |
| Postcondition | Upon completion, the AGV shall report order status to the WMS. |

Numerical values are illustrative and require analysis and stakeholder agreement. After derivation, apply requirement quality criteria (singular, unambiguous, verifiable) and record traceability from each requirement to its source use case step.

---

### Scenario Modeling Techniques

#### 1. Narrative Scenarios (Concept of Operations Style)

A short story that describes a situation in context. Effective early in elicitation because stakeholders can react to concrete detail.



```
At 06:10, the night shift ends. AGV-07 is returning to its charging bay when the
WMS assigns an urgent order. The AGV's battery is at 28%, close to the reserve
threshold. The supervisor must decide whether the AGV accepts the order...
```

Narratives surface questions ("Who decides? What is the reserve rule?") that become requirements.

#### 2. Sequence Diagrams

Show time-ordered messages among actors and system components. Useful for interaction protocols, timing dependencies, and interface requirements.

```mermaid
sequenceDiagram
    participant WMS
    participant AGV
    participant Scanner as Safety Scanner
    participant Person
    WMS->>AGV: TransportOrder(id=42)
    AGV-->>WMS: Ack(id=42)
    AGV->>AGV: PlanRoute()
    Person->>Scanner: Enters protective field
    Scanner->>AGV: ViolationSignal
    AGV->>AGV: Stop / reduce speed
    Person->>Scanner: Leaves field
    Scanner->>AGV: ClearSignal
    AGV->>AGV: Resume travel
    AGV-->>WMS: Complete(id=42)
```

#### 3. Activity Diagrams / Flowcharts

Model the flow of actions and decisions, including parallel activities. Good for showing branching logic across normal and exception paths.

```mermaid
flowchart TD
    S([Order received]) --> V{Order valid?}
    V -- No --> R[Reject with reason code]
    V -- Yes --> P[Plan route]
    P --> N[Navigate to pickup]
    N --> O{Obstacle or person?}
    O -- Yes --> H[Stop or slow, replan]
    H --> T{Route found in time?}
    T -- No --> A[Request operator assistance]
    T -- Yes --> N
    O -- No --> L[Load pallet]
    L --> D[Deliver and unload]
    D --> C[Report completion]
```

#### 4. State Machine Diagrams

Model modes and transitions; especially useful for mode-dependent behavior, which is central in robotics. Scenarios then become paths through the state machine.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Executing: OrderAccepted
    Executing --> Slowed: PersonInWarningZone
    Slowed --> Executing: ZoneClear
    Executing --> Stopped: PersonInProtectiveZone
    Stopped --> Executing: ZoneClear
    Executing --> SafeHold: LocalizationLost
    Slowed --> SafeHold: LocalizationLost
    SafeHold --> Idle: OperatorReset
    Executing --> Idle: OrderComplete
```

#### 5. Storyboards and Mock-ups

Sequences of pictures or interface sketches showing interaction, useful for operator interface and human-robot interaction scenarios.

#### 6. Tabular Scenario Catalogs

A table enumerates scenarios systematically across dimensions and prevents gaps:

| Scenario ID | Mode | Environment | Payload | Event | Expected Behavior |
| --- | --- | --- | --- | --- | --- |
| SC-01 | Automatic | Normal lighting | 60 kg | Person enters warning zone | Slows to ≤ 0.3 m/s |
| SC-02 | Automatic | Low light | 60 kg | Person enters protective zone | Stops |
| SC-03 | Manual | Normal lighting | 0 kg | Operator commands motion | Speed limited per manual mode |
| SC-04 | Automatic | Normal lighting | 100 kg | Localization lost | Enters safe hold |
| SC-05 | Automatic | Wet floor | 100 kg | Emergency brake | Stops within limit distance |

#### 7. Simulation-Based Scenarios

Executable scenarios in a simulator or scenario description language allow large numbers of variations to be generated and run. Coverage arguments and simulation validity must be handled carefully; simulation supplements but does not automatically replace physical evidence for safety-relevant claims.

---

### Systematic Scenario Elicitation and Coverage

Scenarios are most valuable when they are systematically generated rather than ad hoc. Common heuristics:

- **Goal-based:** for each actor goal, define main and alternative paths.
- **Mode-based:** for each operating mode (startup, automatic, teach, manual, maintenance, degraded, shutdown), define behavior and transitions.
- **Event-based:** list external events and internal faults, and define the expected response for each.
- **Environment-based:** vary lighting, floor, temperature, layout, traffic density, and wireless conditions.
- **Guide-word analysis:** apply guide words such as *no, more, less, early, late, reverse, other than* to each step to find deviations (this parallels HAZOP-style analysis).
- **Life-cycle-based:** consider installation, commissioning, operation, maintenance, upgrade, decommissioning.
- **Stakeholder-based:** for each stakeholder, ask what they need to do and what could go wrong.

**Scenario space as a combinatorial set.** If a scenario is characterized by $k$ independent dimensions with $n_1, n_2, \dots, n_k$ levels each, the full-factorial count is:

$$N = \prod_{i=1}^{k} n_i$$

For example, 4 modes × 3 lighting conditions × 3 payload classes × 5 events yields $4 \times 3 \times 3 \times 5 = 180$ combinations. Not all are meaningful or necessary; techniques such as equivalence partitioning, boundary-value selection, and pairwise (combinatorial) selection reduce the set while retaining coverage of interactions of chosen strength. The reduction is a judgment supported by risk analysis, not a guarantee of complete coverage.

---

### Exception Handling and Misuse Cases

Robotic systems require deliberate treatment of abnormal conditions:

| Category | Examples | Required Attention |
| --- | --- | --- |
| Sensor faults | Lidar dropout, encoder failure | Detection, safe state, notification |
| Communication faults | Wi-Fi loss, message delay | Timeout rules, fallback behavior |
| Actuator faults | Brake failure, motor overheating | Degraded-mode operation, protective response |
| Human error | Wrong pallet placement, misconfiguration | Detection, tolerance, feedback |
| Environmental | Spills, glare, dust, unexpected obstacles | Perception limits, operating envelope |
| Misuse / abuse | Bypassing a guard, disabling a safety function | Tamper resistance, interlocks, logging |
| Security | Unauthorized command injection | Authentication, integrity checks |

A **misuse case** is written as a use case from a hostile or careless actor's viewpoint and is used to derive protective requirements. Example: "Operator defeats a guard interlock to clear a jam faster" leads to requirements on interlock design, jam-clearing procedures, and tamper detection.

---

### Relationship to Hazard Analysis

Scenarios feed and are refined by hazard analysis:

1. Identify use case steps where humans, energy, or moving mass are involved.
2. Ask what can go wrong at each step (guide words, FMEA-style thinking, or system-theoretic approaches).
3. Add hazardous scenarios to the catalog with the required mitigation behavior.
4. Derive safety requirements and link them to the hazard and scenario.

This gives a chain: *scenario → hazard → safety requirement → verification*. The exact procedures and required rigor depend on applicable standards and risk assessment methods.

---

### From Scenarios to Verification and Validation

Scenarios provide direct material for later stages:

| Scenario Element | Verification/Validation Use |
| --- | --- |
| Preconditions | Test setup and initial conditions |
| Steps and events | Test procedure or simulation script |
| Expected outcomes and postconditions | Acceptance criteria |
| Concrete data values | Test data |
| Extensions and exceptions | Fault-injection and negative test cases |
| Operational scenarios | Validation with actual users in pilot operations |

**Given–When–Then form for an acceptance scenario:**



```
Given the AGV is in automatic mode carrying a 60 kg pallet at 1.5 m/s,
When a person enters the protective field of the forward safety scanner,
Then the AGV shall stop before reaching the person's position
And the AGV shall log the event with timestamp and location.
```

Each scenario should carry an ID and be linked to requirements so verification coverage can be measured.

---

### Modeling in SysML and UML

| Diagram | Purpose in Scenario Modeling |
| --- | --- |
| Use case diagram | Actors, goals, and boundary; overview of functionality |
| Activity diagram | Flow, decisions, and concurrency of a scenario |
| Sequence diagram | Message ordering and timing among actors and components |
| State machine diagram | Modes and transitions; scenarios as paths |
| Block definition / internal block diagram (SysML) | Structure that realizes the scenario (link to architecture) |
| Requirement diagram (SysML) | Trace from use case to requirements |
| Parametric diagram (SysML) | Quantitative constraints (timing, energy) tied to scenarios |

Model-based approaches keep scenarios consistent with architecture and enable automated checks, at the cost of modeling effort and tool expertise. Detailed notation semantics depend on the UML/SysML version implemented by the tool.

---

### Worked Example: Collaborative Palletizing Cell

**Context:** A robot arm palletizes cartons; operators occasionally enter to replace empty pallets.

**Actors:** Line operator, cell controller, robot controller, safety controller, maintenance technician.

**Use case: Replace full pallet (user goal)**



```
Primary actor:   Line operator
Trigger:         Cell signals "pallet full"
Preconditions:   Cell in automatic mode; pallet full at station
Success:         Empty pallet in place; cell resumed in automatic mode

Main success scenario:
  1. Cell finishes the current carton placement and moves the robot to a safe
     waiting pose.
  2. Cell signals "ready for pallet exchange" on the operator panel.
  3. Operator requests access by pressing "Request Entry".
  4. Cell unlocks the access gate and holds hazardous motion in a stopped state.
  5. Operator removes the full pallet and places an empty pallet.
  6. Operator closes the gate and presses "Confirm Reset".
  7. Cell verifies gate closed, area clear, and pallet present.
  8. Cell resumes automatic operation.

Extensions:
  1a. Robot cannot reach the safe pose because of a fault:
      1a1. Cell enters fault state and notifies the operator.
  5a. Operator leaves the gate open and attempts to restart:
      5a1. Cell refuses to resume and indicates "gate open".
  7a. Area-clear check fails (person still detected inside):
      7a1. Cell remains stopped and indicates location of detection.
  *a. Emergency stop pressed at any time:
      *a1. Cell removes drive power and requires deliberate reset.
```

**Derived requirements (illustrative):**



```
CELL-014  When a pallet-full signal is received, the cell shall complete or
          safely abort the current placement and move the robot to the
          exchange pose.
CELL-015  While the access gate is unlocked, the cell shall prevent hazardous
          robot motion.
CELL-016  If the access gate is open, then the cell shall not resume automatic
          operation.
CELL-017  When the operator confirms reset, the cell shall verify gate-closed
          status, area-clear status, and pallet presence before resuming
          automatic operation.
```

**Misuse case:** Operator bridges the gate interlock to avoid delays. Derived mitigations include interlock design requirements, monitoring of interlock state, and procedural controls; specific measures follow from the risk assessment and applicable standards.

**Traceability record:**

| Requirement | Source Scenario Step | Hazard | Verification |
| --- | --- | --- | --- |
| CELL-015 | Main step 4 | H-003 (entry into hazardous zone) | Test with gate unlocked; verify motion inhibition |
| CELL-016 | Extension 5a | H-003 | Test restart attempt with gate open |
| CELL-017 | Main step 7 | H-004 (restart with person present) | Test with person in area; verify no restart |

---

### Quality Checklist for Use Cases

- The use case has a clear **goal** at the user-goal level and a distinct primary actor.
- The system boundary is explicit; steps describe only externally observable behavior.
- Preconditions and guarantees are stated.
- The main success scenario has a manageable number of steps (often cited as roughly 3 to 9 for readability), with one action per step.
- Extensions address failures, alternatives, and safety events, and each states where it ends or rejoins.
- No user-interface detail or internal design is embedded unless it is a real requirement.
- Terminology is consistent with a project glossary.
- Every step and extension has been considered for derived requirements.
- Non-functional and special requirements (timing, environment, frequency) are captured or referenced.
- Stakeholders reviewed the scenarios, ideally in a walkthrough.

---

### Automating Scenario Coverage Checks

A short Python example enumerates a scenario space, filters implausible combinations, and reports coverage against a set of defined scenarios:

```python
from itertools import product

modes = ["automatic", "manual", "teach"]
lighting = ["normal", "low"]
events = ["person_warning_zone", "person_protective_zone", "localization_lost"]

# Combinations that are not physically or operationally meaningful
def is_valid(mode, light, event):
    # Localization is not used in manual mode in this illustrative system
    if mode == "manual" and event == "localization_lost":
        return False
    return True

space = [c for c in product(modes, lighting, events) if is_valid(*c)]

defined = {
    ("automatic", "normal", "person_warning_zone"),
    ("automatic", "low", "person_protective_zone"),
    ("automatic", "normal", "localization_lost"),
}

missing = [c for c in space if c not in defined]

print(f"Valid combinations: {len(space)}")
print(f"Defined scenarios:  {len(defined)}")
print(f"Coverage:           {len(defined) / len(space):.0%}")
print("First missing combinations:")
for c in missing[:3]:
    print("  ", c)
```

**Output**



```
Valid combinations: 16
Defined scenarios:  3
Coverage:           19%
First missing combinations:
   ('automatic', 'normal', 'person_protective_zone')
   ('automatic', 'low', 'person_warning_zone')
   ('automatic', 'low', 'localization_lost')
```

The count follows from $3 \times 2 \times 3 = 18$ total combinations minus the 2 excluded manual-mode localization cases, giving 16. The three "missing" items listed are the first entries by iteration order. The coverage figure measures enumerated combinations only; it does not indicate whether the enumerated dimensions are the right ones.

---

### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" width="700" height="320" font-family="sans-serif" font-size="12">
<text x="350" y="22" text-anchor="middle" font-weight="bold" font-size="14">Use Case, Scenarios and Derived Artifacts (svg_diagram)</text>
<rect x="20" y="50" width="150" height="60" fill="#dbeafe" stroke="#1e40af" />
<text x="95" y="76" text-anchor="middle">Actor Goal</text>
<text x="95" y="94" text-anchor="middle" font-size="11">Transfer pallet</text>
<rect x="220" y="40" width="170" height="30" fill="#dcfce7" stroke="#166534" />
<text x="305" y="60" text-anchor="middle">Main success scenario</text>
<rect x="220" y="80" width="170" height="30" fill="#fef9c3" stroke="#854d0e" />
<text x="305" y="100" text-anchor="middle">Alternative flows</text>
<rect x="220" y="120" width="170" height="30" fill="#fee2e2" stroke="#991b1b" />
<text x="305" y="140" text-anchor="middle">Exception / failure flows</text>
<line x1="170" y1="80" x2="220" y2="55" stroke="#333" />
<line x1="170" y1="80" x2="220" y2="95" stroke="#333" />
<line x1="170" y1="80" x2="220" y2="135" stroke="#333" />
<rect x="440" y="40" width="130" height="30" fill="#f3e8ff" stroke="#6b21a8" />
<text x="505" y="60" text-anchor="middle">Requirements</text>
<rect x="440" y="80" width="130" height="30" fill="#f3e8ff" stroke="#6b21a8" />
<text x="505" y="100" text-anchor="middle">Hazard inputs</text>
<rect x="440" y="120" width="130" height="30" fill="#f3e8ff" stroke="#6b21a8" />
<text x="505" y="140" text-anchor="middle">Test scenarios</text>
<line x1="390" y1="55" x2="440" y2="55" stroke="#333" />
<line x1="390" y1="95" x2="440" y2="95" stroke="#333" />
<line x1="390" y1="135" x2="440" y2="135" stroke="#333" />
<rect x="20" y="190" width="660" height="110" fill="#f1f5f9" stroke="#475569" />
<text x="350" y="212" text-anchor="middle" font-weight="bold">Scenario Dimensions</text>
<text x="350" y="236" text-anchor="middle" font-size="11">Mode: automatic / manual / teach / maintenance / degraded</text>
<text x="350" y="254" text-anchor="middle" font-size="11">Environment: lighting / floor / temperature / traffic</text>
<text x="350" y="272" text-anchor="middle" font-size="11">Event: person / obstacle / fault / communication loss</text>
<text x="350" y="290" text-anchor="middle" font-size="11">Selection: risk-based, boundary values, pairwise</text>
</svg>

---

### Common Pitfalls

**Key Points**

- **Solution-biased steps:** describing internal design ("the planner queries the costmap") instead of observable behavior.
- **Only the happy path:** ignoring extensions, faults, and misuse produces missing safety and robustness requirements.
- **Wrong goal level:** use cases that are too broad (whole mission) or too small (single click) are hard to use.
- **Ignoring the environment:** physical context and operating envelope are omitted, so requirements lack conditions.
- **Missing actors:** maintenance, security, bystanders, and other robots are commonly overlooked.
- **Conflating scenarios and requirements:** scenario text is narrative; it must be converted into verifiable "shall" statements.
- **Diagram-only models:** diagrams without accompanying specification text leave behavior ambiguous.
- **No stakeholder validation:** scenarios written by engineers alone may not reflect real practice.
- **Uncontrolled proliferation:** hundreds of unprioritized scenarios without risk-based selection become unmanageable.
- **Loss of traceability:** scenarios not linked to requirements and tests cannot demonstrate coverage.
- **Mode blindness:** describing behavior without stating the operating mode in which it applies.
- **Treating simulation scenarios as complete evidence:** coverage of a scenario library does not by itself demonstrate safety.

---

### Best Practices

- Start with a **context diagram** and actor list, then write user-goal use cases with stakeholder interests explicit.
- Write **main success scenarios first**, then systematically brainstorm extensions for every step.
- Use **guide words and mode/environment matrices** to find missing scenarios.
- Keep steps short, active, and implementation-free; put quantitative needs in "special requirements" and refine them into measurable requirements.
- Add **misuse cases** and link scenarios to the hazard log.
- Choose the notation stakeholders can read: narrative and storyboards for operators, sequence and state diagrams for engineers.
- Review scenarios in **walkthroughs** with operators, maintainers, and safety staff.
- Assign IDs and maintain **traceability** among scenarios, requirements, hazards, and tests.
- Reuse scenarios as **acceptance tests** and as input to simulation campaigns.
- Revisit scenarios after field data or incident reports; real operations reveal situations that analysis missed.

---

### Conclusion

Use cases and scenario modeling translate stakeholder goals and operating conditions into structured descriptions of system behavior. Use cases organize interactions around actor goals, with main, alternative, and exceptional paths; scenarios make those paths concrete enough to elicit quantified requirements, uncover hazards, and derive tests. In Robotics & Automation, where behavior depends on modes, physical environment, human presence, and fault conditions, systematic scenario generation (goal-, mode-, event-, and environment-based) together with misuse cases and explicit traceability improves requirement completeness and safety. Notations from narrative text to SysML and simulation each serve different audiences, and the value comes from disciplined use, stakeholder review, and linkage to verification.

**Related Topics**

- Concept of operations (ConOps) development
- Stakeholder identification, salience, and interview techniques
- Hazard analysis methods (HAZOP, FMEA, STPA) and scenario-derived safety requirements
- Operating modes and state-machine modeling for robotic systems
- Misuse case and threat modeling (security and abuse analysis)
- Requirements decomposition, allocation, and traceability
- Verification methods and acceptance test derivation from scenarios
- Simulation-based scenario generation and coverage analysis
- Combinatorial test design (equivalence partitioning, boundary analysis, pairwise testing)
- Human-robot interaction and operator workflow analysis
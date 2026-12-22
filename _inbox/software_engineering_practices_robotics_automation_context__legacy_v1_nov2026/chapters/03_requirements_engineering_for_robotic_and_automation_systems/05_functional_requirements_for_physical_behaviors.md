## Functional Requirements for Physical Behaviors


### Definition and Purpose

A **functional requirement for a physical behavior** specifies *what a robotic or automation system shall do in the physical world*: the motions it performs, the forces it applies, the objects it manipulates, the positions it reaches, the interactions it has with its environment, and the observable state changes it produces. It is stated from an external, verifiable viewpoint (what can be observed or measured at the system boundary) rather than describing internal algorithms, control structures, or component selection.

Physical behaviors differ from purely informational functions in several ways that shape how they must be specified:

- **They occur in continuous space and time**, so requirements must address position, velocity, acceleration, force, timing, and duration, usually with tolerances.
- **They are coupled to the environment**, so preconditions (what state the world must be in) and postconditions (what state the world will be in afterward) matter.
- **They are subject to physical limits and disturbances**: friction, payload variation, compliance, wear, temperature, and sensor noise.
- **They can cause harm**, so many behavioral requirements have safety implications and must be traceable to hazard analysis.
- **They are verified by measurement**, so each requirement should be expressible in a form that a test can confirm or refute.

**Key Points**

- A well-formed physical behavior requirement states the **actor**, the **behavior**, the **object or target**, the **conditions**, and a **measurable criterion** (tolerance, time limit, or success rate).
- Requirements describe **observable outcomes at the system boundary**, not implementation choices. "The arm shall place the part within $\pm 0.5\,\mathrm{mm}$ of the nominal fixture position" is a behavior; "the arm shall use a PID controller with $K_p = 12$" is a design decision.
- **Functional** requirements (what behavior) must be separated from **quality** requirements (how well, how safely, how reliably) but remain linked to them. Many physical-behavior statements embed quality criteria such as accuracy, speed, and repeatability. Some organizations split these into separate requirement statements for traceability.
- Every behavioral requirement should specify the **operating context** (mode, load, environment), typically inherited from the Concept of Operations and the Operational Design Domain.
- Relevant references include ISO/IEC/IEEE 29148 (requirements construction and quality), ISO 9283 (performance criteria and test methods for manipulating industrial robots), ISO 10218-1/-2 (industrial robot safety), ISO/TS 15066 (collaborative robot safety), ISO 8373 (robot vocabulary), and ISO 3691-4 (driverless industrial trucks). Applicability depends on robot type and jurisdiction.

### Position in the Requirements Flow

```mermaid
flowchart TD
    A[ConOps: Operational Scenarios and Modes] --> B[Stakeholder Needs]
    A2[ODD Specification: Conditions and Limits] --> C
    B --> C[Functional Requirements for Physical Behaviors]
    C --> D[Quality Requirements: Accuracy, Speed, Reliability]
    C --> E[Safety Requirements: Derived from Hazard Analysis]
    C --> F[Interface Requirements: Mechanical, Electrical, Data]
    C --> G[Verification Plan: Measurable Test Criteria]
    D --> H[Design: Mechanical, Controls, Perception, Software]
    E --> H
    F --> H
    G --> I[Verification and Validation]
    H --> I
    I -->|Findings| C
```

### Taxonomy of Physical Behaviors

Physical behaviors can be grouped into families. Each family has characteristic parameters that requirements should address.

| Behavior Family | Description | Typical Parameters to Specify |
| --- | --- | --- |
| **Locomotion / Navigation** | Moving the whole platform through space | Speed, acceleration, path tolerance, clearance, stopping distance, turning radius, slope capability |
| **Manipulator Motion** | Moving end-effectors or joints | Reach, positioning accuracy, repeatability, velocity, acceleration, jerk, cycle time, workspace |
| **Grasping and Holding** | Acquiring and retaining objects | Object class and size range, grip force range, slip tolerance, acquisition success rate, retention duration |
| **Placement and Assembly** | Positioning or joining parts | Placement tolerance, insertion force limits, orientation tolerance, compliance behavior |
| **Force and Contact Interaction** | Controlled interaction with surfaces or people | Force/torque limits, contact stiffness, contact duration, force tracking accuracy |
| **Process Actions** | Task-specific physical operations (welding, painting, dispensing, cutting, wrapping) | Process-specific quality measures: bead geometry, coating thickness, dispense volume, cut tolerance |
| **Sensing-Driven Behaviors** | Behavior contingent on perceiving the environment | Detection range, detection reliability, reaction time, tracking behavior |
| **Human Interaction Behaviors** | Behaviors occurring near or with people | Approach speed, separation distance, handover behavior, signaling of intent |
| **Coordination Behaviors** | Multi-robot or robot-machine cooperation | Synchronization tolerance, handoff behavior, right-of-way rules, interlocks |
| **State Transition Behaviors** | Physical actions on mode changes | Stop behavior, safe-state posture, restart behavior, homing procedure |
| **Recovery and Exception Behaviors** | Responses to physical anomalies | Retry limits, retreat motions, clearing behavior, escalation triggers |

### Anatomy of a Well-Formed Behavioral Requirement

A useful structure is the **EARS-style** (Easy Approach to Requirements Syntax) or a comparable template that makes trigger, condition, and response explicit. EARS patterns include ubiquitous, event-driven, state-driven, optional-feature, unwanted-behavior, and complex forms. The patterns below are adapted for physical behavior.

| Pattern | Template | Example |
| --- | --- | --- |
| **Ubiquitous** | The `<system>` shall `<behavior>`. | The robot shall limit tool-center-point speed in manual mode to no more than $250\,\mathrm{mm/s}$. |
| **Event-driven** | When `<trigger>`, the `<system>` shall `<behavior>`. | When a pallet-complete signal is received, the palletizer shall move to the pallet-exchange safe pose. |
| **State-driven** | While `<state>`, the `<system>` shall `<behavior>`. | While in Degraded mode, the AMR shall limit travel speed to no more than $0.5\,\mathrm{m/s}$. |
| **Optional-feature** | Where `<feature is present>`, the `<system>` shall `<behavior>`. | Where a vacuum gripper is installed, the system shall verify seal pressure before lifting. |
| **Unwanted-behavior** | If `<undesired condition>`, then the `<system>` shall `<behavior>`. | If a person is detected inside the protective field, then the AMR shall stop before contact. |
| **Complex** | While `<state>`, when `<trigger>`, the `<system>` shall `<behavior>`. | While in Automatic mode, when a box is detected on the infeed, the robot shall pick it within $2.0\,\mathrm{s}$. |

**Components of a complete statement**

| Component | Question | Example Fragment |
| --- | --- | --- |
| **Actor** | Who performs the behavior? | "The palletizing robot" |
| **Behavior verb** | What physical action? | "shall place" |
| **Object / target** | On what or where? | "each box on the active pallet" |
| **Conditions** | Under what circumstances? | "in Automatic mode with box mass $\le 15\,\mathrm{kg}$" |
| **Criterion** | How well or how fast? | "within $\pm 5\,\mathrm{mm}$ of the pattern position" |
| **Rate / statistical basis** | How consistently? | "for at least 99.5% of placements over a 1000-cycle test" |
| **Reference frame / datum** | Measured relative to what? | "relative to the pallet corner datum" |

Using "shall" for binding requirements, "should" for goals, and "may" for permissions is a common convention (per ISO/IEC/IEEE 29148 guidance). Confirm the convention adopted by your organization or contract.

### Specifying Motion Behaviors

#### Position, Reach, and Workspace

Requirements should define reachable regions and positioning quality with reference frames and conditions.

- **Workspace**: the set of poses the end-effector must be able to reach (often a defined volume or list of critical poses).
- **Accuracy vs. repeatability**: *accuracy* is closeness to a commanded target in an absolute frame; *repeatability* is scatter of repeated attempts to the same target. They are different measures, and ISO 9283 defines test methods for pose accuracy and pose repeatability. Specify which is needed.
- **Resolution**: smallest commanded increment, if relevant.

Example statements:

- "The robot shall reach all pick positions defined in the layout datum table, at all specified box orientations."
- "The robot shall achieve pose repeatability of $\le 0.1\,\mathrm{mm}$ (ISO 9283 method, at rated payload and $100\%$ speed)."
- "The AMR shall dock at the charging station with lateral offset $\le 10\,\mathrm{mm}$ and heading error $\le 1^\circ$."

Pose repeatability is often characterized statistically. For $n$ repeated attempts with measured positions $\mathbf{p}_i$ and mean $\bar{\mathbf{p}}$, one common representation of positional repeatability radius is:

$$RP_l = \bar{l} + 3 S_l, \quad \bar{l} = \frac{1}{n}\sum_{i=1}^{n} l_i, \quad l_i = \lVert \mathbf{p}_i - \bar{\mathbf{p}} \rVert, \quad S_l = \sqrt{\frac{\sum_{i=1}^{n}(l_i - \bar{l})^2}{n-1}}$$

This follows the general form used in ISO 9283 for positional repeatability. Confirm the exact definitions, sample sizes, and test conditions against the current edition of the standard before citing numeric requirements.

#### Velocity, Acceleration, and Jerk

Speed limits often serve both throughput and safety.

- Specify **maximum** speeds for different modes (manual, automatic, collaborative) and regions (near people, in confined areas).
- Specify **acceleration and jerk limits** when payload stability, product damage, or comfort is a concern.
- Distinguish **tool-center-point (TCP) speed** from **joint speed** and **platform speed**.

Example statements:

- "In collaborative mode, the robot's TCP speed shall not exceed the limit derived from the risk assessment for the contact scenario."
- "The AMR shall limit longitudinal acceleration to $\le 0.8\,\mathrm{m/s^2}$ while carrying an open-top tote."
- "The system shall limit jerk during transport of liquid-filled containers to prevent spillage."

A basic stopping-distance relation (constant deceleration $a$, reaction time $t_r$, initial speed $v$) illustrates how speed limits couple to distance requirements:

$$d_{\text{stop}} = v\,t_r + \frac{v^2}{2a}$$

For $v = 1.5\,\mathrm{m/s}$, $t_r = 0.2\,\mathrm{s}$, and $a = 1.0\,\mathrm{m/s^2}$, this gives $d_{\text{stop}} = 0.30 + 1.125 = 1.425\,\mathrm{m}$. This is a simplified model; real stopping performance depends on load, surface, brake characteristics, and monitoring latency, and must be established by analysis and testing.

#### Cycle Time and Throughput

- Specify **cycle time** per operation and **throughput** per time period, defining the measurement window and mix.
- State whether times include **acquisition, transit, placement, and release** and under which conditions.

Example: "The palletizing cell shall place at least 12 boxes per minute averaged over any 10-minute production period, for the specified box mix."

Cycle time constraints propagate to speed and acceleration requirements. For a cell serving arrivals with interval $T_c$ and robot cycle $T_r$, the number of parallel robots required satisfies $N \ge \lceil T_r / T_c \rceil$, before accounting for availability and buffering.

#### Path Behavior and Trajectory Constraints

- **Path tolerance**: allowed deviation from a nominal path (important for welding, dispensing, and cutting).
- **Blending / smoothness**: acceptance of corner rounding versus exact corner passing.
- **Keep-out regions**: volumes that must never be entered.
- **Clearance**: minimum distance to obstacles or fixtures.

Example: "During seam welding, the torch tip shall follow the programmed seam path within $\pm 0.3\,\mathrm{mm}$ at the specified travel speed."

#### Navigation Behaviors for Mobile Platforms

- **Path following and goal reaching**: goal tolerance in position and heading.
- **Obstacle handling**: stop, slow, or re-plan; minimum clearance; timeout behavior.
- **Traffic behavior**: right-of-way, intersection handling, queuing, deadlock resolution.
- **Localization-dependent behavior**: behavior when localization confidence degrades.
- **Docking and handover positions**: tolerance and approach behavior.

Example statements:

- "The AMR shall reach goal poses with position error $\le 50\,\mathrm{mm}$ and heading error $\le 3^\circ$."
- "When a static obstacle blocks the planned path, the AMR shall attempt re-planning; if no path is found within $10\,\mathrm{s}$, it shall stop and request assistance."
- "At uncontrolled intersections, the AMR shall yield to vehicles approaching from its right."

### Specifying Force, Contact, and Compliance Behaviors

Where the robot touches objects or people, force and compliance are central.

- **Force/torque limits**: maximum applied forces during insertion, pressing, or contact.
- **Force tracking**: how closely applied force must follow a target (for example, in polishing or assembly).
- **Compliance behavior**: whether the system must yield, comply, or remain stiff along given axes.
- **Contact detection and response**: thresholds and reaction (stop, retract, comply).
- **Human contact**: permissible contact scenarios and their limits.

Example statements:

- "During peg-in-hole insertion, the robot shall limit insertion force along the axis to $\le 30\,\mathrm{N}$."
- "During surface finishing, the robot shall maintain contact force at $20\,\mathrm{N} \pm 3\,\mathrm{N}$ over the finishing path."
- "Upon detecting contact force above the configured threshold, the robot shall stop and retract by $\ge 10\,\mathrm{mm}$."

For collaborative applications, contact limits for human body regions are addressed in ISO/TS 15066, which provides biomechanical limit guidance for transient and quasi-static contact. Numeric limits must come from the applicable edition and a risk assessment of the specific application, not from generalized values quoted in a requirement template. [Inference] Many teams treat these values as inputs to a risk-assessment-driven derivation rather than as universal constants.

### Specifying Grasping and Handling Behaviors

Grasping is often the most variability-sensitive physical behavior.

- **Object class definition**: dimensions, mass range, shape, surface properties, fragility, orientation, and presentation state (bin-picked, conveyed, fixtured).
- **Acquisition success**: probability of successfully grasping within a time or attempt budget.
- **Grip force**: range needed to hold without damage or slip.
- **Retention**: no drop during specified motion profiles.
- **Release accuracy**: placement or drop behavior at release.
- **Failure handling**: retries, re-presentation, rejection, and alerts.

Example statements:

- "The gripper shall acquire any object within the defined object catalog (mass $0.1$ to $2.0\,\mathrm{kg}$, largest dimension $30$ to $200\,\mathrm{mm}$) with a first-attempt success rate of at least 98% over 500 attempts."
- "The gripper shall apply a grip force within the range required to prevent slip at the maximum programmed acceleration without exceeding the product's crush limit."
- "If a grasp attempt fails, the system shall retry up to 2 times; on the third failure, it shall place the object in the reject location and log an event."

Success rates require a **statistical basis**. For a demonstrated success proportion, a rule of thumb for the number of consecutive failure-free trials $n$ needed to claim reliability $R$ with confidence $C$ (zero-failure demonstration) is:

$$n \ge \frac{\ln(1 - C)}{\ln(R)}$$

For example, demonstrating $R = 0.99$ at $C = 0.95$ with zero failures requires $n \ge \ln(0.05)/\ln(0.99) \approx 298$ trials. Real acceptance tests often allow a small number of failures and use binomial confidence bounds instead, and test conditions must represent the intended object catalog and presentation variability.

### Specifying Placement and Assembly Behaviors

- **Placement tolerance** in position and orientation, relative to a defined datum.
- **Insertion strategy constraints**: force limits, search patterns, compliance.
- **Verification of result**: inspection or confirmation behavior after placement.
- **Sequence constraints**: order of operations, dependencies.

Example: "The robot shall place each component onto the fixture with position error $\le 0.2\,\mathrm{mm}$ and orientation error $\le 0.5^\circ$ relative to the fixture datum, and shall confirm seating before releasing."

### Specifying Sensing-Driven Physical Behaviors

Many physical behaviors are contingent on perception. Requirements should describe both the **observable trigger** and the **physical response**, and avoid prescribing the sensor.

- **Detection**: what must be detected, at what range, in what conditions, with what reliability.
- **Reaction**: how quickly and in what way the physical behavior changes.
- **Persistence**: how long a condition must persist before responding (to avoid nuisance triggers).

Example statements:

- "The system shall detect a person entering the defined protective area and initiate a stop such that motion ceases before the person can reach any hazardous point." (Numeric distances and times derive from the safety analysis and standards such as ISO 13855.)
- "The palletizer shall detect absence of a pallet at the loading position and inhibit box placement."
- "The mobile robot shall detect unmarked obstacles of at least $100\,\mathrm{mm}$ height on the floor in its travel path."

**Reaction time budgets** should be decomposed and allocated. For an end-to-end stop-on-detection behavior, total response time can be decomposed as:

$$t_{\text{total}} = t_{\text{sense}} + t_{\text{process}} + t_{\text{comm}} + t_{\text{actuate}} + t_{\text{brake}}$$

Each term becomes a derived requirement for the relevant subsystem. The sum, combined with approach speed, determines the required detection range or protective distance.

### Specifying Human Interaction Behaviors

- **Approach and retreat behavior** near people (speed reduction profiles, minimum separation).
- **Handover behavior** for objects passed between robot and person.
- **Intent signaling**: lights, sounds, or motion cues that indicate intended movement.
- **Yielding behavior**: who gives way in shared spaces.
- **Physical guidance behavior** (hand-guiding): forces, speeds, and enabling device behavior.
- **Restart behavior**: whether and how automatic resumption occurs after a person leaves.

Example statements:

- "When a person is within the warning zone, the AMR shall reduce speed to $\le 0.5\,\mathrm{m/s}$ and display a visual indicator."
- "During object handover, the robot shall release the object only when the receiving person's grasp is detected."
- "After a protective stop caused by human presence, the AMR shall resume automatically only after the path has been clear for the configured delay."

These behaviors carry safety significance and should be traced to hazard analysis and to relevant standards (for example, ISO 10218, ISO/TS 15066, ISO 3691-4). Numeric parameters come from risk assessment.

### Specifying State Transition and Safe-State Behaviors

Physical behavior at mode changes and stops is frequently under-specified.

- **Stop types**: define which stop category is used in which situation (controlled stop versus immediate power removal), using the vocabulary of the applicable standards (for example, stop categories in IEC 60204-1). Confirm terminology against the current edition.
- **Stopping behavior**: stopping distance and time, final posture, retention of load, brake engagement.
- **Safe pose**: defined poses for pallet exchange, maintenance access, or power-down.
- **Restart behavior**: manual acknowledgment, automatic restart conditions, verification checks, homing.
- **Mode transition behavior**: motions permitted or prohibited during transitions.

Example statements:

- "On protective stop, the robot shall decelerate along its current path and hold position with brakes engaged within the specified stopping time."
- "On loss of power, the robot shall engage holding brakes to retain the arm and payload against gravity."
- "After an emergency stop is reset, the system shall not resume motion until an operator acknowledges via the restart control."

State diagrams help capture these behaviors with the physical outcome for each transition:

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Homing: Start command
    Homing --> Ready: Reference positions verified
    Homing --> Fault: Homing failure
    Ready --> Executing: Job accepted
    Executing --> Ready: Job complete, return to ready pose
    Executing --> HeldSafe: Protective stop
    HeldSafe --> Executing: Clear condition and acknowledgement
    HeldSafe --> Retreating: Retreat requested
    Retreating --> Ready: Retreat complete
    Executing --> Fault: Unrecoverable error
    Ready --> EmergencyStopped: E-stop
    Executing --> EmergencyStopped: E-stop
    EmergencyStopped --> Homing: Reset and re-reference
    Fault --> Homing: Recovery procedure
```

For each transition, the specification should state the **physical behavior** (for example, controlled deceleration, brake application, retreat motion), not just the state name.

### Specifying Recovery and Exception Behaviors

- **Retry policies**: number, spacing, and variation of attempts.
- **Retreat and clearing motions**: safe withdrawal from jams or collisions.
- **Escalation**: when to stop retrying and request human help.
- **Fault containment**: preventing a local physical fault from propagating.
- **Degraded behaviors**: reduced speed or capability that remains safe.

Example statements:

- "When a box jam is detected at the infeed, the robot shall retreat to the jam-clearing pose and signal the operator."
- "If localization confidence falls below the threshold, the AMR shall stop within the specified distance and request assistance."
- "In degraded mode with one drive motor unavailable, the platform shall limit speed and payload to values that preserve controllable stopping."

### Coordination and Multi-Agent Behaviors

- **Synchronization tolerances** between machines (for example, robot and conveyor).
- **Handoff behaviors** at interfaces (who acts when, what confirmations are required).
- **Mutual exclusion and interlocks**: zones that only one agent may occupy.
- **Traffic management** for fleets: priority, right-of-way, deadlock handling.

Example statements:

- "The robot shall not enter the shared transfer zone unless the conveyor has signaled a stopped state."
- "The fleet manager shall prevent two AMRs from occupying the same single-lane aisle segment in opposite directions."

### Writing Quality: Making Requirements Verifiable

Each behavioral requirement should be:

- **Unambiguous**: one interpretation only; avoid vague terms such as "quickly", "smoothly", "safely", "approximately", "adequate", "user-friendly".
- **Measurable**: includes a metric, unit, tolerance, and datum.
- **Conditioned**: states mode, load, environment, and applicability range.
- **Atomic**: one behavior per requirement (avoid "and" chains).
- **Solution-neutral**: describes observable behavior, not implementation (unless a constraint mandates it).
- **Traceable**: linked to a need, scenario, hazard, or standard.
- **Verifiable**: paired with a stated verification method (test, analysis, inspection, demonstration).

**Vague vs. improved statements**

| Vague | Improved |
| --- | --- |
| "The robot shall move quickly." | "The robot shall complete the pick-place cycle for a 2 kg payload in $\le 2.5\,\mathrm{s}$ (mean over 500 cycles)." |
| "The robot shall place parts accurately." | "The robot shall place parts within $\pm 0.2\,\mathrm{mm}$ of the fixture datum (95th percentile over 200 placements)." |
| "The AMR shall avoid obstacles safely." | "The AMR shall stop with $\ge 0.3\,\mathrm{m}$ clearance from a static obstacle of at least $100\,\mathrm{mm}$ height at speeds up to $1.5\,\mathrm{m/s}$." |
| "The gripper shall hold objects firmly." | "The gripper shall retain any catalog object during transport at accelerations up to $2\,\mathrm{m/s^2}$ with zero drops in 1000 cycles." |
| "The robot shall be gentle with people." | "The robot shall comply with the contact force and pressure limits derived from the application risk assessment for each contact scenario." |

### Specifying Tolerances and Statistical Criteria

Physical behavior varies, so requirements should state the **statistical basis**:

- **Worst-case (absolute) bound**: "shall never exceed" (verification by analysis and extensive testing; often unrealistic to demonstrate empirically).
- **Percentile or proportion**: "at least 99% of placements within tolerance" (requires defined sample size and confidence).
- **Mean and dispersion**: mean error and standard deviation limits.
- **Capability indices**: for process behaviors, indices such as $C_{pk}$ are used in manufacturing:

$$C_{pk} = \min\left(\frac{USL - \mu}{3\sigma},\ \frac{\mu - LSL}{3\sigma}\right)$$

where $USL$ and $LSL$ are upper and lower specification limits, $\mu$ is the process mean, and $\sigma$ is the standard deviation. A commonly cited target in some industries is $C_{pk} \ge 1.33$, though the appropriate threshold depends on the customer and sector. [Inference] Capability indices assume approximately normal, stable processes, which should be checked before relying on them.

Also specify the **conditions under which the statistic is measured** (payload, speed, temperature, warm-up, sample count) so that verification is reproducible.

### Example: Structured Requirement Set for a Palletizing Cell

| ID | Type | Requirement | Verification |
| --- | --- | --- | --- |
| PB-001 | Motion / Placement | While in Automatic mode, the robot shall place each box within $\pm 5\,\mathrm{mm}$ of its pattern position relative to the pallet datum. | Test: 1000 placements with measurement |
| PB-002 | Throughput | The cell shall place at least 12 boxes per minute averaged over any 10-minute period for boxes of mass up to $15\,\mathrm{kg}$. | Test: timed production run |
| PB-003 | Grasping | The gripper shall acquire each box of the defined catalog with a first-attempt success rate of at least 99.5%. | Test: 2000 attempts, catalog coverage |
| PB-004 | Retention | The gripper shall retain a box during transport at the maximum programmed acceleration with zero drops in 5000 cycles. | Test |
| PB-005 | State transition | When a pallet-complete signal is received, the robot shall complete the current placement and move to the pallet-exchange safe pose. | Demonstration and test |
| PB-006 | Exception | If a box jam is detected at the infeed, the robot shall retreat to the jam-clearing pose within $3\,\mathrm{s}$ and signal the operator. | Test with induced jam |
| PB-007 | Safety-derived | If a person enters the pallet-exchange zone while the robot is in Automatic mode, the robot shall stop before any hazardous motion can reach the person. | Analysis and validation test (per risk assessment) |
| PB-008 | Interlock | The robot shall not enter the pallet-exchange zone unless the exchange gate is closed and the zone is confirmed clear. | Test of interlock behavior |
| PB-009 | Restart | After a protective stop, the robot shall resume only after the trigger condition is cleared and an operator acknowledgement is received. | Test |
| PB-010 | Degraded | If one infeed lane is blocked, the cell shall continue operating from the remaining lane at reduced throughput. | Test with lane blocked |

Numeric values are illustrative and must be justified for the actual application. Safety-derived requirements (such as PB-007) obtain their numeric criteria from hazard analysis and applicable standards rather than from the behavior template alone.

### Machine-Readable Requirement Records

Structured records enable traceability, consistency checks, and test generation.

**Example (YAML) for a behavior requirement**

```yaml
id: PB-001
title: Box placement accuracy
type: functional.physical_behavior.placement
statement: >
  While in Automatic mode, the robot shall place each box within
  +/-5 mm of its pattern position relative to the pallet datum.
pattern: state-driven
conditions:
  mode: Automatic
  box_mass_kg: {max: 15}
  ambient_temp_c: {min: 5, max: 40}
criterion:
  quantity: placement_error
  bound: {value: 5, unit: mm, kind: absolute_per_axis}
  frame: pallet_datum
  statistical_basis:
    sample_size: 1000
    proportion_within: 1.0
verification:
  method: test
  procedure: TP-PLACE-01
traceability:
  needs: [SN-03]
  scenarios: [OS-001]
  odd: [ODD-OPS-01]
  hazards: []
status: draft
```

**Example (Python) linting behavioral requirements for measurability and vague terms**

```python
import re
import yaml
from pathlib import Path

VAGUE_TERMS = {
    "quickly", "smoothly", "safely", "approximately", "adequate",
    "user-friendly", "gentle", "firmly", "accurately", "fast", "robust",
}
UNIT_PATTERN = re.compile(r"\d+(\.\d+)?\s*(mm|m|s|ms|N|kg|deg|%|m/s|Hz)\b")

def lint(req: dict) -> list[str]:
    problems = []
    text = req.get("statement", "")
    lowered = text.lower()
    for term in VAGUE_TERMS:
        if re.search(rf"\b{term}\b", lowered):
            problems.append(f"{req['id']}: vague term '{term}'")
    if " shall " not in f" {lowered} ":
        problems.append(f"{req['id']}: missing 'shall'")
    if not UNIT_PATTERN.search(text) and not req.get("criterion"):
        problems.append(f"{req['id']}: no measurable criterion")
    if not req.get("verification", {}).get("method"):
        problems.append(f"{req['id']}: no verification method")
    if not req.get("traceability", {}).get("needs"):
        problems.append(f"{req['id']}: no traced stakeholder need")
    if len(re.findall(r"\band\b", lowered)) > 2:
        problems.append(f"{req['id']}: possibly non-atomic (multiple 'and')")
    return problems

if __name__ == "__main__":
    issues = []
    for path in sorted(Path("requirements/physical").glob("*.yaml")):
        issues.extend(lint(yaml.safe_load(path.read_text())))
    print("\n".join(issues) if issues else "No issues found")
```

**Output**

```plaintext
PB-014: vague term 'smoothly'
PB-014: no measurable criterion
PB-014: no verification method
```

(Output is illustrative and depends on the requirement files present.) Automated linting catches common weaknesses but cannot judge whether a requirement is correct or complete; human review remains necessary.

### Traceability and Relationships

Behavioral requirements sit in a web of relationships:

| Link | Purpose |
| --- | --- |
| **Stakeholder need → requirement** | Justifies the requirement's existence |
| **ConOps scenario → requirement** | Ensures scenarios are supported by explicit behavior |
| **ODD attribute → requirement** | Ensures behavior holds across the stated domain |
| **Hazard → requirement** | Ensures risk-reducing behaviors are specified (for example, stopping, speed limiting) |
| **Requirement → design element** | Allocates behavior to mechanical, control, perception, or software components |
| **Requirement → test case** | Establishes verifiability and coverage |
| **Requirement ↔ requirement** | Captures dependencies (for example, a speed limit constrains a cycle-time requirement) |

```plaintext
Stakeholder Need  →  Scenario  →  Behavior Requirement  →  Derived Requirements  →  Design Element  →  Test
     SN-03        →   OS-001   →        PB-001          →   Accuracy budget      →   Gripper+Vision →  TP-PLACE-01
```

### Requirement Decomposition and Allocation

High-level behavioral requirements are typically **decomposed** into subsystem-level requirements and **allocated** to components. An **error budget** or **timing budget** is a common tool.

For placement accuracy, independent error contributors can be combined by root-sum-square (RSS) when their contributions are independent and roughly random, or added linearly for a conservative worst case:

$$\epsilon_{\text{RSS}} = \sqrt{\sum_{k=1}^{K} \epsilon_k^2}, \qquad \epsilon_{\text{worst}} = \sum_{k=1}^{K} \epsilon_k$$

Contributors may include robot repeatability, gripper compliance, vision localization error, fixture tolerance, thermal drift, and calibration error.

**Example (Python) of a simple error budget check**

```python
from math import sqrt

def budget(contributors_mm: dict[str, float], limit_mm: float) -> dict:
    values = list(contributors_mm.values())
    rss = sqrt(sum(v * v for v in values))
    worst = sum(values)
    return {
        "rss_mm": round(rss, 3),
        "worst_case_mm": round(worst, 3),
        "limit_mm": limit_mm,
        "rss_ok": rss <= limit_mm,
        "worst_case_ok": worst <= limit_mm,
    }

if __name__ == "__main__":
    contributors = {
        "robot_repeatability": 0.05,
        "vision_localization": 0.10,
        "gripper_slip_compliance": 0.08,
        "fixture_tolerance": 0.06,
        "thermal_drift": 0.04,
    }
    print(budget(contributors, limit_mm=0.2))
```

**Output**

```plaintext
{'rss_mm': 0.152, 'worst_case_mm': 0.33, 'limit_mm': 0.2, 'rss_ok': True, 'worst_case_ok': False}
```

The RSS result meets the $0.2\,\mathrm{mm}$ limit while the linear worst-case sum does not, illustrating why the statistical assumption must be stated and justified. RSS presumes independent, zero-mean, roughly normal contributions; systematic offsets or correlated errors invalidate it. [Inference] For safety-relevant behaviors, conservative combinations are often preferred.

### Interaction with Safety Requirements

Functional behavior requirements and safety requirements are closely related but distinct:

- **Functional requirements** describe intended behaviors to accomplish tasks.
- **Safety requirements** derive from hazard analysis and constrain or add behaviors to reduce risk (for example, speed limits near people, stop behavior, interlocks).
- **Safety functions** (for example, safety-rated monitored stop, speed and separation monitoring, power and force limiting) are implemented with specified performance levels or safety integrity levels (for example, per ISO 13849-1 or IEC 62061) and require dedicated treatment.

Practical guidance:

- Tag behavior requirements that are **safety-related** and link them to hazards.
- Avoid burying safety-critical criteria inside general functional statements; give them separate, traceable requirements.
- Do not derive safety limits from functional templates alone; obtain them from risk assessment and standards.
- Ensure functional behaviors do not conflict with safety behaviors (for example, a cycle-time target that implies speeds exceeding safe limits in shared zones). Conflicts must be resolved and documented.

### Interaction with the Operational Design Domain

Behavior requirements should hold **inside** the ODD and specify behavior **at and beyond its boundaries**:

- Inherit conditions (temperature, payload, floor type) from ODD attributes rather than repeating them inconsistently.
- Specify **degradation behavior** (reduced speed, restricted function) where capability changes across the ODD.
- Specify **exit behavior** (safe state, handover) where the ODD is left.

A coupled requirement example: "When illuminance falls below the ODD lighting threshold, the AMR shall reduce speed to $\le 0.5\,\mathrm{m/s}$; if localization confidence remains below threshold for $5\,\mathrm{s}$, it shall stop."

### Verification Approaches for Physical Behaviors

| Method | Use | Notes |
| --- | --- | --- |
| **Test (physical)** | Measure actual behavior under defined conditions | Needs instrumentation (laser trackers, force sensors, motion capture, timing loggers) with known measurement uncertainty |
| **Simulation** | Explore behavior across many conditions | Fidelity limits; typically supports but does not replace physical verification for critical behaviors |
| **Analysis** | Derive behavior from models or calculations (stopping distance, error budgets, reach studies) | Requires validated models and stated assumptions |
| **Inspection** | Check design or configuration attributes | Suitable for static properties |
| **Demonstration** | Show qualitative behavior in operation | Suitable for sequences and modes; weak for quantitative claims |
| **Field trial / pilot** | Validate under real conditions | Highest realism; slower and riskier |

**Verification considerations**

- The **measurement system** should be markedly more accurate than the tolerance being verified (a commonly cited rule of thumb is a 4:1 to 10:1 ratio; confirm what your organization requires).
- **Sample size and confidence** must match the statistical claim.
- **Test conditions** must cover the ODD's relevant regions, including boundaries.
- **Environmental and load variations** should be represented (payload extremes, temperature, wear state).
- **Hardware-in-the-loop and digital twin testing** can extend coverage but require validation against real behavior.

### Common Pitfalls

- **Vague verbs and adjectives**: "smoothly", "gently", "quickly" cannot be verified.
- **Missing datum or frame**: an accuracy of "$0.1\,\mathrm{mm}$" is meaningless without stating relative to what.
- **Confusing accuracy with repeatability**: a robot can be highly repeatable yet inaccurate in absolute terms until calibrated.
- **Ignoring load and speed dependence**: performance measured at low speed or no payload may not hold at rated conditions.
- **Unstated conditions**: omitting mode, temperature, payload, or object variation makes requirements untestable.
- **Solution leakage**: prescribing controllers, sensors, or algorithms instead of behaviors.
- **Only nominal behavior**: omitting stop, recovery, degraded, and restart behavior.
- **Compound requirements**: bundling multiple behaviors so partial compliance cannot be judged.
- **No statistical basis**: claims like "shall always" without a demonstrable verification approach.
- **Conflicting requirements**: throughput targets that violate speed limits near people, or force limits that contradict insertion needs.
- **Neglecting wear and drift**: performance over the maintenance interval and system life, not only at commissioning.
- **Overlooking transitions**: behavior during mode changes, power loss, and restart is a frequent source of incidents.
- **Assuming simulation equals reality**: unvalidated models can hide contact, friction, and sensor effects.

### Quality Checklist for Physical Behavior Requirements

| Criterion | Question |
| --- | --- |
| Unambiguous | Can it be interpreted in only one way? |
| Measurable | Does it state metric, unit, tolerance, and datum? |
| Conditioned | Are mode, load, environment, and applicability stated (aligned with the ODD)? |
| Atomic | Is it one behavior per requirement? |
| Solution-neutral | Does it avoid unnecessary design commitments? |
| Statistical basis | Are sample size, confidence, or worst-case basis defined? |
| Complete lifecycle | Are nominal, degraded, stop, recovery, and restart behaviors covered? |
| Safety-linked | Are safety-related behaviors traced to hazards and standards? |
| Consistent | Do requirements avoid conflicts (speed vs. safety, force vs. insertion)? |
| Traceable | Is each linked to needs, scenarios, ODD attributes, and tests? |
| Verifiable | Is a method and procedure defined, with adequate measurement capability? |
| Feasible | Has physical and technical feasibility been sanity-checked (for example, by analysis or simulation)? |

### Tooling and Ecosystem

| Purpose | Common Options |
| --- | --- |
| Requirements management | IBM DOORS, Jama Connect, Polarion, Codebeamer, Doorstop, spreadsheets |
| Requirement authoring aids | EARS templates, requirement linters, model-based requirement tools |
| Modeling | SysML (requirement, activity, state machine, parametric diagrams), Capella, Cameo Systems Modeler |
| Motion and workspace analysis | RoboDK, Siemens Process Simulate, Visual Components, ROS 2 MoveIt for planning studies |
| Physics simulation | Gazebo, NVIDIA Isaac Sim, Webots, CoppeliaSim, MuJoCo |
| Measurement for verification | Laser trackers, motion capture systems, force/torque sensors, high-speed cameras, data acquisition systems |
| Data analysis | Python (NumPy, pandas, SciPy), statistical process control tools |
| Test management | TestRail, Xray, custom frameworks tied to requirement IDs |

Tool capabilities change over time; verify against current documentation.

### Relevant Standards and References

- **ISO/IEC/IEEE 29148**: Requirements engineering; requirement characteristics and construction.
- **EARS (Mavin et al.)**: Easy Approach to Requirements Syntax, a widely used template family.
- **ISO 8373**: Robotics vocabulary.
- **ISO 9283**: Manipulating industrial robots, performance criteria and related test methods.
- **ISO 10218-1 / -2**: Safety requirements for industrial robots and robot systems.
- **ISO/TS 15066**: Collaborative robot safety guidance.
- **ISO 13855**: Positioning of safeguards with respect to approach speeds of body parts.
- **ISO 13849-1 / IEC 62061**: Safety-related control system performance.
- **IEC 60204-1**: Electrical equipment of machines (stop categories).
- **ISO 3691-4**: Driverless industrial trucks and their systems.
- **ISO 12100**: Safety of machinery, risk assessment and risk reduction.
- **ISO 18646 series**: Performance criteria and related test methods for service robots.

Applicability depends on robot type, application, and jurisdiction; confirm current editions.

### Conclusion

Functional requirements for physical behaviors translate operational needs into precise, observable, and verifiable statements about how a robotic or automation system moves, senses, grasps, applies force, coordinates, stops, and recovers in the physical world. Strong requirements state the actor, behavior, object, conditions, measurable criterion, reference datum, and statistical basis; they separate functional intent from safety-derived constraints while maintaining traceability to hazards, the Operational Design Domain, and stakeholder scenarios. Attention to transitions, degraded operation, recovery, and human interaction, combined with explicit tolerance budgets and verification methods, produces requirement sets that can be designed against, tested, and defended across the system's life.

### Related Topics

**Next Steps**

- Non-functional and quality requirements for robotic systems (accuracy, reliability, availability, maintainability)
- Safety requirements derivation from hazard analysis and risk assessment
- Requirements for perception and sensing performance
- Interface requirements (mechanical, electrical, communication, data)
- Human-robot interaction and collaboration requirements
- Requirements decomposition, allocation, and error or timing budgets
- EARS and other requirement templating approaches
- Requirements verification planning and acceptance test design
- Measurement systems analysis and uncertainty in physical verification
- Simulation-based requirements validation and digital twin usage
- Requirements traceability and change management
- Statistical methods for acceptance testing and reliability demonstration